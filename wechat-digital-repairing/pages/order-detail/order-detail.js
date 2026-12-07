// pages/order-detail/order-detail.js
Page({
  data: {
    orderId: '',
    orderInfo: {},
    step: 1
  },

  onLoad(options) {
    if (options.orderId) {
      this.setData({ orderId: options.orderId })
      this.loadOrderDetail(options.orderId)
    }
  },

  // 加载订单详情
  loadOrderDetail(orderId) {
    const orders = wx.getStorageSync('orders') || []
    const order = orders.find(o => o.orderId === orderId)

    if (order) {
      // 根据订单状态设置进度
      let step = 1
      if (order.status === '待支付') {
        step = 1
      } else if (order.status === '维修中') {
        step = 3
      } else if (order.status === '已完成') {
        step = 5
      } else if (order.status === '已取消') {
        step = 1
      }

      this.setData({
        orderInfo: order,
        step: step
      })
    } else {
      wx.showToast({
        title: '订单不存在',
        icon: 'none'
      })
      setTimeout(() => {
        wx.navigateBack()
      }, 1500)
    }
  },

  // 获取状态描述
  getStatusDesc(status) {
    const descMap = {
      '待支付': '请尽快完成支付，订单将进入维修流程',
      '维修中': '您的设备正在维修中，请耐心等待',
      '已完成': '维修已完成，快递已发出，请注意查收',
      '已取消': '订单已取消'
    }
    return descMap[status] || ''
  },

  // 联系客服
  contactService() {
    wx.showModal({
      title: '联系客服',
      content: '客服电话: 400-888-8888\n工作时间: 9:00-18:00',
      showCancel: false
    })
  },

  // 去支付
  goToPay() {
    wx.navigateTo({
      url: `/pages/payment/payment?orderId=${this.data.orderId}`
    })
  },

  // 确认收货
  confirmOrder() {
    wx.showModal({
      title: '确认收货',
      content: '确认已收到维修设备?',
      success: (res) => {
        if (res.confirm) {
          wx.showToast({
            title: '感谢您的使用',
            icon: 'success'
          })
          setTimeout(() => {
            wx.switchTab({
              url: '/pages/order/order'
            })
          }, 1500)
        }
      }
    })
  }
})