// Private code runs before the shared core, so core cannot run when its file loads.
import './a-first.mjs';
import { hit, hits } from './core.mjs';
import { tool } from './tools.mjs';
hit();
console.log('a', hits, tool);
