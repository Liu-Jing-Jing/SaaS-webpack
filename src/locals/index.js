import Vue from '../vue-rc2.js'
import VueI18n from 'vue-i18n'
import zh from './lang/zh'
import en from './lang/en'
import ja from './lang/ja'

Vue.use(VueI18n)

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

