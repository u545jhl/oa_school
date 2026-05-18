<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">👨‍🎓 学生管理</h3>
      <button class="add-btn" @click="showAddModal = true">+ 添加学生</button>
    </div>
    
    <div class="search-bar">
      <el-input 
        v-model="searchKeyword" 
        placeholder="搜索学号或姓名" 
        class="search-input"
        @keyup.enter="handleSearch"
      />
      <el-select v-model="searchGrade" placeholder="选择年级" class="search-select">
        <el-option label="全部" value="" />
        <el-option label="大一" value="大一" />
        <el-option label="大二" value="大二" />
        <el-option label="大三" value="大三" />
        <el-option label="大四" value="大四" />
      </el-select>
      <button class="search-btn" @click="handleSearch">搜索</button>
    </div>
    
    <el-table :data="studentList" border class="data-table">
      <el-table-column prop="studentId" label="学号" />
      <el-table-column prop="name" label="姓名" />
      <el-table-column prop="gender" label="性别">
        <template #default="scope">
          {{ scope.row.gender === 1 ? '男' : '女' }}
        </template>
      </el-table-column>
      <el-table-column prop="grade" label="年级" />
      <el-table-column prop="className" label="班级" />
      <el-table-column prop="major" label="专业" />
      <el-table-column prop="phone" label="手机号" />
      <el-table-column prop="status" label="状态">
        <template #default="scope">
          <span :class="scope.row.status === 1 ? 'status-active' : 'status-inactive'">
            {{ scope.row.status === 1 ? '正常' : '休学' }}
          </span>
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <button class="edit-btn" @click="handleEdit(scope.row)">编辑</button>
          <button class="delete-btn" @click="handleDelete(scope.row.id)">删除</button>
        </template>
      </el-table-column>
    </el-table>
    
    <div v-if="showAddModal" class="modal-overlay">
      <div class="modal-content">
        <div class="modal-header">
          <h3>{{ form.id ? '编辑学生' : '添加学生' }}</h3>
          <span class="modal-close" @click="showAddModal = false">×</span>
        </div>
        <div class="modal-body">
          <div class="form-item">
            <label>学号 *</label>
            <input v-model="form.studentId" class="form-input" placeholder="请输入学号" />
          </div>
          <div class="form-item">
            <label>姓名 *</label>
            <input v-model="form.name" class="form-input" placeholder="请输入姓名" />
          </div>
          <div class="form-item">
            <label>性别</label>
            <select v-model="form.gender" class="form-select">
              <option :value="1">男</option>
              <option :value="2">女</option>
            </select>
          </div>
          <div class="form-item">
            <label>年级</label>
            <input v-model="form.grade" class="form-input" placeholder="请输入年级" />
          </div>
          <div class="form-item">
            <label>班级</label>
            <input v-model="form.className" class="form-input" placeholder="请输入班级" />
          </div>
          <div class="form-item">
            <label>专业</label>
            <input v-model="form.major" class="form-input" placeholder="请输入专业" />
          </div>
          <div class="form-item">
            <label>手机号</label>
            <input v-model="form.phone" class="form-input" placeholder="请输入手机号" />
          </div>
          <div class="form-item">
            <label>邮箱</label>
            <input v-model="form.email" class="form-input" placeholder="请输入邮箱" />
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
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { getStudentList, addStudent, updateStudent, deleteStudent } from '../api/student'

const studentList = ref([])
const searchKeyword = ref('')
const searchGrade = ref('')
const showAddModal = ref(false)
const form = ref({
  id: null,
  studentId: '',
  name: '',
  gender: 1,
  grade: '',
  className: '',
  major: '',
  phone: '',
  email: ''
})

const handleSearch = () => {
  loadStudentList()
}

const loadStudentList = async () => {
  try {
    const res = await getStudentList({ keyword: searchKeyword.value, grade: searchGrade.value })
    if (res.code === 200) {
      studentList.value = res.data
    }
  } catch (err) {
    ElMessage.error('加载失败')
  }
}

const resetForm = () => {
  form.value = {
    id: null,
    studentId: '',
    name: '',
    gender: 1,
    grade: '',
    className: '',
    major: '',
    phone: '',
    email: ''
  }
}

const handleEdit = (row) => {
  form.value = { ...row }
  showAddModal.value = true
}

const handleSubmit = async () => {
  if (!form.value.studentId || !form.value.name) {
    ElMessage.warning('请填写必填项')
    return
  }
  
  try {
    let res
    if (form.value.id) {
      res = await updateStudent(form.value)
    } else {
      res = await addStudent(form.value)
    }
    
    if (res.code === 200) {
      ElMessage.success(form.value.id ? '更新成功' : '添加成功')
      showAddModal.value = false
      resetForm()
      loadStudentList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleDelete = async (id) => {
  if (!confirm('确定删除该学生吗？')) return
  
  try {
    const res = await deleteStudent(id)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      loadStudentList()
    } else {
      ElMessage.error(res.message || '删除失败')
    }
  } catch (err) {
    ElMessage.error('删除失败')
  }
}

onMounted(() => {
  loadStudentList()
})
</script>
