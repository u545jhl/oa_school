import request from '../utils/request'

export const getStudentList = (params) => {
  return request({
    url: '/api/student/list',
    method: 'get',
    params
  })
}

export const addStudent = (data) => {
  return request({
    url: '/api/student/add',
    method: 'post',
    data
  })
}

export const updateStudent = (data) => {
  return request({
    url: '/api/student/update',
    method: 'post',
    data
  })
}

export const deleteStudent = (id) => {
  return request({
    url: `/api/student/delete/${id}`,
    method: 'get'
  })
}
