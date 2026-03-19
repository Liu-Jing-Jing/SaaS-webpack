// var React = require('../libs/react.min.0.3.js')

module.exports = React.createClass({
  getInitialState: function() {
    return {
      msg: 'Hello from Component A!'
    }
  },
  render: function() {
    var style = {
      color: '#f00'
    }
    return React.DOM.h2({ style: style }, this.state.msg)
  }
})
