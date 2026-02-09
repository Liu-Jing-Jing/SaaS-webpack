<template>
  <div id="app">
    <!-- Element UI Components -->
    <div style="padding: 20px;">
      <h3>商品管理列表</h3>
      <div style="margin-bottom: 20px;" class="flex-def">
        <el-input v-model="searchName" placeholder="搜索商品名称" style="width: 200px; margin-right: 10px;"></el-input>
        <el-input v-model="searchPrice" placeholder="搜索价格" style="width: 200px; margin-right: 10px;"></el-input>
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
      <div style="margin-bottom: 20px;">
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
      <div style="margin-bottom: 20px;">
        <label>Button:</label>
        <el-button title="test" @click="handleClick">默认按钮</el-button>
        <el-button type="primary" @click="handleClick">主要按钮</el-button>
        <el-button type="success" @click="handleClick">成功按钮</el-button>
        <el-button type="warning" @click="handleClick">警告按钮</el-button>
        <el-button type="danger" @click="handleClick">危险按钮</el-button>
      </div>
      <br>
      <textarea title="textarea" :max=200 @change="change" placeholder="请填写详细信息"></textarea>
      <div style="margin-bottom: 20px;width:80%">
        <label>Input:</label>
        <el-input v-model="inputValue" placeholder="请输入内容"></el-input>
        <p>输入内容: {{ inputValue }}</p>
      </div>
      <el-switch></el-switch>
      <!-- <el-form :model="numberValidateForm" ref="numberValidateForm" label-width="100px" class="demo-ruleForm">
        <el-form-item
          label="年龄"
          prop="age"
          :rules="[
            { required: true, message: '年龄不能为空'},
            { type: 'number', message: '年龄必须为数字值'}
          ]"
        >
          <el-input type="age" v-model="numberValidateForm.age" auto-complete="off"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="submitForm('numberValidateForm')">提交</el-button>
          <el-button @click="resetForm('numberValidateForm')">重置</el-button>
        </el-form-item>
      </el-form> -->
    </div>

    <!-- Original Components -->
    <br>
    <group title="boolean elements">
      <boolean title="default setting"></boolean>
      <boolean title="default true" :value=true></boolean>
    </group>
    <br>
    <number description="Default" title="Number"></number>
    <number description="listen to change events" title="Number" :value=0 :min=0 @change="change"></number>
    <number description="set width=100 // not work" title="Number" :width=100></number>
    <number description="set step=0.5" title="Number" :step=0.5></number>
    <number description="set value=1, min=-5 and max=8" title="Number" :min=-5 :max=8 :value=1></number>
    <number :value=10 :readonly=true description="set value and readonly" title="Number"></number>

    <group title='used as group element set type="inline"'>
      <number title="Number" :min=-5 :max=8 :value=1 type="inline"></number>
      <number title="Number" :min=-5 :max=8 :value=1 type="inline"></number>
      <div class="weui_cell weui_cell_switch">
        <div class="weui_cell_hd weui_cell_primary">Other element</div>
        <div class="weui_cell_ft">
          <input class="weui_switch" type="checkbox"/>
        </div>
      </div>
    </group>
    <br/>
    <br/>
    <selector description="no placeholder" title="省份" :options="list"></selector>
    <selector description="with placeholder" placeholder="请选择省份" title="省份" :options="list" @change="changeTextarea"></selector>
    <selector description="without title" placeholder="请选择省份" :options="list"></selector>
    <selector description="set value=广西" :selected.sync="selected1" :value.sync="value1" title="省份" :options="list"></selector>
    <selector description="readonly" selected="广东" :readonly=true title="省份" :options="list"></selector>
    <group title='used as a group element set type="inline"'>
      <selector placeholder="请选择省份" title="省份" :options="list" type="inline"></selector>
      <selector description="set 广西=selected" selected="广西" title="省份" :options="list" type="inline"></selector>
    </group>
  <br/>
  <br/>
  <group-title>types: default, primary, warn</group-title>
  <btn>submit</btn>
  <btn type="primary">Primary</btn>
  <btn type="warn">Delete</btn>
  <group-title>disabled</group-title>
  <btn :disabled=true>disable submit</btn>
  <btn type="primary" :disabled=true>disable primary</btn>
  <btn type="warn" :disabled=true>disable Delete</btn>

  <group-title>use :text and :disabled</group-title>
  <btn :text="submit001" :disabled="disable001" @click="processButton001" type="primary"></btn>

<br>
<br>

 <number description="Default" title="Number"></number>
 <tip>I am a tip.</tip>

  <number description="Default" title="Number"></number>
  <tip align="center">I am a tip align center.</tip>
  
  <br>
  <br>
  <dev-tip>单选不需要使用 group</dev-tip>
  <radio title="default" :options="radio001" @change="change"></radio>
  <radio title="preselect 'China'" :options="radio001" value="China"></radio>

  <radio :title="'fill mode value is '+radio001Value" :fill_mode=true :options="radio001" :value.sync="radio001Value" @change="change"></radio>

  <radio title="fill mode with custom placeholder and label" :fill_mode=true fill_label="Other" fill_placeholder="填写其他的哦" :options="radio001" @change="change"></radio>
  <br>
  <br>
  <checklist title="default checklist" :options="commonList" :value.sync="checklist001" @change="change"></checklist>

  <checklist title="preselect China and Japan" :options="commonList" :value.sync="checklist002" @change="change"></checklist>

  <checklist title="set max=2" :options="commonList" :value.sync="checklist003" :max=2 @change="change"></checklist>

  <checklist title="set required=false and no min-error will show" :options="commonList" :value.sync="checklist004" :max=2 :required=false @change="change"></checklist>

  <checklist title="set random_order=true" :random_order=true :options="checklist005" :value.sync="checklist005Value" @change="change"></checklist>
</template>

<script>
import Number from './components/Number'
import Selector from './components/Select'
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
    Radio,
    Number,
    Selector,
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
      // Element UI 组件数据
      numberValidateForm: {
        age: ''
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
    }
  },
  methods: {
    changeTextarea: function () {
      console.log('textarea---change event')
    },
    submitForm: function (formName) {
      this.$refs[formName].validate(function (valid) {
        if (valid) {
          alert('submit!')
        } else {
          console.log('error submit!!')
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
      console.log('change:', value, 'parent value:', this.selected1)
      console.log('parent value1', this.value1)
      this.selected1 = value
    },
    processButton001: function () {
      this.submit001 = 'processing'
      this.disable001 = true
    }
  }
}
</script>

<style>

body {
  font-family: Helvetica, sans-serif;
  background-color: #fbf9fe;
}
.weui_cell_box.weui_cell {
  padding: 0;
}
</style>
