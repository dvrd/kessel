// The wrapped tools module starts before late, which starts core: hoisting
// late into its file would run core first.
import { tool } from './tools.mjs';
import { late } from './late.mjs';
console.log('c', late, tool);
