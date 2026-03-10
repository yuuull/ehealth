import request from '@/utils/request'

// 查询社会信息列表
export function listSocialRelationship(query) {
  return request({
    url: '/socialRelationship/socialRelationship/list',
    method: 'get',
    params: query
  })
}

// 查询社会信息详细
export function getSocialRelationship(id) {
  return request({
    url: '/socialRelationship/socialRelationship/' + id,
    method: 'get'
  })
}

// 新增社会信息
export function addSocialRelationship(data) {
  return request({
    url: '/socialRelationship/socialRelationship',
    method: 'post',
    data: data
  })
}

// 修改社会信息
export function updateSocialRelationship(data) {
  return request({
    url: '/socialRelationship/socialRelationship',
    method: 'put',
    data: data
  })
}

// 删除社会信息
export function delSocialRelationship(id) {
  return request({
    url: '/socialRelationship/socialRelationship/' + id,
    method: 'delete'
  })
}
