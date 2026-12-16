// Private code runs before the shared core, so the chunk that holds core
// cannot run when its file loads. Late, shared by b and c only, still can.
import './a-first.mjs';
import { hit, hits } from './core.mjs';
import { tool } from './tools.mjs';
hit();
console.log('a', hits, tool);
