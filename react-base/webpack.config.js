module.exports = {
  entry: "./src/index.js",
  output: {
    path: "./build",
    filename: "build.js"
  },
  module: {
    loaders: [
      { test: /\.jsx?$/, loader: "jsx-loader", exclude: /node_modules|libs/ },
      { test: /\.vue$/, loader: "vue" },
    ]
  }
}