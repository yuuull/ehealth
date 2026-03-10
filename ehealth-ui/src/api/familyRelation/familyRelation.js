import request from '@/utils/request'

// 查询亲属关系列表
export function listFamilyRelation(query) {
  return request({
    url: '/familyRelation/familyRelation/list',
    method: 'get',
    params: query
  })
}

// 查询亲属关系详细
export function getFamilyRelation(id) {
  return request({
    url: '/familyRelation/familyRelation/' + id,
    method: 'get'
  })
}

// 新增亲属关系
export function addFamilyRelation(data) {
  return request({
    url: '/familyRelation/familyRelation',
    method: 'post',
    data: data
  })
}

// 修改亲属关系
export function updateFamilyRelation(data) {
  return request({
    url: '/familyRelation/familyRelation',
    method: 'put',
    data: data
  })
}

// 删除亲属关系
export function delFamilyRelation(id) {
  return request({
    url: '/familyRelation/familyRelation/' + id,
    method: 'delete'
  })
}
