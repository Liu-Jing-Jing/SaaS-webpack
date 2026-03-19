<style>
.red {
  color: #f00;
}
</style>

<template>
  <div class="a_vue">
    <h2 class="red">{{msg}}</h2>
  </div>
</template>

<script>
module.exports = {
  data: function () {
    return {
      msg: 'Hello from Component A!'
    }
  }
}
</script>