/** @jsx React.DOM */

var ComponentA = require('./components/a.jsx')
var ComponentB = require('./components/b.jsx')

module.exports = React.createClass({
  handleClick: function(event) {
    // Prevent default button behavior
    event.preventDefault();
    // Handle the button click event
    alert(navigator.userAgent  + 'Details: ' + event.target.textContent);
  },
  
  render: function() {
    var style = {
      color: '#666',
      fontFamily: 'Helvetica, Arial, sans-serif'
    }
    return (
      <div className=''>
        <h1 style={style}>This is app jsx</h1>
        <button onClick={this.handleClick}>点我查看详情</button>
        <ComponentA />
        <ComponentB name="World" />
      </div>
    )
  }
})

