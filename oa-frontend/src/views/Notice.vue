<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">📢 公告管理</h3>
      <button class="add-btn" @click="showAddModal = true">+ 新增公告</button>
    </div>
    
    <el-table :data="tableData" border class="data-table">
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="title" label="标题" />
      <el-table-column prop="content" label="内容" width="300">
        <template #default="{ row }">
          <span class="text-ellipsis">{{ row.content }}</span>
        </template>
      </el-table-column>
      <el-table-column prop="type" label="类型" width="100">
        <template #default="{ row }">
          <span :class="['tag', row.type === 1 ? 'tag-info' : 'tag-warning']">
            {{ row.type === 1 ? '系统公告' : '普通通知' }}
          </span>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="100">
        <template #default="{ row }">
          <span :class="['tag', row.status === 1 ? 'tag-success' : 'tag-danger']">
            {{ row.status === 1 ? '发布' : '草稿' }}
          </span>
        </template>
      </el-table-column>
      <el-table-column prop="createTime" label="创建时间" width="160" />
      <el-table-column label="操作" width="180">
        <template #default="{ row }">
          <button class="edit-btn" @click="handleEdit(row)">编辑</button>
          <button class="delete-btn" @click="handleDelete(row.id)">删除</button>
        </template>
      </el-table-column>
    </el-table>
    
    <div v-if="showAddModal" class="modal-overlay">
      <div class="modal-content">
        <div class="modal-header">
          <h3>{{ form.id ? '编辑公告' : '新增公告' }}</h3>
          <span class="modal-close" @click="showAddModal = false">×</span>
        </div>
        <div class="modal-body">
          <div class="form-item">
            <label>标题 *</label>
            <input v-model="form.title" class="form-input" placeholder="请输入标题" />
          </div>
          <div class="form-item">
            <label>内容 *</label>
            <textarea v-model="form.content" class="form-textarea" rows="4" placeholder="请输入内容"></textarea>
          </div>
          <div class="form-item">
            <label>类型</label>
            <select v-model="form.type" class="form-select">
              <option :value="1">系统公告</option>
              <option :value="2">普通通知</option>
            </select>
          </div>
          <div class="form-item">
            <label>状态</label>
            <select v-model="form.status" class="form-select">
              <option :value="1">发布</option>
              <option :value="0">草稿</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button class="modal-btn modal-btn-cancel" @click="showAddModal = false">取消</button>
          <button class="modal-btn modal-btn-confirm" @click="handleSubmit">确定</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const tableData = ref([])
const showAddModal = ref(false)

const form = reactive({
  id: null,
  title: '',
  content: '',
  type: 1,
  status: 1
})

const loadData = async () => {
  const res = await request.get('/api/notice/list')
  tableData.value = res.data
}

const handleEdit = (row) => {
  Object.assign(form, row)
  showAddModal.value = true
}

const handleDelete = async (id) => {
  if (!confirm('确定删除该公告？')) return
  await request.get(`/api/notice/delete/${id}`)
  ElMessage.success('删除成功')
  loadData()
}

const handleSubmit = async () => {
  if (!form.title || !form.content) {
    ElMessage.warning('请填写标题和内容')
    return
  }
  if (form.id) {
    await request.post('/api/notice/update', form)
  } else {
    await request.post('/api/notice/add', form)
  }
  ElMessage.success('操作成功')
  showAddModal.value = false
  form.id = null
  form.title = ''
  form.content = ''
  form.type = 1
  form.status = 1
  loadData()
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.text-ellipsis {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}
</style>
