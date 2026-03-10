import request from '@/utils/request'

// 查询指导记录列表
export function listGuidance(query) {
  return request({
    url: '/guidance/guidance/list',
    method: 'get',
    params: query
  })
}

// 查询指导记录详细
export function getGuidance(id) {
  return request({
    url: '/guidance/guidance/' + id,
    method: 'get'
  })
}

// 新增指导记录
export function addGuidance(data) {
  return request({
    url: '/guidance/guidance',
    method: 'post',
    data: data
  })
}

// 修改指导记录
export function updateGuidance(data) {
  return request({
    url: '/guidance/guidance',
    method: 'put',
    data: data
  })
}

// 删除指导记录
export function delGuidance(id) {
  return request({
    url: '/guidance/guidance/' + id,
    method: 'delete'
  })
}
