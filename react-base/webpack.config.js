module.exports = {
  entry: {
    main: "./src/main.js",
    index: "./src/index.js"
  },
  output: {
    path: "./build",
    filename: "[name].js"
  },
  // 使用 resolve.alias 将 'react' 指向我们的外部文件，而不是 node_modules
  resolve: {
    extensions: ['', '.js', '.jsx'],
    alias: {
      'react': __dirname + '/src/React/react-external.js'
    }
  },
  module: {
    loaders: [
      { test: /\.vue$/, loader: "vue" },
      { test: /\.jsx?$/, loader: "jsx-loader", exclude: /node_modules/ }
    ]
  },
  // 添加这个配置来屏蔽预构建文件的警告
  noParse: [
    /src\/libs\/react01\.js/
  ]
}
