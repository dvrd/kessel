import Store, { count, bump } from './core.mjs';
import './a-only.mjs';
bump();
console.log('a', count, new Store().describe());
export { count };
export const page = 'a';
