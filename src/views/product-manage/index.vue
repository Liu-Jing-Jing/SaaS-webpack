<template>
  <div class="page-container flex-def">
    <!-- Sidebar -->
    <div class="ant-aside flex-def flex-zTopBottom">
      <div class="ant-aside-logo flex-def">
        <h3>Product Manage</h3>
      </div>
      <ul class="ant-menu">
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'list' }" @click="activeMenu = 'list'">
          <span class="ant-menu-icon">📋</span>
          <span class="ant-menu-title">产品列表</span>
        </li>
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'category' }" @click="activeMenu = 'category'">
          <span class="ant-menu-icon">📁</span>
          <span class="ant-menu-title">产品分类</span>
        </li>
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'add' }" @click="activeMenu = 'add'">
          <span class="ant-menu-icon">➕</span>
          <span class="ant-menu-title">添加产品</span>
        </li>
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'settings' }" @click="activeMenu = 'settings'">
          <span class="ant-menu-icon">🔧</span>
          <span class="ant-menu-title">设置</span>
        </li>
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'safari' }" @click="activeMenu = 'safari'">
          <span class="ant-menu-icon">🌐</span>
          <span class="ant-menu-title">Safari兼容列表</span>
        </li>
        <li class="ant-menu-item" :class="{ 'active': activeMenu === 'todo' }" @click="activeMenu = 'todo'">
          <span class="ant-menu-icon">✅</span>
          <span class="ant-menu-title">待办事项</span>
        </li>
      </ul>
    </div>
    <!-- Main Content -->
    <div class="ant-main flex-def">
      <router-view></router-view>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ProductManage',
  data () {
    return {
      activeMenu: 'safari'  // Default value, will be updated in ready()
    }
  },
  ready: function () {
    // Initialize activeMenu from current route (now $route is available)
    this.activeMenu = this.getMenuFromRoute()
    // Initialize route based on current activeMenu
    this.updateRoute()
  },
  watch: {
    'activeMenu': function (newVal, oldVal) {
      this.updateRoute()
    }
  },
  methods: {
    getMenuFromRoute: function () {
      // Map current route to activeMenu, default to 'safari' if no secondary route
      // Add null check for iOS 4.3 compatibility - $route might not be available immediately
      var path = (this.$route && this.$route.path) ? this.$route.path : ''
      var menuMap = {
        '/product/list': 'list',
        '/product/category': 'category',
        '/product/add': 'add',
        '/product/settings': 'settings',
        '/product/safari': 'safari',
        '/product/todo': 'todo'
      }
      return menuMap[path] || 'safari'
    },
    updateRoute: function () {
      // Add null check for iOS 4.3 compatibility - $route might not be available immediately
      if (!this.$route || !this.$route.router) {
        return
      }
      var routeMap = {
        'list': '/product/list',
        'category': '/product/category',
        'add': '/product/add',
        'settings': '/product/settings',
        'safari': '/product/safari',
        'todo': '/product/todo'
      }
      var targetRoute = routeMap[this.activeMenu] || '/product/list'
      this.$route.router.go(targetRoute)
    }
  }
}
</script>

<style lang="css">
.page-container {
  display: flex;
  display: -webkit-box;
  height: 100vh;
  overflow: hidden;
  -webkit-box-flex: 1;
}

.ant-aside {
  width: 200px;
  background-color: #001529;
  color: rgba(255, 255, 255, 0.65);
  display: flex;
  flex-direction: column;
  box-shadow: 2px 0 8px rgba(0, 0, 0, 0.15);
}

.ant-aside-logo {
  height: 64px;
  display: flex;
  padding: 24px 10px 0 24px;
  display: -webkit-box;
  align-items: center;
  justify-content: center;
  background-color: #002140;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.ant-aside-logo h3 {
  color: #fff;
  margin: 0;
  font-size: 18px;
  font-weight: 500;
}

.ant-menu {
  list-style: none;
  padding: 0;
  margin: 0;
  flex: 1;
  -webkit-box-flex: 1;
}

.ant-menu-item {
  height: 48px;
  line-height: 48px;
  padding: 0 24px;
  cursor: pointer;
  transition: all 0.3s;
  display: -webkit-box;
  /* 老版本语法: Safari, iOS, Android browser, older WebKit browsers. */
  display: -moz-box;
  /* 老版本语法: Firefox (buggy) */
  display: -ms-flexbox;
  /* 混合版本语法: IE 10 */
  display: -webkit-flex;
  /* 新版本语法: Chrome 21+ */
  display: flex;
  /* 新版本语法: Opera 12.1, Firefox 22+ */
  align-items: center;
  font-size: 14px;
}

.ant-menu-item:hover {
  color: #fff;
  background-color: rgba(255, 255, 255, 0.08);
}

.ant-menu-item.active {
  color: #fff;
  background-color: #1890ff;
}

.ant-menu-icon {
  margin-right: 12px;
  font-size: 16px;
  width: 16px;
  text-align: center;
}

.ant-menu-title {
  -webkit-box-flex: 1;
  flex: 1;
}

.ant-main {
  flex: 1;
  -webkit-box-flex: 1;
  overflow-y: auto;
  overflow-x: auto;
  background-color: #f0f2f5;
}

</style>
