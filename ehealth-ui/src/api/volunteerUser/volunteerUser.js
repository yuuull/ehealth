import request from '@/utils/request'

// 查询志愿关联列表
export function listVolunteerUser(query) {
  return request({
    url: '/volunteerUser/volunteerUser/list',
    method: 'get',
    params: query
  })
}

// 查询志愿关联详细
export function getVolunteerUser(id) {
  return request({
    url: '/volunteerUser/volunteerUser/' + id,
    method: 'get'
  })
}

// 新增志愿关联
export function addVolunteerUser(data) {
  return request({
    url: '/volunteerUser/volunteerUser',
    method: 'post',
    data: data
  })
}

// 修改志愿关联
export function updateVolunteerUser(data) {
  return request({
    url: '/volunteerUser/volunteerUser',
    method: 'put',
    data: data
  })
}

// 删除志愿关联
export function delVolunteerUser(id) {
  return request({
    url: '/volunteerUser/volunteerUser/' + id,
    method: 'delete'
  })
}
