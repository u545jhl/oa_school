import request from '../utils/request'

export const getCourseList = (params) => {
  return request({
    url: '/api/course/list',
    method: 'get',
    params
  })
}

export const addCourse = (data) => {
  return request({
    url: '/api/course/add',
    method: 'post',
    data
  })
}

export const updateCourse = (data) => {
  return request({
    url: '/api/course/update',
    method: 'post',
    data
  })
}

export const deleteCourse = (id) => {
  return request({
    url: `/api/course/delete/${id}`,
    method: 'get'
  })
}
