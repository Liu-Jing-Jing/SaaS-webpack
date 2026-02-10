import Vue from './vue-rc2.js'
import App from './App'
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
// Vue.config.debug = true

import ElementUI from 'element-ui' // 全局引入
Vue.use(ElementUI)
// Element UI 按需导入
import { Button, Input, Form, FormItem, Switch, Table, TableColumn, Select, Option, DatePicker } from 'element-ui'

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

// 注册 Element UI table 组件需要的 partial 模板
// 注意：Element UI 的 TableColumn 使用 template 属性，partial 名称格式为 "template:{columnId}"
// 避免使用保留 HTML 元素名 "p"，改为 "tpl"
Vue.partial('template:grid_1_column_1', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_2', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_3', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_4', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_5', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_6', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_7', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_8', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
Vue.partial('template:grid_1_column_9', '<div class="el-table-cell">{{ $getPropertyText(row, column.property, column.id) }}</div>')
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

router.redirect({
  '*': '/home/1'
})

router.start(App, '#app')
