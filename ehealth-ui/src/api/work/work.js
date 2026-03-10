import request from '@/utils/request'

// 查询志愿工量列表
export function listWork(query) {
  return request({
    url: '/work/work/list',
    method: 'get',
    params: query
  })
}

// 查询志愿工量详细
export function getWork(id) {
  return request({
    url: '/work/work/' + id,
    method: 'get'
  })
}

// 新增志愿工量
export function addWork(data) {
  return request({
    url: '/work/work',
    method: 'post',
    data: data
  })
}

// 修改志愿工量
export function updateWork(data) {
  return request({
    url: '/work/work',
    method: 'put',
    data: data
  })
}

// 删除志愿工量
export function delWork(id) {
  return request({
    url: '/work/work/' + id,
    method: 'delete'
  })
}
