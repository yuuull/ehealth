import request from '@/utils/request'

// 查询专家信息列表
export function listExpert(query) {
  return request({
    url: '/expert/expert/list',
    method: 'get',
    params: query
  })
}

// 查询专家信息详细
export function getExpert(id) {
  return request({
    url: '/expert/expert/' + id,
    method: 'get'
  })
}

// 新增专家信息
export function addExpert(data) {
  return request({
    url: '/expert/expert',
    method: 'post',
    data: data
  })
}

// 修改专家信息
export function updateExpert(data) {
  return request({
    url: '/expert/expert',
    method: 'put',
    data: data
  })
}

// 删除专家信息
export function delExpert(id) {
  return request({
    url: '/expert/expert/' + id,
    method: 'delete'
  })
}
