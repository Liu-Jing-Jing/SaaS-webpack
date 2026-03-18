// var React = require('../libs/react.min.0.3.js')
module.exports = React.createClass({
  render: function() {
    // console.log(this.props.name)
    return React.DOM.div(null, 'Hello ', this.props.name)
  }
})
