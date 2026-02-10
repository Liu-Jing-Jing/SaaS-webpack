import Vue from '../vue-rc2.js'
import VueI18n from 'vue-i18n'
import zh from './lang/zh'
import en from './lang/en'
import ja from './lang/ja'

// set plugin - vue-i18n 2.2.0 for Vue1 uses this API
Vue.use(VueI18n, {
  lang: 'zh',
  locales: {
    zh: zh,
    en: en,
    ja: ja
  }
})

// Export VueI18n for use in main.js
export default VueI18n
