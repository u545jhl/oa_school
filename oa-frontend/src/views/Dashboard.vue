<template>
  <div class="dashboard">
    <section class="welcome-banner">
      <div class="welcome-text">
        <h2 class="welcome-title">{{ greeting }}，{{ userName }}</h2>
        <p class="welcome-desc">欢迎使用校园 OA 管理系统，今日是 {{ todayText }}</p>
      </div>
      <div class="welcome-badge">🏫 智慧校园</div>
    </section>

    <section class="stats-grid">
      <div
        v-for="item in statCards"
        :key="item.key"
        class="stat-card"
        :class="item.theme"
        @click="goTo(item.path)"
      >
        <div class="stat-icon">{{ item.icon }}</div>
        <div class="stat-body">
          <div class="stat-value">{{ loading ? '—' : item.value }}</div>
          <div class="stat-label">{{ item.label }}</div>
          <div class="stat-hint">{{ item.hint }}</div>
        </div>
      </div>
    </section>

    <section class="quick-actions">
      <h3 class="section-title">快捷入口</h3>
      <div class="action-grid">
        <button
          v-for="action in quickActions"
          :key="action.path"
          class="action-item"
          @click="goTo(action.path)"
        >
          <span class="action-icon">{{ action.icon }}</span>
          <span class="action-label">{{ action.label }}</span>
        </button>
      </div>
    </section>

    <section class="content-grid">
      <div class="panel-card">
        <div class="panel-header">
          <h3 class="panel-title">📢 最新公告</h3>
          <button class="panel-link" @click="goTo('/notice')">查看全部</button>
        </div>
        <div class="panel-body">
          <div v-if="loading" class="panel-loading">加载中...</div>
          <div v-else-if="recentNotices.length" class="notice-list">
            <div
              v-for="notice in recentNotices"
              :key="notice.id"
              class="notice-item"
              @click="goTo('/notice')"
            >
              <div class="notice-top">
                <span class="notice-title">{{ notice.title }}</span>
                <span :class="['notice-tag', notice.type === 1 ? 'tag-system' : 'tag-normal']">
                  {{ noticeTypeText(notice.type) }}
                </span>
              </div>
              <p class="notice-excerpt">{{ notice.content }}</p>
              <span class="notice-time">{{ formatDate(notice.createTime) }}</span>
            </div>
          </div>
          <div v-else class="empty-block">
            <span class="empty-icon">📭</span>
            <span>暂无公告</span>
          </div>
        </div>
      </div>

      <div class="panel-card">
        <div class="panel-header">
          <h3 class="panel-title">📝 待审批请假</h3>
          <button class="panel-link" @click="goTo('/leave')">去审批</button>
        </div>
        <div class="panel-body">
          <div v-if="loading" class="panel-loading">加载中...</div>
          <el-table v-else-if="pendingLeaves.length" :data="pendingLeaves" class="leave-table">
            <el-table-column prop="userName" label="申请人" width="90" />
            <el-table-column label="类型" width="72">
              <template #default="{ row }">
                {{ row.type === 1 ? '事假' : row.type === 2 ? '病假' : '其他' }}
              </template>
            </el-table-column>
            <el-table-column label="请假时间" min-width="140">
              <template #default="{ row }">
                {{ row.startDate }} ~ {{ row.endDate }}
              </template>
            </el-table-column>
            <el-table-column prop="days" label="天数" width="60" />
            <el-table-column label="状态" width="80">
              <template #default>
                <span class="status-pill pending">待审批</span>
              </template>
            </el-table-column>
          </el-table>
          <div v-else class="empty-block success">
            <span class="empty-icon">✅</span>
            <span>当前没有待审批的请假</span>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const router = useRouter()
const loading = ref(true)

const stats = ref({
  students: 0,
  teachers: 0,
  courses: 0,
  pendingLeaves: 0
})

const recentNotices = ref([])
const pendingLeaves = ref([])

const user = ref(JSON.parse(localStorage.getItem('user') || 'null'))
const userName = computed(() => user.value?.realName || user.value?.username || '管理员')

