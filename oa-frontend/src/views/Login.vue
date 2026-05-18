<template>
  <div class="login-container">
    <div class="login-card">
      <h1 class="login-title">🏫 校园OA系统</h1>
      <p class="login-subtitle">智慧校园，便捷管理</p>
      <div class="login-form">
        <div class="form-item">
          <input 
            v-model="form.username" 
            type="text" 
            class="login-input" 
            placeholder="请输入用户名"
          />
        </div>
        <div class="form-item">
          <input 
            v-model="form.password" 
            type="password" 
            class="login-input" 
            placeholder="请输入密码"
          />
        </div>
        <button class="login-btn" @click="handleLogin">登录</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const router = useRouter()

const form = reactive({
  username: 'admin',
  password: '123456'
})

const handleLogin = async () => {
  if (!form.username || !form.password) {
    ElMessage.warning('请输入用户名和密码')
    return
  }
  
  try {
    const res = await request.post('/api/user/login', form)
    if (res.code === 200) {
      localStorage.setItem('user', JSON.stringify(res.data))
      ElMessage.success('登录成功')
      router.push('/')
    } else {
      ElMessage.error(res.message || '登录失败')
    }
  } catch (err) {
    ElMessage.error('登录失败，请检查网络')
    console.error(err)
  }
}
</script>

<style scoped>
.login-form {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.form-item {
  margin: 0;
}

.login-input {
  width: 100%;
  padding: 12px 16px;
  border: 1px solid #e5e7eb;
  border-radius: 8px;
  font-size: 14px;
  transition: all 0.25s ease;
}

.login-input:focus {
  outline: none;
  border-color: #5B7FFF;
  box-shadow: 0 0 0 3px rgba(91, 127, 255, 0.15);
}

.login-btn {
  width: 100%;
  height: 44px;
  font-size: 15px;
  font-weight: 500;
  border-radius: 8px;
  background: linear-gradient(135deg, #5B7FFF 0%, #3D5CFF 100%);
  border: none;
  color: #fff;
  cursor: pointer;
  transition: all 0.25s ease;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(91, 127, 255, 0.35);
}
</style>
