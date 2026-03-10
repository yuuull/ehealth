import request from '@/utils/request'

// 查询量头管理列表
export function listScale(query) {
  return request({
    url: '/scale/scale/list',
    method: 'get',
    params: query
  })
}

// 查询量头管理详细
export function getScale(id) {
  return request({
    url: '/scale/scale/' + id,
    method: 'get'
  })
}

// 新增量头管理
export function addScale(data) {
  return request({
    url: '/scale/scale',
    method: 'post',
    data: data
  })
}

// 修改量头管理
export function updateScale(data) {
  return request({
    url: '/scale/scale',
    method: 'put',
    data: data
  })
}

// 删除量头管理
export function delScale(id) {
  return request({
    url: '/scale/scale/' + id,
    method: 'delete'
  })
}
