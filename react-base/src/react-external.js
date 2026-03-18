// This file exports the global React object
// Webpack will use this instead of bundling React from node_modules
module.exports = typeof React !== 'undefined' ? React : {};
