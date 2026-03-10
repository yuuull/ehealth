import request from '@/utils/request'

// 查询干预模式列表
export function listMode(query) {
  return request({
    url: '/mode/mode/list',
    method: 'get',
    params: query
  })
}

// 查询干预模式详细
export function getMode(id) {
  return request({
    url: '/mode/mode/' + id,
    method: 'get'
  })
}

// 新增干预模式
export function addMode(data) {
  return request({
    url: '/mode/mode',
    method: 'post',
    data: data
  })
}

// 修改干预模式
export function updateMode(data) {
  return request({
    url: '/mode/mode',
    method: 'put',
    data: data
  })
}

// 删除干预模式
export function delMode(id) {
  return request({
    url: '/mode/mode/' + id,
    method: 'delete'
  })
}
