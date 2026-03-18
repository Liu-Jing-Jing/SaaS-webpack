/**
 * Compatibility polyfills for Safari 4 and older browsers
 *
 * Safari 4 and other older browsers don't support some ECMAScript 5 features
 * which were introduced in 2009
 *
 * This file adds polyfills for:
 * - Function.prototype.bind()
 * - Array.isArray()
 * - Array.prototype.indexOf()
 * - Array.prototype.some()
 * - Array.prototype.forEach()
 * - Object.create()
 */

/**
 * Function.prototype.bind() polyfill
 *
 * Safari 4 and other older browsers don't support Function.prototype.bind()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the bind() method to Function.prototype if it doesn't exist
 */
if (!Function.prototype.bind) {
  Function.prototype.bind = function(oThis) {
    if (typeof this !== "function") {
      // Closest thing possible to the ECMAScript 5
      // internal IsCallable function
      throw new TypeError("Function.prototype.bind - what is trying to be bound is not callable");
    }

    var aArgs = Array.prototype.slice.call(arguments, 1),
        fToBind = this,
        fNOP = function() {},
        fBound = function() {
          return fToBind.apply(
            this instanceof fNOP && oThis ? this : oThis,
            aArgs.concat(Array.prototype.slice.call(arguments))
          );
        };

    if (this.prototype) {
      // Function.prototype doesn't have a prototype property
      fNOP.prototype = this.prototype;
    }
    fBound.prototype = new fNOP();

    return fBound;
  };
}

/**
 * Array.isArray() polyfill
 *
 * Safari 4 and other older browsers don't support Array.isArray()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the isArray() method to Array if it doesn't exist
 */
if (!Array.isArray) {
  Array.isArray = function(arg) {
    return Object.prototype.toString.call(arg) === '[object Array]';
  };
}

/**
 * Object.create() polyfill
 *
 * Safari 4 and other older browsers don't support Object.create()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the create() method to Object if it doesn't exist
 */
if (!Object.create) {
  Object.create = (function() {
    function F() {}

    return function(o) {
      if (arguments.length > 1) {
        throw new Error('Object.create implementation only accepts the first parameter.');
      }
      F.prototype = o;
      return new F();
    };
  })();
}

/**
 * Array.prototype.indexOf() polyfill
 *
 * Safari 4 and other older browsers don't support Array.prototype.indexOf()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the indexOf() method to Array.prototype if it doesn't exist
 */
if (!Array.prototype.indexOf) {
  Array.prototype.indexOf = function(searchElement, fromIndex) {
    var k;

    // 1. Let O be the result of calling ToObject passing
    //    the this value as the argument.
    if (this == null) {
      throw new TypeError('"this" is null or not defined');
    }

    var O = Object(this);

    // 2. Let lenValue be the result of calling the Get internal method of O with the argument "length".
    // 3. Let len be ToUint32(lenValue).
    var len = O.length >>> 0;

    // 4. If len is 0, return -1.
    if (len === 0) {
      return -1;
    }

    // 5. If argument fromIndex was passed let n be ToInteger(fromIndex);
    //    else let n be 0.
    var n = +fromIndex || 0;

    if (Math.abs(n) === Infinity) {
      n = 0;
    }

    // 6. If n >= len, return -1.
    if (n >= len) {
      return -1;
    }

    // 7. If n >= 0, then Let k be n.
    // 8. Else, n<0, Let k be len - abs(n).
    //    If k is less than 0, then let k be 0.
    k = Math.max(n >= 0 ? n : len - Math.abs(n), 0);

    // 9. Repeat, while k < len
    while (k < len) {
      // a. Let Pk be ToString(k).
      //   This is implicit for LHS operands of the in operator
      // b. Let kPresent be the result of calling the HasProperty internal method of O with argument Pk.
      //   This step can be combined with c
      // c. If kPresent is true, then
      //    i.  Let elementK be the result of calling the Get internal method of O with the argument ToString(k).
      //   ii.  Let same be the result of applying the Strict Equality Comparison algorithm to
      //        searchElement and elementK.
      //  iii.  If same is true, return k.
      if (k in O && O[k] === searchElement) {
        return k;
      }
      k++;
    }
    return -1;
  };
}

/**
 * Array.prototype.forEach() polyfill
 *
 * Safari 4 and other older browsers don't support Array.prototype.forEach()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the forEach() method to Array.prototype if it doesn't exist
 * It executes a provided function once for each array element
 */
if (!Array.prototype.forEach) {
  Array.prototype.forEach = function(callback, thisArg) {
    var T, k;

    if (this == null) {
      throw new TypeError('Array.prototype.forEach called on null or undefined');
    }

    // 1. Let O be the result of calling ToObject passing the |this| value as the argument.
    var O = Object(this);

    // 2. Let lenValue be the result of calling the Get internal method of O with the argument "length".
    // 3. Let len be ToUint32(lenValue).
    var len = O.length >>> 0;

    // 4. If IsCallable(callback) is false, throw a TypeError exception.
    // See: http://es5.github.com/#x9.11
    if (typeof callback !== 'function') {
      throw new TypeError(callback + ' is not a function');
    }

    // 5. If thisArg was supplied, let T be thisArg; else let T be undefined.
    if (arguments.length > 1) {
      T = thisArg;
    }

    // 6. Let k be 0
    k = 0;

    // 7. Repeat, while k < len
    while (k < len) {
      var kValue;

      // a. Let Pk be ToString(k).
      //   This is implicit for LHS operands of the in operator
      // b. Let kPresent be the result of calling the HasProperty internal method of O with argument Pk.
      //   This step can be combined with c
      // c. If kPresent is true, then
      //    i.  Let kValue be the result of calling the Get internal method of O with argument Pk.
      //   ii.  Call the Call internal method of callback with T as the this value and
      //        argument list containing kValue, k, and O.
      if (k in O) {
        kValue = O[k];

        callback.call(T, kValue, k, O);
      }
      // d. Increase k by 1.
      k++;
    }
    // 8. return undefined
  };
}

/**
 * Array.prototype.some() polyfill
 *
 * Safari 4 and other older browsers don't support Array.prototype.some()
 * which was introduced in ECMAScript 5 (2009)
 *
 * This polyfill adds the some() method to Array.prototype if it doesn't exist
 * It tests whether at least one element in the array passes the test implemented by the provided function
 */
if (!Array.prototype.some) {
  Array.prototype.some = function(callbackfn, thisArg) {
    'use strict';

    if (this == null) {
      throw new TypeError('Array.prototype.some called on null or undefined');
    }

    if (typeof callbackfn !== 'function') {
      throw new TypeError(callbackfn + ' is not a function');
    }

    var O = Object(this);
    var len = O.length >>> 0;
    var k = 0;

    while (k < len) {
      if (k in O && callbackfn.call(thisArg, O[k], k, O)) {
        return true;
      }
      k++;
    }

    return false;
  };
}
