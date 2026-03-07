<template>
  <div id="container">
    <!-- Element UI Components -->
    <div style="padding: 20px;" v-if="isPc">
      <h3>商品管理列表</h3>
      <div class="search_wrapper" style="margin-bottom: 20px;">
        <el-input v-model="searchName" placeholder="搜索商品名称" style="width: 200px; margin-bottom: 10px;"></el-input>
        <el-input v-model="searchPrice" placeholder="搜索价格" style="width: 200px; margin-bottom: 10px;"></el-input>
        <select class="el-input__inner" v-model="searchCategory" style="width: 200px; height: 36px; padding: 5px;">
          <option value="">选择商品分类</option>
          <option
            v-for="option in optionsNormal"
            :key="option.value"
            :label="option.label"
            :value="option.value">
          ></option>
        </select>
      </div>
      <div class="table_wrapper">
        <el-table :data="filteredGridData" :stripe="true" border>
          <el-table-column property="id" label="编号"></el-table-column>
          <el-table-column property="name" label="商品名称"></el-table-column>
          <el-table-column property="category" label="商品分类"></el-table-column>
          <el-table-column property="retailPrice" label="零售价"></el-table-column>
          <el-table-column property="wholesalePrice" label="批发价"></el-table-column>
          <el-table-column property="inventory" label="库存"></el-table-column>
          <el-table-column property="unit" label="单位"></el-table-column>
          <el-table-column property="entryDate" label="入库日期"></el-table-column>
          <el-table-column property="barcode" label="条形码"></el-table-column>
        </el-table>
      </div>
    </div>
    <div class="Mobile-low-end" v-else>
        <label class="form-label">预期完成时间</label>
        <el-date-editor
          v-model="expectedTime"
          type="datetime"
          placeholder="选择日期范围"
          format="YYYY-MM-dd HH:mm:ss">
        </el-date-editor>
      <group>
        <a class="weui_cell" href="javascript:;" v-for="item in gridData" :key="item.key" @click="clickProduct(item)">
          <div class="weui_cell_bd weui_cell_primary">
            <p>{{item.name}}</p>
          </div>
          <div class="weui_cell_ft with_arrow">
            {{item.retailPrice}}
          </div>
        </a>
        请升级设备 {{ userAgentString }}
      </group>
      <alert :show.sync="isShow" :title="selectProduct">
        <qrcode value="https://meng-zi.com"></qrcode>
      </alert>
    </div>
  </div>
</template>

<script>
import Qrcode from './components/qrcode'
import Alert from './components/Alert'
import Number from './components/Number'
import Cell from './components/Cell'
import Group from './components/Group'
import Btn from './components/Button'
import Tip from './components/tip'
import Boolean from './components/Boolean'
import GroupTitle from './components/Group-title'
import DevTip from './components/Dev-tip'
import Radio from './components/Radio'
import Checklist from './components/Checklist'
import Textarea from './components/Textarea'

