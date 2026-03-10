import request from '@/utils/request'

// 查询问头管理列表
export function listQuestionnaire(query) {
  return request({
    url: '/questionnaire/questionnaire/list',
    method: 'get',
    params: query
  })
}

// 查询问头管理详细
export function getQuestionnaire(id) {
  return request({
    url: '/questionnaire/questionnaire/' + id,
    method: 'get'
  })
}

// 新增问头管理
export function addQuestionnaire(data) {
  return request({
    url: '/questionnaire/questionnaire',
    method: 'post',
    data: data
  })
}

// 修改问头管理
export function updateQuestionnaire(data) {
  return request({
    url: '/questionnaire/questionnaire',
    method: 'put',
    data: data
  })
}

// 删除问头管理
export function delQuestionnaire(id) {
  return request({
    url: '/questionnaire/questionnaire/' + id,
    method: 'delete'
  })
}
