var Vue = require('./libs/vue.0.7')
var appOptions = require('./app.vue')
var app = new Vue(appOptions).$mount('#app')
console.log(app)