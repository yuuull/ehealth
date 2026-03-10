import request from '@/utils/request'

// 查询处方内容列表
export function listItem(query) {
  return request({
    url: '/item/item/list',
    method: 'get',
    params: query
  })
}

// 查询处方内容详细
export function getItem(id) {
  return request({
    url: '/item/item/' + id,
    method: 'get'
  })
}

// 新增处方内容
export function addItem(data) {
  return request({
    url: '/item/item',
    method: 'post',
    data: data
  })
}

// 修改处方内容
export function updateItem(data) {
  return request({
    url: '/item/item',
    method: 'put',
    data: data
  })
}

// 删除处方内容
export function delItem(id) {
  return request({
    url: '/item/item/' + id,
    method: 'delete'
  })
}
