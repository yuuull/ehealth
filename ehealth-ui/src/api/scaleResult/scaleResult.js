import request from '@/utils/request'

// 查询加权得分列表
export function listScaleResult(query) {
  return request({
    url: '/scaleResult/scaleResult/list',
    method: 'get',
    params: query
  })
}

// 查询加权得分详细
export function getScaleResult(id) {
  return request({
    url: '/scaleResult/scaleResult/' + id,
    method: 'get'
  })
}

// 新增加权得分
export function addScaleResult(data) {
  return request({
    url: '/scaleResult/scaleResult',
    method: 'post',
    data: data
  })
}

// 修改加权得分
export function updateScaleResult(data) {
  return request({
    url: '/scaleResult/scaleResult',
    method: 'put',
    data: data
  })
}

// 删除加权得分
export function delScaleResult(id) {
  return request({
    url: '/scaleResult/scaleResult/' + id,
    method: 'delete'
  })
}