const greeting = computed(() => {
  const hour = new Date().getHours()
  if (hour < 12) return '上午好'
  if (hour < 18) return '下午好'
  return '晚上好'
})

const todayText = computed(() => {
  const now = new Date()
  const weekdays = ['日', '一', '二', '三', '四', '五', '六']
  return `${now.getFullYear()}年${now.getMonth() + 1}月${now.getDate()}日 星期${weekdays[now.getDay()]}`
})

const statCards = computed(() => [
  {
    key: 'students',
    icon: '👨‍🎓',
    label: '在校学生',
    value: stats.value.students,
    hint: '学籍在册学生',
    path: '/student',
    theme: 'theme-blue'
  },
  {
    key: 'teachers',
    icon: '👨‍🏫',
    label: '在职教师',
    value: stats.value.teachers,
    hint: '当前授课教师',
    path: '/teacher',
    theme: 'theme-green'
  },
  {
    key: 'courses',
    icon: '📚',
    label: '开设课程',
    value: stats.value.courses,
    hint: '本学期课程',
    path: '/course',
    theme: 'theme-purple'
  },
  {
    key: 'pendingLeaves',
    icon: '⏳',
    label: '待审批请假',
    value: stats.value.pendingLeaves,
    hint: '需要及时处理',
    path: '/leave',
    theme: 'theme-orange'
  }
])

const quickActions = [
  { icon: '👨‍🎓', label: '学生管理', path: '/student' },
  { icon: '👨‍🏫', label: '教师管理', path: '/teacher' },
  { icon: '📚', label: '课程管理', path: '/course' },
  { icon: '📊', label: '成绩管理', path: '/score' },
  { icon: '📢', label: '校园公告', path: '/notice' },
  { icon: '📝', label: '请假审批', path: '/leave' }
]

const unwrapList = (res) => (res?.code === 200 && Array.isArray(res.data) ? res.data : [])

const noticeTypeText = (type) => {
  const map = { 1: '系统公告', 2: '教学通知', 3: '活动通知' }
  return map[type] || '通知'
}

const formatDate = (date) => {
  if (!date) return ''
  const d = new Date(date)
  if (Number.isNaN(d.getTime())) return String(date).slice(0, 10)
  return d.toLocaleDateString('zh-CN')
}

const goTo = (path) => {
  router.push(path)
}

const loadData = async () => {
  loading.value = true
  try {
    const [studentRes, teacherRes, courseRes, noticeRes, leaveRes] = await Promise.all([
      request.get('/api/student/list'),
      request.get('/api/teacher/list'),
      request.get('/api/course/list'),
      request.get('/api/notice/list'),
      request.get('/api/leave/list')
    ])

    const students = unwrapList(studentRes)
    const teachers = unwrapList(teacherRes)
    const courses = unwrapList(courseRes)
    const notices = unwrapList(noticeRes)
    const leaves = unwrapList(leaveRes)

    stats.value = {
      students: students.length,
      teachers: teachers.filter((t) => t.status !== 0).length,
      courses: courses.filter((c) => c.status !== 0).length,
      pendingLeaves: leaves.filter((l) => l.status === 0).length
    }

    recentNotices.value = [...notices]
      .sort((a, b) => new Date(b.createTime) - new Date(a.createTime))
      .slice(0, 4)

    pendingLeaves.value = leaves
      .filter((l) => l.status === 0)
      .slice(0, 6)
  } catch (err) {
    ElMessage.error('首页数据加载失败')
    console.error(err)
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.welcome-banner {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 24px 28px;
  border-radius: var(--radius-lg);
  background: linear-gradient(135deg, #5b7fff 0%, #7c9bff 50%, #9eb5ff 100%);
  color: #fff;
  box-shadow: var(--shadow-md);
}

.welcome-title {
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 8px;
}

.welcome-desc {
  font-size: 14px;
  opacity: 0.92;
}

.welcome-badge {
  font-size: 15px;
  font-weight: 500;
  padding: 10px 16px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 999px;
  backdrop-filter: blur(4px);
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}

.stat-card {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 18px 20px;
  background: var(--bg-card);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
  cursor: pointer;
  transition: transform var(--transition-fast), box-shadow var(--transition-fast);
}

.stat-card:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-md);
}

.stat-icon {
  width: 48px;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  border-radius: var(--radius-md);
}

.theme-blue .stat-icon { background: rgba(91, 127, 255, 0.12); }
.theme-green .stat-icon { background: rgba(82, 196, 26, 0.12); }
.theme-purple .stat-icon { background: rgba(114, 46, 209, 0.12); }
.theme-orange .stat-icon { background: rgba(250, 173, 20, 0.15); }

.stat-value {
  font-size: 28px;
  font-weight: 700;
  color: var(--text-primary);
  line-height: 1.2;
}

.stat-label {
  font-size: 14px;
  font-weight: 600;
  color: var(--text-primary);
  margin-top: 2px;
}

.stat-hint {
  font-size: 12px;
  color: var(--text-muted);
  margin-top: 2px;
}

.quick-actions {
  background: var(--bg-card);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  padding: 18px 20px;
  box-shadow: var(--shadow-sm);
}

.section-title {
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 14px;
}

.action-grid {
  display: grid;
  grid-template-columns: repeat(6, 1fr);
  gap: 12px;
}

.action-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: 14px 8px;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-md);
  background: var(--bg-hover);
  cursor: pointer;
  transition: all var(--transition-fast);
}

