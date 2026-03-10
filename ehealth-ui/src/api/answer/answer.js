import request from '@/utils/request'

// 查询答题记录列表
export function listAnswer(query) {
  return request({
    url: '/answer/answer/list',
    method: 'get',
    params: query
  })
}

// 查询答题记录详细
export function getAnswer(id) {
  return request({
    url: '/answer/answer/' + id,
    method: 'get'
  })
}

// 新增答题记录
export function addAnswer(data) {
  return request({
    url: '/answer/answer',
    method: 'post',
    data: data
  })
}

// 修改答题记录
export function updateAnswer(data) {
  return request({
    url: '/answer/answer',
    method: 'put',
    data: data
  })
}

// 删除答题记录
export function delAnswer(id) {
  return request({
    url: '/answer/answer/' + id,
    method: 'delete'
  })
}
