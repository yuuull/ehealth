import request from '@/utils/request'

// 查询四省海拔列表
export function listElevation(query) {
  return request({
    url: '/elevation/elevation/list',
    method: 'get',
    params: query
  })
}

// 查询四省海拔详细
export function getElevation(id) {
  return request({
    url: '/elevation/elevation/' + id,
    method: 'get'
  })
}

// 新增四省海拔
export function addElevation(data) {
  return request({
    url: '/elevation/elevation',
    method: 'post',
    data: data
  })
}

// 修改四省海拔
export function updateElevation(data) {
  return request({
    url: '/elevation/elevation',
    method: 'put',
    data: data
  })
}

// 删除四省海拔
export function delElevation(id) {
  return request({
    url: '/elevation/elevation/' + id,
    method: 'delete'
  })
}