export default {
  components: {
    Qrcode,
    Alert,
    Radio,
    Number,
    Cell,
    Group,
    Btn,
    Tip,
    Boolean,
    DevTip,
    GroupTitle,
    Checklist,
    Textarea
  },
  data: function () {
    return {
      isShow: false,
      expectedTime: '',
      selectProduct: '',
      // Element UI 组件数据
      numberValidateForm: {
        age: ''
      },
      pickerOptions1: {
        shortcuts: [
          {
            text: '今天',
            onClick (picker) {
              picker.$emit('pick', new Date())
            }
          }, {
            text: '昨天',
            onClick (picker) {
              const date = new Date()
              date.setTime(date.getTime() - 3600 * 1000 * 24)
              picker.$emit('pick', date)
            }
          }, {
            text: '一周前',
            onClick (picker) {
              const date = new Date()
              date.setTime(date.getTime() - 3600 * 1000 * 24 * 7)
              picker.$emit('pick', date)
            }
          }
        ]
      },
      inputValue: '',
      dateValue: '',
      select: '',
      optionsNormal: [
        { label: '南孚电池', value: '南孚电池' },
        { label: '三A扑克牌', value: '三A扑克牌' },
        { label: '热水袋', value: '热水袋' },
        { label: '充电宝', value: '充电宝' },
        { label: '数据线', value: '数据线' }
      ],
      // 搜索条件
      searchName: '',
      searchPrice: '',
      searchCategory: '',
      // 商品分类
      categories: ['南孚电池', '华泰电池', '金童子电池', '三A扑克牌', '姚记扑克牌', '数据线', '充电宝', '过节红包', '热水袋'],
      // 原有数据
      list: [
        { text: '广东', value: 'gd' },
        { text: '广西', value: 'gx' }
      ],
      gridData: [
        {
          id: '10001',
          name: '南孚电池5号',
          category: '南孚电池',
          retailPrice: '￥2.5 (两节)',
          wholesalePrice: '￥13 (6节整装)',
          inventory: 500,
          unit: '节',
          entryDate: '2024-01-15',
          barcode: '6901234567890'
        },
        {
          id: '10002',
          name: '南孚电池7号',
          category: '南孚电池',
          retailPrice: '￥2.5 (两节)',
          wholesalePrice: '￥13 (6节整装)',
          inventory: 450,
          unit: '节',
          entryDate: '2024-01-18',
          barcode: '6901234567891'
        },
        {
          id: '10003',
          name: '华泰电池5号',
          category: '华泰电池',
          retailPrice: '￥1.8 (两节)',
          wholesalePrice: '￥10 (6节整装)',
          inventory: 600,
          unit: '节',
          entryDate: '2024-02-01',
          barcode: '6902234567890'
        },
        {
          id: '10004',
          name: '华泰电池7号',
          category: '华泰电池',
          retailPrice: '￥1.8 (两节)',
          wholesalePrice: '￥10 (6节整装)',
          inventory: 550,
          unit: '节',
          entryDate: '2024-02-05',
          barcode: '6902234567891'
        },
        {
          id: '10005',
          name: '金童子电池5号',
          category: '金童子电池',
          retailPrice: '￥1.5 (两节)',
          wholesalePrice: '￥8 (6节整装)',
          inventory: 700,
          unit: '节',
          entryDate: '2024-02-10',
          barcode: '6903234567890'
        },
        {
          id: '10006',
          name: '金童子电池7号',
          category: '金童子电池',
          retailPrice: '￥1.5 (两节)',
          wholesalePrice: '￥8 (6节整装)',
          inventory: 650,
          unit: '节',
          entryDate: '2024-02-15',
          barcode: '6903234567891'
        },
        {
          id: '10007',
          name: '三A扑克牌',
          category: '三A扑克牌',
          retailPrice: '￥5 (副)',
          wholesalePrice: '￥500 (盒)',
          inventory: 200,
          unit: '副',
          entryDate: '2024-01-20',
          barcode: '6904234567890'
        },
        {
          id: '10008',
          name: '姚记扑克牌',
          category: '姚记扑克牌',
          retailPrice: '￥4.5 (副)',
          wholesalePrice: '￥450 (盒)',
          inventory: 250,
          unit: '副',
          entryDate: '2024-01-25',
          barcode: '6905234567890'
        },
        {
          id: '10009',
          name: '南孚电池1号',
          category: '南孚电池',
          retailPrice: '￥3 (两节)',
          wholesalePrice: '￥15 (6节整装)',
          inventory: 300,
          unit: '节',
          entryDate: '2024-03-01',
          barcode: '6901234567892'
        },
        {
          id: '10010',
          name: '华泰电池1号',
          category: '华泰电池',
          retailPrice: '￥2.2 (两节)',
          wholesalePrice: '￥12 (6节整装)',
          inventory: 350,
          unit: '节',
          entryDate: '2024-03-05',
          barcode: '6902234567892'
        },
        {
          id: '10011',
          name: '苹果数据线',
          category: '数据线',
          retailPrice: '￥15 (条)',
          wholesalePrice: '￥100 (箱)',
          inventory: 150,
          unit: '条',
          entryDate: '2024-03-10',
          barcode: '6906234567890'
        },
        {
          id: '10012',
          name: '安卓数据线',
          category: '数据线',
          retailPrice: '￥10 (条)',
          wholesalePrice: '￥80 (箱)',
          inventory: 200,
          unit: '条',
          entryDate: '2024-03-12',
          barcode: '6906234567891'
        },
        {
          id: '10013',
          name: 'Type-C数据线',
          category: '数据线',
          retailPrice: '￥12 (条)',
          wholesalePrice: '￥90 (箱)',
          inventory: 180,
          unit: '条',
          entryDate: '2024-03-15',
          barcode: '6906234567892'
        },
        {
          id: '10014',
          name: '5000mAh充电宝',
          category: '充电宝',
          retailPrice: '￥50 (个)',
          wholesalePrice: '￥3000 (箱)',
          inventory: 80,
          unit: '个',
          entryDate: '2024-03-20',
          barcode: '6907234567890'
        },
        {
          id: '10015',
          name: '10000mAh充电宝',
          category: '充电宝',
          retailPrice: '￥80 (个)',
          wholesalePrice: '￥4800 (箱)',
          inventory: 60,
          unit: '个',
          entryDate: '2024-03-22',
          barcode: '6907234567891'
        },
        {
          id: '10016',
          name: '20000mAh充电宝',
          category: '充电宝',
          retailPrice: '￥120 (个)',
          wholesalePrice: '￥7200 (箱)',
          inventory: 40,
          unit: '个',
          entryDate: '2024-03-25',
          barcode: '6907234567892'
        },
        {
          id: '10017',
          name: '小红包',
          category: '过节红包',
          retailPrice: '￥2 (个)',
          wholesalePrice: '￥100 (包)',
          inventory: 500,
          unit: '个',
          entryDate: '2024-01-28',
          barcode: '6908234567890'
        },
        {
          id: '10018',
          name: '中红包',
          category: '过节红包',
          retailPrice: '￥3 (个)',
          wholesalePrice: '￥150 (包)',
          inventory: 400,
          unit: '个',
          entryDate: '2024-01-30',
          barcode: '6908234567891'
        },
        {
          id: '10019',
          name: '大红包',
          category: '过节红包',
          retailPrice: '￥5 (个)',
          wholesalePrice: '￥250 (包)',
          inventory: 300,
          unit: '个',
          entryDate: '2024-02-01',
          barcode: '6908234567892'
        },
        {
          id: '10020',
          name: '卡通红包套装',
          category: '过节红包',
          retailPrice: '￥15 (套)',
          wholesalePrice: '￥800 (箱)',
          inventory: 100,
          unit: '套',
          entryDate: '2024-02-05',
          barcode: '6908234567893'
        },
        {
          id: '10021',
          name: '小型热水袋',
          category: '热水袋',
          retailPrice: '￥15 (个)',
          wholesalePrice: '￥600 (箱)',
          inventory: 120,
          unit: '个',
          entryDate: '2024-02-20',
          barcode: '6909234567890'
        },
        {
          id: '10022',
          name: '中型热水袋',
          category: '热水袋',
          retailPrice: '￥25 (个)',
          wholesalePrice: '￥1000 (箱)',
          inventory: 90,
          unit: '个',
          entryDate: '2024-02-22',
          barcode: '6909234567891'
        },
        {
          id: '10023',
          name: '大型热水袋',
          category: '热水袋',
          retailPrice: '￥35 (个)',
          wholesalePrice: '￥1400 (箱)',
          inventory: 70,
          unit: '个',
          entryDate: '2024-02-25',
          barcode: '6909234567892'
        },
        {
          id: '10024',
          name: 'USB充电热水袋',
          category: '热水袋',
          retailPrice: '￥45 (个)',
          wholesalePrice: '￥1800 (箱)',
          inventory: 50,
          unit: '个',
          entryDate: '2024-03-01',
          barcode: '6909234567893'
        },
        {
          id: '10025',
          name: '防风打火机',
          category: '打火机',
          retailPrice: '￥2 (个)',
          wholesalePrice: '￥1800 (箱)',
          inventory: 50,
          unit: '支',
          entryDate: '2025-03-01',
          barcode: '6909234567893'
        }
      ],
      selected1: '广西',
      value1: '',
      submit001: 'click me',
      disable001: false,
      radio001: ['China', 'Japan'],
      radio001Value: 'China',
      radio002Value: 'Japan',
      commonList: ['China', 'Japan', 'America'],
      checklist001: [],
      checklist002: ['China', 'Japan'],
      checklist003: ['China', 'Japan'],
      checklist004: [],
      checklist005: ['01', '02', '03'],
      checklist005Value: []
    }
  },
  computed: {
    filteredGridData: function () {
      return this.gridData.filter(item => {
        const nameMatch = !this.searchName || item.name.includes(this.searchName)
        const priceMatch = !this.searchPrice || String(item.retailPrice).includes(this.searchPrice)
        const categoryMatch = !this.searchCategory || item.category === this.searchCategory
        return nameMatch && priceMatch && categoryMatch
      })
    },
    // 非iPhone或者安卓设备
    isPc () {
      return this.getOSTypes().isPc
    },
    userAgentString () {
      return window.navigator.userAgent
    }
  },
  methods: {
    clickProduct (product) {
      this.isShow = true
      this.selectProduct = product.name + '产品二维码'
      // window.scrollTo(0, 0)
    },
    getOSTypes () {
      var ua = navigator.userAgent
      var isWindowsPhone = /(?:Windows Phone)/.test(ua)
      var isSymbian = /(?:SymbianOS)/.test(ua) || isWindowsPhone
      var isAndroid = /(?:Android)/.test(ua)
      var isFireFox = /(?:Firefox)/.test(ua)
      var isChrome = /(?:Chrome|CriOS)/.test(ua)
      var isTablet = /(?:iPad|PlayBook)/.test(ua) || (isAndroid && !/(?:Mobile)/.test(ua)) || (isFireFox && /(?:Tablet)/.test(ua))
      var isPhone = /(?:iPhone)/.test(ua) && !isTablet
      var isPc = !isPhone && !isAndroid
      return {
          isTablet: isTablet,
          isPhone: isPhone,
          isSymbian: isSymbian,
          isAndroid: isAndroid,
          isPc: isPc,
          isFireFox: isFireFox,
          isChrome: isChrome
      }
    },
    changeTextarea: function () {
      // console.log('textarea---change event')
    },
    submitForm: function (formName) {
      this.$refs[formName].validate(function (valid) {
        if (valid) {
          alert('submit!')
        } else {
          // console.log('error submit!!')
          return false
        }
      })
    },
    resetForm: function (formName) {
      this.$refs[formName].resetFields()
    },
    handleClick: function () {
      alert('按钮被点击了！')
    },
    change: function (value) {
      // console.log('change:', value, 'parent value:', this.selected1)
      // console.log('parent value1', this.value1)
      this.selected1 = value
    },
    processButton001: function () {
      this.submit001 = 'processing'
      this.disable001 = true
    }
  }
}
</script>

<style lang="css">
</style>
