import request from '@/utils/request'

// 查询病史信息列表
export function listMedicalHistory(query) {
  return request({
    url: '/medicalHistory/medicalHistory/list',
    method: 'get',
    params: query
  })
}

// 查询病史信息详细
export function getMedicalHistory(id) {
  return request({
    url: '/medicalHistory/medicalHistory/' + id,
    method: 'get'
  })
}

// 新增病史信息
export function addMedicalHistory(data) {
  return request({
    url: '/medicalHistory/medicalHistory',
    method: 'post',
    data: data
  })
}

// 修改病史信息
export function updateMedicalHistory(data) {
  return request({
    url: '/medicalHistory/medicalHistory',
    method: 'put',
    data: data
  })
}

// 删除病史信息
export function delMedicalHistory(id) {
  return request({
    url: '/medicalHistory/medicalHistory/' + id,
    method: 'delete'
  })
}
