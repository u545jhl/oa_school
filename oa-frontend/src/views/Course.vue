<template>
  <div class="page-container">
    <div class="page-header">
      <h3 class="page-title">📚 课程管理</h3>
      <button class="add-btn" @click="showAddModal = true">+ 添加课程</button>
    </div>
    
    <div class="search-bar">
      <el-input 
        v-model="searchKeyword" 
        placeholder="搜索课程名称" 
        class="search-input"
        @keyup.enter="handleSearch"
      />
      <button class="search-btn" @click="handleSearch">搜索</button>
    </div>
    
    <el-table :data="courseList" border class="data-table">
      <el-table-column prop="courseName" label="课程名称" />
      <el-table-column prop="teacherName" label="授课教师" />
      <el-table-column prop="grade" label="适用年级" />
      <el-table-column prop="className" label="授课班级" />
      <el-table-column prop="credit" label="学分" />
      <el-table-column prop="schedule" label="上课时间" />
      <el-table-column prop="classroom" label="上课地点" />
      <el-table-column prop="status" label="状态">
        <template #default="scope">
          <span :class="scope.row.status === 1 ? 'status-active' : 'status-inactive'">
            {{ scope.row.status === 1 ? '正常' : '停课' }}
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
      :title="form.id ? '编辑课程' : '添加课程'"
      width="500px"
      @closed="resetForm"
    >
      <el-form :model="form" label-width="100px">
        <el-form-item label="课程名称">
          <el-input v-model="form.courseName" />
        </el-form-item>
        <el-form-item label="授课教师">
          <el-input v-model="form.teacherName" />
        </el-form-item>
        <el-form-item label="适用年级">
          <el-input v-model="form.grade" />
        </el-form-item>
        <el-form-item label="授课班级">
          <el-input v-model="form.className" />
        </el-form-item>
        <el-form-item label="学分">
          <el-input v-model="form.credit" type="number" />
        </el-form-item>
        <el-form-item label="上课时间">
          <el-input v-model="form.schedule" />
        </el-form-item>
        <el-form-item label="上课地点">
          <el-input v-model="form.classroom" />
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
import { getCourseList, addCourse, updateCourse, deleteCourse } from '../api/course'

const courseList = ref([])
const searchKeyword = ref('')
const showAddModal = ref(false)
const form = ref({
  id: null,
  courseName: '',
  teacherName: '',
  grade: '',
  className: '',
  credit: 3,
  schedule: '',
  classroom: ''
})

const handleSearch = () => {
  loadCourseList()
}

const loadCourseList = async () => {
  try {
    const res = await getCourseList({ keyword: searchKeyword.value })
    if (res.code === 200) {
      courseList.value = res.data
    }
  } catch (err) {
    ElMessage.error('加载失败')
  }
}

const resetForm = () => {
  form.value = {
    id: null,
    courseName: '',
    teacherName: '',
    grade: '',
    className: '',
    credit: 3,
    schedule: '',
    classroom: ''
  }
}

const handleEdit = (row) => {
  form.value = { ...row }
  showAddModal.value = true
}

const handleSubmit = async () => {
  if (!form.value.courseName) {
    ElMessage.warning('请填写课程名称')
    return
  }
  
  try {
    let res
    if (form.value.id) {
      res = await updateCourse(form.value)
    } else {
      res = await addCourse(form.value)
    }
    
    if (res.code === 200) {
      ElMessage.success(form.value.id ? '更新成功' : '添加成功')
      showAddModal.value = false
      resetForm()
      loadCourseList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (err) {
    ElMessage.error('操作失败')
  }
}

const handleDelete = async (id) => {
  if (!confirm('确定删除该课程吗？')) return
  
  try {
    const res = await deleteCourse(id)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      loadCourseList()
    } else {
      ElMessage.error(res.message || '删除失败')
    }
  } catch (err) {
    ElMessage.error('删除失败')
  }
}

onMounted(() => {
  loadCourseList()
})
</script>
