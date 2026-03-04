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
import Home from './views/Home'
import Wechat from './views/Demo'
import Profile from './views/Profile'
import Icon from './views/Icon'
import SwitchCell from './views/Switch'
import InputCell from './views/Input'
import Radio from './views/Radio'
import ProductManage from './views/product-manage/index'
import ProductList from './views/product-manage/List'
import ProductCategory from './views/product-manage/Category'
import ProductAdd from './views/product-manage/Add'
import ProductSettings from './views/product-manage/Settings'
import ProductSafari from './views/product-manage/MainList'
import ProductTodo from './views/product-manage/Todo'
import './locals'  // Import to install vue-i18n plugin
import Router from 'vue-router'

// Add $i18n property for Vue1 compatibility
// This provides a locale getter/setter that works with Vue.config.lang
Object.defineProperty(Vue.prototype, '$i18n', {
  get: function () {
    return {
      get locale () {
        return Vue.config.lang
      },
      set locale (lang) {
        Vue.config.lang = lang
      }
    }
  }
})

// 开启 Vue debug 模式
Vue.config.debug = true

// import ElementUI from 'element-ui' // 全局引入
// Vue.use(ElementUI)
// Element UI 按需导入
import { Button, Input, Form, FormItem, Switch, Table, TableColumn, Select, Option, DatePicker, Dialog } from 'element-ui'

// 使用 Element UI
Vue.component('el-button', Button)
Vue.component('el-input', Input)
Vue.component('el-form', Form)
Vue.component('el-form-item', FormItem)
Vue.component('el-switch', Switch)
Vue.component('el-select', Select)
Vue.component('el-option', Option)
Vue.component('el-table', Table)
Vue.component('el-table-column', TableColumn)
Vue.component('el-date-editor', DatePicker)
Vue.component('el-dialog', Dialog)

// 注册 Element UI table 组件需要的 partial 模板
// 注意：Element UI 的 TableColumn 使用 template 属性，partial 名称格式为 "template:{columnId}"
// 避免使用保留 HTML 元素名 "p"，改为 "tpl"
var gridCellTemplate = '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>'
for (var i = 1; i < 20; i++) {
  Vue.partial('template:grid_1_column_' + i, gridCellTemplate)
}
/* eslint-disable no-new */
Vue.use(Router)
var router = new Router()

router.map({
  '/product': {
    component: ProductManage,
    subRoutes: {
      '/list': {
        component: ProductList
      },
      '/category': {
        component: ProductCategory
      },
      '/add': {
        component: ProductAdd
      },
      '/settings': {
        component: ProductSettings
      },
      '/safari': {
        component: ProductSafari
      },
      '/todo': {
        component: ProductTodo
      },
      '/': {
        component: ProductList
      }
    }
  },
  '/': {
    component: Home
  },
  '/home': {
    component: Home
  },
  '/demo/wechat': {
    component: Wechat
  },
  '/demo/me': {
    component: Profile
  },
  '/component/icon': {
    component: Icon
  },
  '/component/switch': {
    component: SwitchCell
  },
  '/component/radio': {
    component: Radio
  },
  '/component/input': {
    component: InputCell
  }
})

// 批量注册路由导航守卫
// Define navigation guards in arrays for batch registration
const beforeEachGuards = [
  // 认证守卫 - 检查用户是否已登录
  function (transition) {
    // console.log('[beforeEach] Navigation to:', transition.to.path)
    if (transition.to.path === '/product/list') {
    }
    // 可以在这里添加认证逻辑
    // console.log(transition)
    // 例如: if (!isAuthenticated) transition.redirect('/login')
    transition.next()
  },
  // 权限守卫 - 检查用户是否有访问权限
  function (transition) {
    // console.log('[beforeEach] Checking permissions for:', transition.to.path)
    // console.log(transition)
    // 可以在这里添加权限检查逻辑
    transition.next()
  },
  // 页面标题守卫 - 设置页面标题
  function (transition) {
    // console.log('[beforeEach] Setting page title for:', transition.to.path)
    // console.log(transition)
    // 可以在这里设置 document.title
    transition.next()
  }
]

// 批量注册 beforeEach 守卫
// Batch register beforeEach guards
beforeEachGuards.forEach(function (guard) {
  router.beforeEach(guard)
})

router.redirect({
  '*': '/home/1'
})

if (browserInfo.useLegacy) {
  var app = new Vue({
    el: 'body',
    components: { App }
  })
  typeof app
} else {
  // 新浏览器
  router.start(require('./App.vue'), '#app')
}
