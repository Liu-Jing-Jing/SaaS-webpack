import Vue from './vue-lite'
import App from './App'
import ElementUI from 'element-ui' // 全局引入
Vue.use(ElementUI)
// Element UI 按需导入
import { Button } from 'element-ui'
import DatePicker from 'element-ui/lib/date-picker'

// 使用 Element UI
Vue.component('el-button', Button)
Vue.component('el-date-picker', DatePicker)

/* eslint-disable no-new */

new Vue({
  el: 'body',
  components: { App }
})
