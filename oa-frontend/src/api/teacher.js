import request from '../utils/request'

export const getTeacherList = (params) => {
  return request({
    url: '/api/teacher/list',
    method: 'get',
    params
  })
}

export const addTeacher = (data) => {
  return request({
    url: '/api/teacher/add',
    method: 'post',
    data
  })
}

export const updateTeacher = (data) => {
  return request({
    url: '/api/teacher/update',
    method: 'post',
    data
  })
}

export const deleteTeacher = (id) => {
  return request({
    url: `/api/teacher/delete/${id}`,
    method: 'get'
  })
}
