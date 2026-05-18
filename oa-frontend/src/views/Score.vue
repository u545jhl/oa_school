<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">📊 成绩管理</h3>
      <button class="add-btn" @click="showAddModal = true">+ 录入成绩</button>
    </div>
    
    <div class="search-bar">
      <el-input 
        v-model="searchKeyword" 
        placeholder="搜索学生姓名" 
        class="search-input"
        @keyup.enter="handleSearch"
      />
      <button class="search-btn" @click="handleSearch">搜索</button>
    </div>
    
    <el-table :data="scoreList" border class="data-table">
      <el-table-column prop="studentName" label="学生姓名" />
      <el-table-column prop="courseName" label="课程名称" />
      <el-table-column prop="score" label="成绩">
        <template #default="scope">
          <span :class="getScoreClass(scope.row.score)">
            {{ scope.row.score }}
          </span>
        </template>
      </el-table-column>
      <el-table-column prop="remark" label="备注" />
      <el-table-column label="操作">
        <template #default="scope">
          <button class="edit-btn" @click="handleEdit(scope.row)">编辑</button>
          <button class="delete-btn" @click="handleDelete(scope.row.id)">删除</button>
        </template>
      </el-table-column>
    </el-table>
    
    <el-dialog
      v-model="showAddModal"
      :title="form.id ? '编辑成绩' : '录入成绩'"
      width="500px"
      @closed="resetForm"
    >
      <el-form :model="form" label-width="100px">
        <el-form-item label="学生姓名">
          <el-input v-model="form.studentName" />
        </el-form-item>
        <el-form-item label="课程名称">
          <el-input v-model="form.courseName" />
        </el-form-item>
        <el-form-item label="成绩">
          <el-input v-model="form.score" type="number" />
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="form.remark" type="textarea" />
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
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { getScoreList, addScore, updateScore, deleteScore } from '../api/score'

const scoreList = ref([])
const searchKeyword = ref('')
const showAddModal = ref(false)
const form = ref({
  id: null,
  studentName: '',
  courseName: '',
  score: 0,
  remark: ''
})

const getScoreClass = (score) => {
  if (score >= 90) return 'score-excellent'
  if (score >= 80) return 'score-good'
  if (score >= 60) return 'score-pass'
  return 'score-fail'
}

const handleSearch = () => {
  loadScoreList()
}

const loadScoreList = async () => {
  try {
    const res = await getScoreList({ keyword: searchKeyword.value })
    if (res.code === 200) {
      scoreList.value = res.data
    }
  } catch (err) {
    ElMessage.error('加载失败')
  }
}

const resetForm = () => {
  form.value = {
    id: null,
    studentName: '',
    courseName: '',
    score: 0,
    remark: ''
  }
}

const handleEdit = (row) => {
  form.value = { ...row }
  showAddModal.value = true
}

const handleSubmit = async () => {
  if (!form.value.studentName || !form.value.courseName) {
    ElMessage.warning('请填写必填项')
    return
  }
  
  try {
    let res
    if (form.value.id) {
      res = await updateScore(form.value)
    } else {
      res = await addScore(form.value)
    }
    
    if (res.code === 200) {
      ElMessage.success(form.value.id ? '更新成功' : '录入成功')
      showAddModal.value = false
      resetForm()
      loadScoreList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleDelete = async (id) => {
  if (!confirm('确定删除该成绩吗？')) return
  
  try {
    const res = await deleteScore(id)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      loadScoreList()
    } else {
      ElMessage.error(res.message || '删除失败')
    }
  } catch (err) {
    ElMessage.error('删除失败')
  }
}

onMounted(() => {
  loadScoreList()
})
</script>
