import request from '@/utils/request'

// 查询身体状态列表
export function listMeasurement(query) {
  return request({
    url: '/measurement/measurement/list',
    method: 'get',
    params: query
  })
}

// 查询身体状态详细
export function getMeasurement(id) {
  return request({
    url: '/measurement/measurement/' + id,
    method: 'get'
  })
}

// 新增身体状态
export function addMeasurement(data) {
  return request({
    url: '/measurement/measurement',
    method: 'post',
    data: data
  })
}

// 修改身体状态
export function updateMeasurement(data) {
  return request({
    url: '/measurement/measurement',
    method: 'put',
    data: data
  })
}

// 删除身体状态
export function delMeasurement(id) {
  return request({
    url: '/measurement/measurement/' + id,
    method: 'delete'
  })
}
