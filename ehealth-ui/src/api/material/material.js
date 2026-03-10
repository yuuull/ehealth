import request from '@/utils/request'

// 查询指导资料列表
export function listMaterial(query) {
  return request({
    url: '/material/material/list',
    method: 'get',
    params: query
  })
}

// 查询指导资料详细
export function getMaterial(id) {
  return request({
    url: '/material/material/' + id,
    method: 'get'
  })
}

// 新增指导资料
export function addMaterial(data) {
  return request({
    url: '/material/material',
    method: 'post',
    data: data
  })
}

// 修改指导资料
export function updateMaterial(data) {
  return request({
    url: '/material/material',
    method: 'put',
    data: data
  })
}

// 删除指导资料
export function delMaterial(id) {
  return request({
    url: '/material/material/' + id,
    method: 'delete'
  })
}
