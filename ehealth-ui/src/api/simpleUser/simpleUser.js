import request from '@/utils/request'

// 查询极简用户列表
export function listSimpleUser(query) {
  return request({
    url: '/simpleUser/simpleUser/list',
    method: 'get',
    params: query
  })
}

// 查询极简用户详细
export function getSimpleUser(id) {
  return request({
    url: '/simpleUser/simpleUser/' + id,
    method: 'get'
  })
}

// 新增极简用户
export function addSimpleUser(data) {
  return request({
    url: '/simpleUser/simpleUser',
    method: 'post',
    data: data
  })
}

// 修改极简用户
export function updateSimpleUser(data) {
  return request({
    url: '/simpleUser/simpleUser',
    method: 'put',
    data: data
  })
}

// 删除极简用户
export function delSimpleUser(id) {
  return request({
    url: '/simpleUser/simpleUser/' + id,
    method: 'delete'
  })
}
