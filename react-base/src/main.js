var Vue = require('./libs/vue.0.7')
var appOptions = require('./app.vue')
var app = new Vue({
    el: document.querySelector('#app'),
    components: appOptions.components,
    directives: appOptions.directives,
    filters: appOptions.filters,
    template: appOptions.template,
    data: appOptions.data
})
console.log(appOptions)
window.vue = Vue
console.log(window.vue)