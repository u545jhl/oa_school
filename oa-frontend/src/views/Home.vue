<template>
  <div class="dashboard">
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon blue">👥</div>
        <div class="stat-value">{{ stats.totalUsers }}</div>
        <div class="stat-label">总用户数</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon green">📢</div>
        <div class="stat-value">{{ stats.totalNotices }}</div>
        <div class="stat-label">公告数量</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon orange">📝</div>
        <div class="stat-value">{{ stats.totalLeaves }}</div>
        <div class="stat-label">请假申请</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon red">⏳</div>
        <div class="stat-value">{{ stats.pendingLeaves }}</div>
        <div class="stat-label">待审批</div>
      </div>
    </div>
    
    <div class="recent-section">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">最新公告</h3>
        </div>
        <div class="card-body">
          <div v-if="recentNotices.length > 0" class="notice-list">
            <div 
              v-for="notice in recentNotices" 
              :key="notice.id"
              class="notice-item"
            >
              <h4 class="notice-title">{{ notice.title }}</h4>
              <p class="notice-content">{{ notice.content }}</p>
              <span class="notice-date">{{ formatDate(notice.createTime) }}</span>
            </div>
          </div>
          <div v-else class="empty-state">
            <div class="empty-icon">📭</div>
            <div class="empty-text">暂无公告</div>
          </div>
        </div>
      </div>
      
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">待审批请假</h3>
        </div>
        <div class="card-body">
          <div v-if="pendingLeaves.length > 0" class="leave-list">
            <div 
              v-for="leave in pendingLeaves" 
              :key="leave.id"
              class="leave-item"
            >
              <div class="leave-header">
                <span class="leave-name">{{ leave.userName }}</span>
                <span class="tag tag-warning">{{ leave.type === 1 ? '事假' : '病假' }}</span>
              </div>
              <div class="leave-info">
                {{ leave.startDate }} ~ {{ leave.endDate }} ({{ leave.days }}天)
              </div>
              <p class="leave-reason">{{ leave.reason }}</p>
            </div>
          </div>
          <div v-else class="empty-state">
            <div class="empty-icon">✅</div>
            <div class="empty-text">暂无待审批请假</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../utils/request'

const stats = ref({
  totalUsers: 0,
  totalNotices: 0,
  totalLeaves: 0,
  pendingLeaves: 0
})

const recentNotices = ref([])
const pendingLeaves = ref([])

const loadData = async () => {
  const [userRes, noticeRes, leaveRes] = await Promise.all([
    request.get('/user/list'),
    request.get('/notice/list'),
    request.get('/leave/list')
  ])
  
  stats.value.totalUsers = userRes.data?.length || 0
  stats.value.totalNotices = noticeRes.data?.length || 0
  stats.value.totalLeaves = leaveRes.data?.length || 0
  stats.value.pendingLeaves = leaveRes.data?.filter(l => l.status === 0).length || 0
  
  recentNotices.value = (noticeRes.data || []).slice(0, 3)
  pendingLeaves.value = (leaveRes.data || []).filter(l => l.status === 0).slice(0, 3)
}

const formatDate = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleDateString('zh-CN')
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}

@media (max-width: 1200px) {
  .stats-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .stats-grid {
    grid-template-columns: 1fr;
  }
}

.recent-section {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

@media (max-width: 992px) {
  .recent-section {
    grid-template-columns: 1fr;
  }
}

.notice-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.notice-item {
  padding: 16px;
  background: var(--bg-hover);
  border-radius: var(--radius-md);
}

.notice-title {
  font-size: 14px;
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 8px;
}

.notice-content {
  font-size: 13px;
  color: var(--text-secondary);
  line-height: 1.6;
  margin-bottom: 8px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.notice-date {
  font-size: 12px;
  color: var(--text-muted);
}

.leave-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.leave-item {
  padding: 16px;
  background: var(--bg-hover);
  border-radius: var(--radius-md);
}

.leave-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.leave-name {
  font-size: 14px;
  font-weight: 600;
  color: var(--text-primary);
}

.leave-info {
  font-size: 13px;
  color: var(--text-secondary);
  margin-bottom: 8px;
}

.leave-reason {
  font-size: 13px;
  color: var(--text-muted);
  line-height: 1.5;
}
</style>