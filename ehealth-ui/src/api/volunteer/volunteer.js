import request from '@/utils/request'

// 查询志愿信息列表
export function listVolunteer(query) {
  return request({
    url: '/volunteer/volunteer/list',
    method: 'get',
    params: query
  })
}

// 查询志愿信息详细
export function getVolunteer(id) {
  return request({
    url: '/volunteer/volunteer/' + id,
    method: 'get'
  })
}

// 新增志愿信息
export function addVolunteer(data) {
  return request({
    url: '/volunteer/volunteer',
    method: 'post',
    data: data
  })
}

// 修改志愿信息
export function updateVolunteer(data) {
  return request({
    url: '/volunteer/volunteer',
    method: 'put',
    data: data
  })
}

// 删除志愿信息
export function delVolunteer(id) {
  return request({
    url: '/volunteer/volunteer/' + id,
    method: 'delete'
  })
}
