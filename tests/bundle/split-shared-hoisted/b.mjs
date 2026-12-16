import * as core from './core.mjs';
import { widget, press } from './widgets.mjs';
import './b-only.mjs';
press();
console.log('b', core.count, widget, Object.keys(core).join());
