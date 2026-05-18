<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">👨‍🏫 教师管理</h3>
      <button class="add-btn" @click="showAddModal = true">+ 添加教师</button>
    </div>
    
    <div class="search-bar">
      <el-input 
        v-model="searchKeyword" 
        placeholder="搜索工号或姓名" 
        class="search-input"
        @keyup.enter="handleSearch"
      />
      <el-select v-model="searchDepartment" placeholder="选择部门" class="search-select">
        <el-option label="全部" value="" />
        <el-option label="计算机学院" value="计算机学院" />
        <el-option label="数学学院" value="数学学院" />
        <el-option label="外语学院" value="外语学院" />
        <el-option label="管理学院" value="管理学院" />
      </el-select>
      <button class="search-btn" @click="handleSearch">搜索</button>
    </div>
    
    <el-table :data="teacherList" border class="data-table">
      <el-table-column prop="teacherId" label="工号" />
      <el-table-column prop="name" label="姓名" />
      <el-table-column prop="gender" label="性别">
        <template #default="scope">
          {{ scope.row.gender === 1 ? '男' : '女' }}
        </template>
      </el-table-column>
      <el-table-column prop="department" label="部门" />
      <el-table-column prop="title" label="职称" />
      <el-table-column prop="phone" label="手机号" />
      <el-table-column prop="email" label="邮箱" />
      <el-table-column prop="status" label="状态">
        <template #default="scope">
          <span :class="scope.row.status === 1 ? 'status-active' : 'status-inactive'">
            {{ scope.row.status === 1 ? '在职' : '离职' }}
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
    
    <el-dialog
      v-model="showAddModal"
      :title="form.id ? '编辑教师' : '添加教师'"
      width="500px"
      @closed="resetForm"
    >
      <el-form :model="form" label-width="100px">
        <el-form-item label="工号">
          <el-input v-model="form.teacherId" />
        </el-form-item>
        <el-form-item label="姓名">
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="性别">
          <el-select v-model="form.gender">
            <el-option :label="'男'" :value="1" />
            <el-option :label="'女'" :value="2" />
          </el-select>
        </el-form-item>
        <el-form-item label="部门">
          <el-input v-model="form.department" />
        </el-form-item>
        <el-form-item label="职称">
          <el-input v-model="form.title" />
        </el-form-item>
        <el-form-item label="手机号">
          <el-input v-model="form.phone" />
        </el-form-item>
        <el-form-item label="邮箱">
          <el-input v-model="form.email" />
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
import { getTeacherList, addTeacher, updateTeacher, deleteTeacher } from '../api/teacher'

const teacherList = ref([])
const searchKeyword = ref('')
const searchDepartment = ref('')
const showAddModal = ref(false)
const form = ref({
  id: null,
  teacherId: '',
  name: '',
  gender: 1,
  department: '',
  title: '',
  phone: '',
  email: ''
})

const handleSearch = () => {
  loadTeacherList()
}

const loadTeacherList = async () => {
  try {
    const res = await getTeacherList({ keyword: searchKeyword.value, department: searchDepartment.value })
    if (res.code === 200) {
      teacherList.value = res.data
    }
  } catch (err) {
    ElMessage.error('加载失败')
  }
}

const resetForm = () => {
  form.value = {
    id: null,
    teacherId: '',
    name: '',
    gender: 1,
    department: '',
    title: '',
    phone: '',
    email: ''
  }
}

const handleEdit = (row) => {
  form.value = { ...row }
  showAddModal.value = true
}

const handleSubmit = async () => {
  if (!form.value.teacherId || !form.value.name) {
    ElMessage.warning('请填写必填项')
    return
  }
  
  try {
    let res
    if (form.value.id) {
      res = await updateTeacher(form.value)
    } else {
      res = await addTeacher(form.value)
    }
    
    if (res.code === 200) {
      ElMessage.success(form.value.id ? '更新成功' : '添加成功')
      showAddModal.value = false
      resetForm()
      loadTeacherList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleDelete = async (id) => {
  if (!confirm('确定删除该教师吗？')) return
  
  try {
    const res = await deleteTeacher(id)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      loadTeacherList()
    } else {
      ElMessage.error(res.message || '删除失败')
    }
  } catch (err) {
    ElMessage.error('删除失败')
  }
}

onMounted(() => {
  loadTeacherList()
})
</script>
