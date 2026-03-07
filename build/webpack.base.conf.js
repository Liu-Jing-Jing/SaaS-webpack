var path = require('path')
var webpack = require('webpack')

module.exports = {
  // Multiple entry points for different browser targets
  entry: {
    // Main bundle for modern browsers
    'build': './src/main.js',
    // Lightweight bundle for legacy browsers (iPhone 3G, Safari 4)
    'build-legacy': './src/main-legacy.js'
  },
  output: {
    path: path.resolve(__dirname, '../dist'),
    publicPath: '/dist/',
    // Use [name] placeholder to generate different filenames
    filename: '[name].js'
  },
  resolve: {
    extensions: ['', '.js', '.vue'],
    alias: {
      'src': path.resolve(__dirname, '../src'),
      'static': path.resolve(__dirname, '../static')
    }
  },
  module: {
    loaders: [
      {
        test: /\.vue$/,
        loader: 'vue'
      },
      {
        test: /\.js$/,
        loader: 'babel!eslint',
        exclude: /node_modules/
      },
      {
        test: /\.json$/,
        loader: 'json'
      },
      {
        test: /\.(png|jpg|gif|svg)$/,
        loader: 'url',
        query: {
          limit: 10000,
          name: '[name].[ext]?[hash]'
        }
      }
    ]
  },
  vue: {
    loaders: {
      js: 'babel!eslint'
    }
  },
  // Extract common vendor code for better caching and performance
  plugins: [
    new webpack.optimize.CommonsChunkPlugin({
      name: 'vendor',
      minChunks: function (module, count) {
        // Extract modules from node_modules into vendor bundle
        return module.resource && module.resource.indexOf('node_modules') !== -1
      }
    }),
    // Create a manifest chunk to ensure webpackJsonp is defined
    new webpack.optimize.CommonsChunkPlugin({
      name: 'manifest',
      chunks: ['vendor']
    })
  ]
}
