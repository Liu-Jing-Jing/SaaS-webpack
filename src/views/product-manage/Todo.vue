<template>
  <div class="todo-container">
    <div class="todo-header">
      <h2>待办事项管理</h2>
    </div>
    
    <!-- Add Todo Form -->
    <div class="todo-form">
      <div class="form-item">
        <label class="form-label">标题</label>
        <el-input :model.sync="todoForm.title" placeholder="请输入待办事项标题"></el-input>
      </div>
      <div class="form-item">
        <label class="form-label">详情</label>
        <el-input
          :model.sync="todoForm.detail"
          placeholder="请输入待办事项详情">
        </el-input>
      </div>
      <div class="form-item">
        <label class="form-label">预期完成时间</label>
        <el-input
          :model.sync="todoForm.expectedTime"
          placeholder="预期时间">
        </el-input>
      </div>
      <div class="form-item">
        <label class="form-label">预期完成时间</label>
        <el-date-editor
          v-model="todoForm.expectedTime"
          type="datetime"
          placeholder="选择日期范围"
          format="YYYY-MM-dd HH:mm:ss">
        </el-date-editor>
      </div>
      <div class="form-item">
        <button type="button" class="add-btn" @click="addTodo">添加</button>
      </div>
    </div>

    <!-- Todo List Table -->
    <div class="todo-list">
      <el-table :data="todoList"  selection-mode="single"  :stripe="true" style="width: 100%;">
        <el-table-column property="createTime" label="创建时间" width="200"></el-table-column>
        <el-table-column property="title" label="标题" width="200"></el-table-column>
        <el-table-column property="detail" label="详情" width="500"></el-table-column>
        <el-table-column property="expectedTime" label="预期完成时间" width="200">
          <template scope="scope">
            {{ scope.row.expectedTime }}
          </template>
        </el-table-column>
        <el-table-column label="操作" width="100">
          <template scope="scope">
            <button type="button" class="delete-btn" @click="deleteTodo(scope.$index)">删除</button>
          </template>
        </el-table-column>
      </el-table>
    </div>
  </div>
</template>

<script>
export default {
  name: 'Todo',
  data () {
    return {
      todoForm: {
        title: '',
        detail: '',
        expectedTime: ''
      },
      todoList: []
    }
  },
  ready: function () {
    this.loadTodos()
  },
  methods: {
    $message: function () {
      alert('提示')
    },
    // 格式化日期时间
    formatDateTime: function (date) {
      if (!date) return ''
      // 如果是日期范围数组，格式化为 "开始时间 ~ 结束时间"
      if (Array.isArray(date) && date.length === 2) {
        var startDate = this.formatSingleDate(date[0])
        var endDate = this.formatSingleDate(date[1])
        return startDate + ' ~ ' + endDate
      }
      // 单个日期
      return this.formatSingleDate(date)
    },
    // 格式化单个日期
    formatSingleDate: function (date) {
      if (!date) return ''
      var d = new Date(date)
      var year = d.getFullYear()
      var month = String(d.getMonth() + 1).padStart(2, '0')
      var day = String(d.getDate()).padStart(2, '0')
      var hours = String(d.getHours()).padStart(2, '0')
      var minutes = String(d.getMinutes()).padStart(2, '0')
      var seconds = String(d.getSeconds()).padStart(2, '0')
      return year + '-' + month + '-' + day + ' ' + hours + ':' + minutes + ':' + seconds
    },
    // 添加待办事项
    addTodo: function () {
      // 非空判断
      if (!this.todoForm.title || this.todoForm.title.trim() === '') {
        this.$message({
          type: 'warning',
          message: '请输入标题'
        })
        return
      }
      if (!this.todoForm.expectedTime || this.todoForm.expectedTime.length === 0) {
        this.$message({
          type: 'warning',
          message: '请选择预期完成时间'
        })
        return
      }
      var newTodo = {
        createTime: this.formatDateTime(new Date()),
        title: this.todoForm.title,
        detail: this.todoForm.detail || '',
        expectedTime: this.formatDateTime(this.todoForm.expectedTime)
      }
      this.todoList.push(newTodo)
      this.saveTodos()
      this.resetForm()
      this.$message({
        type: 'success',
        message: '添加成功'
      })
    },
    // 删除待办事项
    deleteTodo: function (index) {
      this.$message({
        type: 'warning',
        message: '确定要删除这条待办事项吗？',
        showClose: true,
        duration: 0,
        customClass: 'confirm-message',
        onClose: function () {
          // 用户点击关闭，不删除
        }
      })
      // 使用 confirm 进行确认
      var self = this
      this.$message({
        type: 'warning',
        message: '确定要删除这条待办事项吗？',
        showConfirmButton: true,
        showCancelButton: true,
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        callback: function (action) {
          if (action === 'confirm') {
            self.todoList.splice(index, 1)
            self.saveTodos()
            self.$message({
              type: 'success',
              message: '删除成功'
            })
          }
        }
      })
    },
    // 保存到 localStorage
    saveTodos: function () {
      localStorage.setItem('productTodos', JSON.stringify(this.todoList))
    },
    // 从 localStorage 加载
    loadTodos: function () {
      var savedTodos = localStorage.getItem('productTodos')
      if (savedTodos) {
        try {
          this.todoList = JSON.parse(savedTodos)
        } catch (e) {
          console.error('加载待办事项失败:', e)
          this.todoList = []
        }
      }
    },
    // 重置表单
    resetForm: function () {
      this.todoForm.title = ''
      this.todoForm.detail = ''
      this.todoForm.expectedTime = ''
    }
  }
}
</script>

<style lang="css">
.todo-container {
  padding: 24px;
  flex: 1;
  -webkit-flex: 1;
  -webkit-box-flex: 1;
  overflow-y: scroll;
  background-color: #fff;
}

.todo-header {
  margin-bottom: 24px;
  border-bottom: 1px solid #e8e8e8;
  padding-bottom: 16px;
}

.todo-header h2 {
  margin: 0;
  font-size: 20px;
  font-weight: 500;
  color: #333;
}

.todo-form {
  margin-bottom: 24px;
  padding: 24px;
  background-color: #fafafa;
  border-radius: 4px;
  border: 1px solid #e8e8e8;
}

.form-item {
  margin-bottom: 20px;
}

.form-item:last-child {
  margin-bottom: 0;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

.add-btn {
  padding: 8px 24px;
  background-color: #1890ff;
  color: #fff;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
  transition: all 0.3s;
}

.add-btn:hover {
  background-color: #40a9ff;
}

.delete-btn {
  padding: 4px 12px;
  background-color: #ff4d4f;
  color: #fff;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 12px;
  transition: all 0.3s;
}

.delete-btn:hover {
  background-color: #ff7875;
}

.todo-list {
  margin-top: 24px;
}
</style>
