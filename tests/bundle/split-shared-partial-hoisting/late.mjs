import { hit, hits } from './core.mjs';
import { tool } from './tools.mjs';
console.log('late evaluated', hit(), hits, tool);
export const late = 'late';
