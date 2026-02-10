import Vue from '../vue-rc2.js'
import VueI18n from 'vue-i18n'
import zh from './lang/zh'
import en from './lang/en'
import ja from './lang/ja'

// Install vue-i18n plugin
Vue.use(VueI18n)

// Create i18n instance with vue-i18n 2.0 API
const i18n = new VueI18n({
  locale: 'zh',
  fallbackLocale: 'zh',
  messages: {
    zh: zh,
    en: en,
    ja: ja
  }
})

export default i18n
