import { used, dead } from './core.mjs';
export default function App() { return dead(); }
export function attach() { console.log('b', used()); }
