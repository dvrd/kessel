export let hits = 0;
export function hit() { hits += 1; return hits; }
console.log('core evaluated', hits);
