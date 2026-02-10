<template>
  <router-view  transition transition-mode="out-in"></router-view>
</template>

<script>
import Home from './views/Home'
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
    Home,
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
