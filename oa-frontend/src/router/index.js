import { createRouter, createWebHistory } from 'vue-router'
import Login from '../views/Login.vue'
import Layout from '../views/Layout.vue'
import Dashboard from '../views/Dashboard.vue'
import User from '../views/User.vue'
import Notice from '../views/Notice.vue'
import Leave from '../views/Leave.vue'
import Student from '../views/Student.vue'
import Teacher from '../views/Teacher.vue'
import Course from '../views/Course.vue'
import Score from '../views/Score.vue'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: Login
  },
  {
    path: '/',
    component: Layout,
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: Dashboard
      },
      {
        path: 'student',
        name: 'Student',
        component: Student
      },
      {
        path: 'teacher',
        name: 'Teacher',
        component: Teacher
      },
      {
        path: 'course',
        name: 'Course',
        component: Course
      },
      {
        path: 'score',
        name: 'Score',
        component: Score
      },
      {
        path: 'notice',
        name: 'Notice',
        component: Notice
      },
      {
        path: 'leave',
        name: 'Leave',
        component: Leave
      },
      {
        path: 'user',
        name: 'User',
        component: User
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const user = localStorage.getItem('user')
  if (to.path !== '/login' && !user) {
    next('/login')
  } else if (to.path === '/login' && user) {
    next('/')
  } else {
    next()
  }
})

export default router