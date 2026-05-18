import request from '../utils/request'

export const getScoreList = (params) => {
  return request({
    url: '/api/score/list',
    method: 'get',
    params
  })
}

export const addScore = (data) => {
  return request({
    url: '/api/score/add',
    method: 'post',
    data
  })
}

export const updateScore = (data) => {
  return request({
    url: '/api/score/update',
    method: 'post',
    data
  })
}

export const deleteScore = (id) => {
  return request({
    url: `/api/score/delete/${id}`,
    method: 'get'
  })
}
