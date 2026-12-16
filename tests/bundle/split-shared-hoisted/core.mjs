import { format } from './format.mjs';
export { format } from './format.mjs';
export let count = 0;
export function bump() { count += 1; return count; }
export default class Store {
  describe() { return format('store ' + count); }
}
console.log('core evaluated', format(count));
