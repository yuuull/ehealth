import request from '@/utils/request'

// 查询得分管理列表
export function listScore(query) {
  return request({
    url: '/score/score/list',
    method: 'get',
    params: query
  })
}

// 查询得分管理详细
export function getScore(id) {
  return request({
    url: '/score/score/' + id,
    method: 'get'
  })
}

// 新增得分管理
export function addScore(data) {
  return request({
    url: '/score/score',
    method: 'post',
    data: data
  })
}

// 修改得分管理
export function updateScore(data) {
  return request({
    url: '/score/score',
    method: 'put',
    data: data
  })
}

// 删除得分管理
export function delScore(id) {
  return request({
    url: '/score/score/' + id,
    method: 'delete'
  })
}
