import request from '@/utils/request'

// 查询基本信息列表
export function listSurveyUser(query) {
  return request({
    url: '/surveyUser/surveyUser/list',
    method: 'get',
    params: query
  })
}

// 查询基本信息详细
export function getSurveyUser(id) {
  return request({
    url: '/surveyUser/surveyUser/' + id,
    method: 'get'
  })
}

// 新增基本信息
export function addSurveyUser(data) {
  return request({
    url: '/surveyUser/surveyUser',
    method: 'post',
    data: data
  })
}

// 修改基本信息
export function updateSurveyUser(data) {
  return request({
    url: '/surveyUser/surveyUser',
    method: 'put',
    data: data
  })
}

// 删除基本信息
export function delSurveyUser(id) {
  return request({
    url: '/surveyUser/surveyUser/' + id,
    method: 'delete'
  })
}
