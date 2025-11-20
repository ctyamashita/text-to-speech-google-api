// rxjs-interop@2.0.0 downloaded from https://ga.jspm.io/npm:rxjs-interop@2.0.0/dist/esm/index.js

const e=Symbol.observable||"@@observable";function patch(o){if(!Symbol.observable)if("function"===typeof o&&o.prototype&&o.prototype[Symbol.observable]){o.prototype[e]=o.prototype[Symbol.observable];delete o.prototype[Symbol.observable]}else{o[e]=o[Symbol.observable];delete o[Symbol.observable]}return o}const noop=()=>{};const rethrow=e=>{throw e};function toObserver(e){return e?e.next&&e.error&&e.complete?e:{complete:(e.complete??noop).bind(e),error:(e.error??rethrow).bind(e),next:(e.next??noop).bind(e)}:{complete:noop,error:rethrow,next:noop}}export{e as observable,patch,toObserver};

