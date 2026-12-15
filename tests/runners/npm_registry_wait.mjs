// Usage: node tests/runners/npm_registry_wait.mjs VERSION NAME...
//
// npm accepts a publish before it serves it: for a few minutes the version can
// be missing from the package metadata, or listed with a tarball that still
// answers 404. npm skips an optional dependency it cannot resolve without
// failing, so an install, or a lockfile refresh, that starts too early leaves
// the native packages out. Wait, with a bound, until every named @dvrdlibs
// package serves both.
const [version, ...names] = process.argv.slice(2);
if (!version || names.length === 0) {
  console.error('usage: npm_registry_wait.mjs VERSION NAME...');
  process.exit(2);
}
const registry = 'https://registry.npmjs.org/@dvrdlibs';
// The whole wait, including requests that stall, ends after ten minutes.
const deadline = Date.now() + 10 * 60_000;
const attempt_delay_ms = 10_000;
const request_timeout_ms = 30_000;

function remaining(limit) {
  return Math.max(0, Math.min(limit, deadline - Date.now()));
}

// npm resolves a version from the package's abbreviated document, which the
// registry caches apart from the version's own document: ask for that one, as
// npm does.
async function available(name) {
  const signal = AbortSignal.timeout(remaining(request_timeout_ms));
  const metadata = await fetch(`${registry}/${name}`, {
    cache: 'no-store',
    headers: { accept: 'application/vnd.npm.install-v1+json' },
    signal,
  });
  if (!metadata.ok) return false;
  const listed = (await metadata.json()).versions?.[version];
  if (!listed) return false;
  const tarball = await fetch(listed.dist.tarball, { method: 'HEAD', cache: 'no-store', signal });
  return tarball.ok;
}

let pending = names;
while (Date.now() < deadline) {
  const ready = await Promise.all(pending.map(name => available(name).catch(() => false)));
  pending = pending.filter((_, index) => !ready[index]);
  if (pending.length === 0) process.exit(0);
  console.log(`Waiting for the registry to serve ${version} of: ${pending.join(', ')}`);
  await new Promise(resolve => setTimeout(resolve, remaining(attempt_delay_ms)));
}
console.error(`The registry still does not serve ${version} of: ${pending.join(', ')}`);
process.exit(1);