.action-item:hover {
  border-color: var(--primary-color);
  background: var(--primary-light);
  color: var(--primary-dark);
}

.action-icon {
  font-size: 22px;
}

.action-label {
  font-size: 13px;
  color: var(--text-secondary);
}

.action-item:hover .action-label {
  color: var(--primary-dark);
}

.content-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
}

.panel-card {
  background: var(--bg-card);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
  overflow: hidden;
}

.panel-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 14px 18px;
  border-bottom: 1px solid var(--border-light);
}

.panel-title {
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary);
}

.panel-link {
  font-size: 13px;
  color: var(--primary-color);
  background: none;
  border: none;
  cursor: pointer;
  padding: 0;
}

.panel-link:hover {
  color: var(--primary-dark);
  text-decoration: underline;
}

.panel-body {
  padding: 12px 16px 16px;
  min-height: 200px;
}

.panel-loading {
  text-align: center;
  color: var(--text-muted);
  padding: 48px 0;
}

.notice-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.notice-item {
  padding: 12px 14px;
  border-radius: var(--radius-md);
  background: var(--bg-hover);
  cursor: pointer;
  transition: background var(--transition-fast);
}

.notice-item:hover {
  background: var(--primary-light);
}

.notice-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 8px;
  margin-bottom: 6px;
}

.notice-title {
  font-size: 14px;
  font-weight: 600;
  color: var(--text-primary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.notice-tag {
  flex-shrink: 0;
  font-size: 11px;
  padding: 2px 8px;
  border-radius: 10px;
}

.tag-system {
  background: rgba(91, 127, 255, 0.15);
  color: var(--primary-dark);
}

.tag-normal {
  background: rgba(250, 173, 20, 0.15);
  color: #d48806;
}

.notice-excerpt {
  font-size: 13px;
  color: var(--text-secondary);
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  margin-bottom: 6px;
}

.notice-time {
  font-size: 12px;
  color: var(--text-muted);
}

.leave-table {
  width: 100%;
}

.status-pill {
  display: inline-block;
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 10px;
}

.status-pill.pending {
  background: rgba(250, 173, 20, 0.15);
  color: #d48806;
}

.empty-block {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 48px 16px;
  color: var(--text-muted);
  font-size: 14px;
}

.empty-block.success {
  color: var(--success-color);
}

.empty-icon {
  font-size: 32px;
}

@media (max-width: 1200px) {
  .stats-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .action-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 992px) {
  .content-grid {
    grid-template-columns: 1fr;
  }
  .welcome-banner {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }
}

@media (max-width: 576px) {
  .stats-grid,
  .action-grid {
    grid-template-columns: 1fr;
  }
}
</style>
