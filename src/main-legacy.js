// Browser detection utility
function detectBrowser () {
  var ua = navigator.userAgent
  var browser = {
    name: 'Unknown',
    version: '0',
    isSupported: false,
    useLegacy: false
  }
  // Detect Safari
  if (/Safari/.test(ua) && !/Chrome/.test(ua)) {
    browser.name = 'Safari'
    var match = ua.match(/Version\/(\d+\.\d+)/)
    if (match) {
      browser.version = match[1]
      // Safari versions before 5.1 (5.0.x, 4.x, etc.) use legacy mode
      // Safari 5.1 and above use App.vue
      var versionParts = browser.version.split('.')
      var majorVersion = parseInt(versionParts[0], 10)
      var minorVersion = versionParts.length > 1 ? parseInt(versionParts[1], 10) : 0
      // Compare version: use legacy if version < 5.1
      browser.useLegacy = (majorVersion < 5) || (majorVersion === 5 && minorVersion < 1)
      browser.isSupported = true
    }
  } else if (/Chrome/.test(ua)) {
    browser.name = 'Chrome'
    var match2 = ua.match(/Chrome\/(\d+\.\d+)/)
    if (match2) {
      browser.version = match2[1]
      browser.isSupported = true
    }
  }

  return browser
}

// Detect browser early
var browserInfo = detectBrowser()

// Alert if browser is not supported
if (!browserInfo.isSupported) {
  alert('本应用仅支持 Chrome 和 Safari 浏览器。\nThis application only supports Chrome and Safari browsers.')
}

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
// DatePicker 组件在 Element UI 0.1.4 中的名称可能是 el-date-editor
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
