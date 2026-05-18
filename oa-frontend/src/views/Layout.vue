<template>
  <div class="main-layout">
    <aside class="sidebar">
      <div class="sidebar-header">
        <div class="sidebar-logo">
          <span>🏫</span>
          <span>校园OA系统</span>
        </div>
      </div>
      <nav class="sidebar-menu">
        <div 
          v-for="item in menuItems" 
          :key="item.path"
          class="menu-item"
          :class="{ active: $route.path === item.path }"
          @click="handleMenuClick(item.path)"
        >
          <span class="icon">{{ item.icon }}</span>
          <span class="text">{{ item.label }}</span>
        </div>
      </nav>
      <div class="sidebar-footer">
        <div class="user-info">
          <div class="user-avatar">{{ user?.realName?.charAt(0) || 'U' }}</div>
          <div>
            <div class="user-name">{{ user?.realName || '用户' }}</div>
            <div class="user-role">{{ roleName }}</div>
          </div>
        </div>
      </div>
    </aside>
    
    <main class="content">
      <header class="header">
        <h2 class="header-title">{{ currentTitle }}</h2>
        <div class="header-right">
          <span class="date">{{ currentDate }}</span>
          <span class="logout-btn" @click="handleLogout">退出登录</span>
        </div>
      </header>
      
      <div class="main-content">
        <router-view />
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'

const router = useRouter()

const user = ref(JSON.parse(localStorage.getItem('user') || 'null'))

const menuItems = [
  { path: '/dashboard', label: '校园首页', icon: '🏠' },
  { path: '/student', label: '学生管理', icon: '👨‍🎓' },
  { path: '/teacher', label: '教师管理', icon: '👨‍🏫' },
  { path: '/course', label: '课程管理', icon: '📚' },
  { path: '/score', label: '成绩管理', icon: '📊' },
  { path: '/notice', label: '校园公告', icon: '📢' },
  { path: '/leave', label: '请假审批', icon: '📝' },
  { path: '/user', label: '系统用户', icon: '👥' }
]

const roleName = computed(() => {
  const roles = { 1: '管理员', 2: '教师', 3: '学生' }
  return roles[user.value?.role] || '用户'
})

const currentTitle = computed(() => {
  const item = menuItems.find(i => i.path === router.currentRoute.value.path)
  return item?.label || '校园首页'
})

const currentDate = computed(() => {
  const now = new Date()
  return `${now.getFullYear()}年${now.getMonth() + 1}月${now.getDate()}日`
})

const handleMenuClick = (path) => {
  router.push(path)
}

const handleLogout = () => {
  localStorage.removeItem('user')
  ElMessage.success('退出成功')
  router.push('/login')
}
</script>

<style scoped>
</style>