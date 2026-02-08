import Vue from './vue-lite'
import App from './App'

// 开启 Vue debug 模式
// Vue.config.debug = true

import ElementUI from 'element-ui' // 全局引入
Vue.use(ElementUI)
// Element UI 按需导入
import { Button, Input, Form, FormItem, Switch, Table, TableColumn } from 'element-ui'

// 使用 Element UI
Vue.component('el-button', Button)
Vue.component('el-input', Input)
Vue.component('el-form', Form)
Vue.component('el-form-item', FormItem)
Vue.component('el-switch', Switch)
Vue.component('el-table', Table)
Vue.component('el-table-column', TableColumn)

// el-table-column
/* eslint-disable no-new */
new Vue({
  el: 'body',
  components: { App }
})
