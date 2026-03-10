import request from '@/utils/request'

// 查询健康相关列表
export function listHealthRelated(query) {
  return request({
    url: '/healthRelated/healthRelated/list',
    method: 'get',
    params: query
  })
}

// 查询健康相关详细
export function getHealthRelated(id) {
  return request({
    url: '/healthRelated/healthRelated/' + id,
    method: 'get'
  })
}

// 新增健康相关
export function addHealthRelated(data) {
  return request({
    url: '/healthRelated/healthRelated',
    method: 'post',
    data: data
  })
}

// 修改健康相关
export function updateHealthRelated(data) {
  return request({
    url: '/healthRelated/healthRelated',
    method: 'put',
    data: data
  })
}

// 删除健康相关
export function delHealthRelated(id) {
  return request({
    url: '/healthRelated/healthRelated/' + id,
    method: 'delete'
  })
}
