import request from '@/utils/request'

// 查询板块管理列表
export function listSection(query) {
  return request({
    url: '/section/section/list',
    method: 'get',
    params: query
  })
}

// 查询板块管理详细
export function getSection(id) {
  return request({
    url: '/section/section/' + id,
    method: 'get'
  })
}

// 新增板块管理
export function addSection(data) {
  return request({
    url: '/section/section',
    method: 'post',
    data: data
  })
}

// 修改板块管理
export function updateSection(data) {
  return request({
    url: '/section/section',
    method: 'put',
    data: data
  })
}

// 删除板块管理
export function delSection(id) {
  return request({
    url: '/section/section/' + id,
    method: 'delete'
  })
}
