// 查询列表页接口
const getOrderDetailPage = (params) => {
  return $axios({
    url: '/order/page',
    method: 'get',
    params
  })
}

// 查看接口
const queryOrderDetailById = (id) => {
  return $axios({
    url: `/orderDetail/${id}`,
    method: 'get'
  })
}

// 取消，派送，完成接口
const editOrderDetail = (params) => {
  return $axios({
    url: '/order/changeStatus',
    method: 'post',
    data: { ...params }
  })
}
// [新功能] 查询订单评价
function getCommentByOrderId(orderId) {
  return $axios({
    url: `/comment/${orderId}`,
    method: 'get'
  })
}