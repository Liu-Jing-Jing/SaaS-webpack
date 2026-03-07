import Vue from './vue-rc2.js'
import App from './App_legacy'
// Disable debug mode for better performance on legacy browsers
Vue.config.debug = false
// Minimal Element UI components for legacy browsers (only what's needed)
import { Button, Input, Form, FormItem, Switch, Table, TableColumn, DatePicker, Select, Option, Dialog } from 'element-ui'

Vue.component('el-button', Button)
Vue.component('el-input', Input)
Vue.component('el-form', Form)
Vue.component('el-form-item', FormItem)
Vue.component('el-switch', Switch)
Vue.component('el-table', Table)
Vue.component('el-table-column', TableColumn)
Vue.component('el-date-editor', DatePicker)
Vue.component('el-select', Select)
Vue.component('el-option', Option)
Vue.component('el-dialog', Dialog)
// 注册 Element UI table 组件需要的 partial 模板
// 注意：Element UI 的 TableColumn 使用 template 属性，partial 名称格式为 "template:{columnId}"
// 避免使用保留 HTML 元素名 "p"，改为 "tpl"
var gridCellTemplate = '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>'
for (var i = 1; i < 20; i++) {
  Vue.partial('template:grid_1_column_' + i, gridCellTemplate)
}
/* eslint-disable no-new */
new Vue({
  el: 'body',
  components: { App }
})
