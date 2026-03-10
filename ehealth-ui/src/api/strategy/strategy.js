import request from '@/utils/request'

// 查询干预策略列表
export function listStrategy(query) {
  return request({
    url: '/strategy/strategy/list',
    method: 'get',
    params: query
  })
}

// 查询干预策略详细
export function getStrategy(id) {
  return request({
    url: '/strategy/strategy/' + id,
    method: 'get'
  })
}

// 新增干预策略
export function addStrategy(data) {
  return request({
    url: '/strategy/strategy',
    method: 'post',
    data: data
  })
}

// 修改干预策略
export function updateStrategy(data) {
  return request({
    url: '/strategy/strategy',
    method: 'put',
    data: data
  })
}

// 删除干预策略
export function delStrategy(id) {
  return request({
    url: '/strategy/strategy/' + id,
    method: 'delete'
  })
}
