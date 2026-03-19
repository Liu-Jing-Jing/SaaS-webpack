require('./libs/polyfills.js')

// var React = require('./libs/react.min.0.3.js')

var App = require('./React/app.jsx')
// var ComponentA = require('./components/a.jsx')
// var ComponentB = require('./components/b.jsx')

// Render each component separately to different DOM elements
// In React 0.4 earier, you cannot nest components inside other components
React.renderComponent(App(), document.getElementById('app'))