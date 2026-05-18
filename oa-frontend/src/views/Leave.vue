<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">📝 请假审批</h3>
      <button class="add-btn" @click="handleAdd">+ 新增申请</button>
    </div>
    
    <el-table :data="tableData" border class="data-table">
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="userName" label="申请人" width="100" />
      <el-table-column prop="type" label="类型" width="100">
        <template #default="{ row }">
          <span :class="['tag', row.type === 1 ? 'tag-info' : 'tag-warning']">
            {{ row.type === 1 ? '事假' : '病假' }}
          </span>
        </template>
      </el-table-column>
      <el-table-column prop="startDate" label="开始日期" width="120" />
      <el-table-column prop="endDate" label="结束日期" width="120" />
      <el-table-column prop="days" label="天数" width="80" />
      <el-table-column prop="reason" label="原因" width="200">
        <template #default="{ row }">
          <span class="text-ellipsis">{{ row.reason }}</span>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="100">
        <template #default="{ row }">
          <span :class="['tag', getStatusClass(row.status)]">
            {{ getStatusText(row.status) }}
          </span>
        </template>
      </el-table-column>
      <el-table-column prop="createTime" label="申请时间" width="160" />
      <el-table-column label="操作" width="200">
        <template #default="{ row }">
          <button v-if="row.status === 0" class="approve-btn" @click="handleApprove(row)">通过</button>
          <button v-if="row.status === 0" class="reject-btn" @click="handleReject(row)">拒绝</button>
          <button v-if="row.status !== 0" class="edit-btn" @click="handleEdit(row)">编辑</button>
          <button class="delete-btn" @click="handleDelete(row)">删除</button>
        </template>
      </el-table-column>
    </el-table>
    
    <el-dialog
      v-model="showAddModal"
      :title="form.id ? '编辑请假申请' : '新增请假申请'"
      width="520px"
      @closed="resetForm"
    >
      <el-form :model="form" label-width="100px">
        <el-form-item label="申请人">
          <el-input v-model="form.userName" placeholder="请输入申请人" />
        </el-form-item>
        <el-form-item label="类型">
          <el-select v-model="form.type">
            <el-option :value="1" label="事假" />
            <el-option :value="2" label="病假" />
          </el-select>
        </el-form-item>
        <el-form-item label="开始日期">
          <el-date-picker v-model="form.startDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="结束日期">
          <el-date-picker v-model="form.endDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="天数">
          <el-input v-model.number="form.days" type="number" min="1" />
        </el-form-item>
        <el-form-item label="原因">
          <el-input v-model="form.reason" type="textarea" rows="3" placeholder="请输入原因" />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="form.status">
            <el-option :value="0" label="待审批" />
            <el-option :value="1" label="已通过" />
            <el-option :value="2" label="已拒绝" />
          </el-select>
        </el-form-item>
      </el-form>
      <template #footer>
        <button class="cancel-btn" @click="showAddModal = false">取消</button>
        <button class="confirm-btn" @click="handleSubmit">确定</button>
      </template>
    </el-dialog>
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
  userId: 0,
  userName: '',
  type: 1,
  startDate: '',
  endDate: '',
  days: 1,
  reason: '',
  status: 0
})

const getStatusText = (status) => {
  const map = { 0: '待审批', 1: '已通过', 2: '已拒绝' }
  return map[status] || '未知'
}

const getStatusClass = (status) => {
  const map = { 0: 'tag-warning', 1: 'tag-success', 2: 'tag-danger' }
  return map[status] || 'tag-info'
}

const resetForm = () => {
  Object.assign(form, {
    id: null,
    userId: 0,
    userName: '',
    type: 1,
    startDate: '',
    endDate: '',
    days: 1,
    reason: '',
    status: 0
  })
}

const loadData = async () => {
  try {
    const res = await request.get('/api/leave/list')
    if (res.code === 200) {
      tableData.value = res.data || []
    }
  } catch (err) {
    ElMessage.error('加载失败')
  }
}

const handleAdd = () => {
  resetForm()
  showAddModal.value = true
}

const handleEdit = (row) => {
  Object.assign(form, row)
  showAddModal.value = true
}

const handleDelete = async (row) => {
  if (!confirm('确定删除该申请？')) return
  try {
    const res = await request.delete(`/api/leave/${row.id}`)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      loadData()
    } else {
      ElMessage.error(res.message || '删除失败')
    }
  } catch (err) {
    ElMessage.error('删除失败')
  }
}

const handleApprove = async (row) => {
  if (!confirm('确定通过该申请？')) return
  try {
    const res = await request.put(`/api/leave/${row.id}/approve?status=1`)
    if (res.code === 200) {
      ElMessage.success('审批通过')
      loadData()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleReject = async (row) => {
  if (!confirm('确定拒绝该申请？')) return
  try {
    const res = await request.put(`/api/leave/${row.id}/approve?status=2`)
    if (res.code === 200) {
      ElMessage.success('已拒绝')
      loadData()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleSubmit = async () => {
  if (!form.userName || !form.startDate || !form.endDate || !form.reason) {
    ElMessage.warning('请填写必填项')
    return
  }
  try {
    const res = form.id
      ? await request.put('/api/leave', form)
      : await request.post('/api/leave', form)
    if (res.code === 200) {
      ElMessage.success('操作成功')
      showAddModal.value = false
      resetForm()
      loadData()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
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

.approve-btn {
  padding: 4px 10px;
  font-size: 12px;
  border: none;
  border-radius: 4px;
  background: #52c41a;
  color: #fff;
  cursor: pointer;
  margin-right: 5px;
}

.reject-btn {
  padding: 4px 10px;
  font-size: 12px;
  border: none;
  border-radius: 4px;
  background: #ff4d4f;
  color: #fff;
  cursor: pointer;
  margin-right: 5px;
}
</style>
