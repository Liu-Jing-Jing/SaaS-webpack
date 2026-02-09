var webpack = require('webpack')
var config = require('./webpack.base.conf')

config.plugins = (config.plugins || []).concat([
  new webpack.DefinePlugin({
    'process.env': {
      NODE_ENV: '"production"'
    }
  }),
  new webpack.optimize.UglifyJsPlugin({
    compress: {
      warnings: false,
      screw_ie8: false
    },
    output: {
      quote_keys: true
    }
  }),
  new webpack.optimize.OccurenceOrderPlugin()
])

module.exports = config
