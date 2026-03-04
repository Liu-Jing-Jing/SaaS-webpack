<template>
  <div class="list-container">
    <h2>{{ $t('message.productManagementList') }}</h2>
    <!-- Safari移动端列表 -->
    <table class="full-width">
      <tbody>
        <tr>
          <th>{{ $t('message.device') }}</th>
          <th>{{ $t('message.releaseDate') }}</th>
          <th>{{ $t('message.initialIOS') }}</th>
          <th>{{ $t('message.maximumIOS') }}</th>
          <th>{{ $t('message.minimumSafari') }}</th>
          <th>{{ $t('message.maximumSafari') }}</th>
        </tr>
        <tr>
          <td>iPhone 13 Pro / 13 Pro Max</td>
          <td rowspan="2">2021</td>
          <td rowspan="2">15.0</td>
          <td rowspan="14">15 (<span>{{ $t('message.latest') }}</span>)</td>
          <td rowspan="2">15.0</td>
          <td rowspan="14">15.3 (<span>{{ $t('message.latest') }}</span>)</td>
        </tr>
        <tr>
          <td>iPhone 13 / 13 mini</td>
        </tr>
        <tr>
          <td>iPhone 12 Pro / 12 Pro Max</td>
          <td rowspan="3">2020</td>
          <td rowspan="2">14.0</td>
          <td rowspan="2">14.0</td>
        </tr>
        <tr>
          <td>iPhone 12 / 12 mini</td>
        </tr>
        <tr>
          <td>iPhone SE (gen 2)</td>
          <td rowspan="3">13.0</td>
          <td rowspan="3">13.0</td>
        </tr>
        <tr>
          <td>iPhone 11 Pro / 11 Pro Max</td>
          <td rowspan="2">2019</td>
        </tr>
        <tr>
          <td>iPhone 11</td>
        </tr>
        <tr>
          <td>iPhone XS / XS Max</td>
          <td rowspan="2">2018</td>
          <td rowspan="2">12.0</td>
          <td rowspan="2">12.0</td>
        </tr>
        <tr>
          <td>iPhone XR</td>
        </tr>
        <tr>
          <td>iPhone X</td>
          <td rowspan="2">2017</td>
          <td rowspan="2">11.0</td>
          <td rowspan="2">11.0</td>
        </tr>
        <tr>
          <td>iPhone 8 / 8 Plus</td>
        </tr>
        <tr>
          <td>iPhone 7 / 7 Plus</td>
          <td rowspan="2">2016</td>
          <td>10.0.1</td>
          <td>10.0</td>
        </tr>
        <tr>
          <td>iPhone SE (gen 1)</td>
          <td rowspan="2">9.0</td>
          <td rowspan="2">9.0</td>
        </tr>
        <tr>
          <td>iPhone 6s / 6s Plus</td>
          <td>2015</td>
        </tr>
        <tr>
          <td>iPhone 6 / 6 Plus</td>
          <td>2014</td>
          <td>8.0</td>
          <td rowspan="2">12</td>
          <td>8.0</td>
          <td rowspan="2">12.1.2</td>
        </tr>
        <tr>
          <td>iPhone 5s</td>
          <td rowspan="2">2013</td>
          <td rowspan="2">7.0</td>
          <td rowspan="2">7.0</td>
        </tr>
        <tr>
          <td>iPhone 5c</td>
          <td rowspan="2">10</td>
          <td rowspan="2">10.0</td>
        </tr>
        <tr>
          <td>iPhone 5</td>
          <td>2012</td>
          <td>6.0</td>
          <td>6.0</td>
        </tr>
        <tr>
          <td>iPhone 4s</td>
          <td>2011</td>
          <td>5.0</td>
          <td>9</td>
          <td>5.1</td>
          <td>9.0</td>
        </tr>
        <tr>
          <td>iPhone 4</td>
          <td>2010</td>
          <td>4.0</td>
          <td>7.1.2</td>
          <td>4.0.5(defineProperty)</td>
          <td>7.0</td>
        </tr>
        <tr>
          <td>iPhone 3GS</td>
          <td>2009</td>
          <td>3.0</td>
          <td>6</td>
          <td>4.0</td>
          <td>6.0</td>
        </tr>
        <tr>
          <td>iPhone 3G</td>
          <td>2008</td>
          <td>2.0</td>
          <td>4</td>
          <td>3.1.1</td>
          <td>5.0.2</td>
        </tr>
        <tr>
          <td>iPhone (gen 1)</td>
          <td>2007</td>
          <td>1.0</td>
          <td>3</td>
          <td>3.0</td>
          <td>4.0</td>
        </tr>
      </tbody>
    </table>
    <p class="divider">多语言设置</p>
    <div class="language-switcher">
      <button @click="switchLanguage('zh')" :class="{ 'active': currentLanguage === 'zh' }">中文</button>
      <button @click="switchLanguage('en')" :class="{ 'active': currentLanguage === 'en' }">English</button>
      <button @click="switchLanguage('ja')" :class="{ 'active': currentLanguage === 'ja' }">日本語</button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'SafariList',
  data () {
    return {
      currentLanguage: 'zh'
    }
  },
  ready: function () {
    // Initialize current language from i18n instance
    this.currentLanguage = this.$i18n.locale
  },
  methods: {
    switchLanguage: function (lang) {
      this.currentLanguage = lang
      this.$i18n.locale = lang
    }
  }
}
</script>

<style scoped>
.list-container {
  margin: 24px;
  flex: 1;
  -webkit-flex: 1;
  -webkit-box-flex: 1;
}
.vux-checker-box {
  cursor: pointer;
}
.checker-popup {
  background: rgba(255,255,255,0.5);
}
.demo1-item {
  border: 1px solid #ececec;
  padding: 5px 15px;
}
.demo1-item-selected {
  border: 1px solid #cc8231;
}

.vux-checker-item {
  display: inline-block;
}
.language-switcher {
  margin-bottom: 20px;
  text-align: right;
}

.language-switcher button {
  margin-left: 10px;
  padding: 5px 15px;
  border: 1px solid #ccc;
  background: #fff;
  cursor: pointer;
  border-radius: 4px;
}

.language-switcher button.active {
  background: #1890ff;
  color: #fff;
  border-color: #1890ff;
}

.vux-checker-box {
  cursor: pointer;
}
.checker-popup {
  background: rgba(255,255,255,0.5);
}
.demo1-item {
  border: 1px solid #ececec;
  padding: 5px 15px;
}
.demo1-item-selected {
  border: 1px solid #cc8231;
}

.vux-checker-item {
  display: inline-block;
}
table {
  border-collapse: collapse;
  font-size: 12px;
  margin: 16px 0;
  padding: 0
}

table tr th {
  font-weight: normal;
  text-align: center
}
th {
  border: 1px solid #aaa;
}

table tr td {
  border: 1px solid #aaa;
  padding: 1px 16px;
  font-size: 14px
}

table tbody tr:nth-child(2n-1) {
  background-color: #f8f8f8;
}
</style>