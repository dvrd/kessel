import Store, { bump } from './core.mjs';
console.log('widgets evaluated');
export const widget = new Store().describe();
export function press() { return bump(); }
