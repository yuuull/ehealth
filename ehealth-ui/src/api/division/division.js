import request from '@/utils/request'

// 查询行政区划列表
export function listDivision(query) {
  return request({
    url: '/division/division/list',
    method: 'get',
    params: query
  })
}

// 查询行政区划详细
export function getDivision(id) {
  return request({
    url: '/division/division/' + id,
    method: 'get'
  })
}

// 新增行政区划
export function addDivision(data) {
  return request({
    url: '/division/division',
    method: 'post',
    data: data
  })
}

// 修改行政区划
export function updateDivision(data) {
  return request({
    url: '/division/division',
    method: 'put',
    data: data
  })
}

// 删除行政区划
export function delDivision(id) {
  return request({
    url: '/division/division/' + id,
    method: 'delete'
  })
}
