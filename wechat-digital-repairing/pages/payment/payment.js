// pages/payment/payment.js
Page({
  data: {
    orderId: '',
    orderInfo: {},
    paymentAmount: '100.00',
    paymentMethod: 'wechat',
    paying: false
  },

  onLoad(options) {
    if (options.orderId) {
      this.setData({ orderId: options.orderId })
      this.loadOrderInfo(options.orderId)
    }
  },

  // 加载订单信息
  loadOrderInfo(orderId) {
    const orders = wx.getStorageSync('orders') || []
    const order = orders.find(o => o.orderId === orderId)

    if (order) {
      // 计算预付款（预估费用的30%）
      const estimatedPrice = this.parsePrice(order.estimatedPrice)
      const prePayment = Math.ceil(estimatedPrice * 0.3)

      this.setData({
        orderInfo: order,
        paymentAmount: prePayment.toFixed(2)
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

  // 解析价格字符串
  parsePrice(priceStr) {
    if (!priceStr || priceStr === '待确认') {
      return 100 // 默认100元
    }
    // 处理价格范围，如 "200-800"
    if (priceStr.includes('-')) {
      const prices = priceStr.split('-').map(p => parseFloat(p.trim()))
      return (prices[0] + prices[1]) / 2 // 取中间值
    }
    return parseFloat(priceStr.replace(/[^0-9.]/g, ''))
  },

  // 选择支付方式
  selectPaymentMethod(e) {
    const method = e.currentTarget.dataset.method
    this.setData({ paymentMethod: method })
  },

  // 处理支付
  handlePayment() {
    if (this.data.paying) return

    this.setData({ paying: true })

    // 模拟微信支付
    wx.showLoading({
      title: '支付中...'
    })

    setTimeout(() => {
      wx.hideLoading()
      this.setData({ paying: false })

      // 更新订单状态
      const orders = wx.getStorageSync('orders') || []
      const index = orders.findIndex(o => o.orderId === this.data.orderId)

      if (index !== -1) {
        orders[index].status = '维修中'
        orders[index].paymentTime = new Date().toISOString()
        orders[index].prePayment = this.data.paymentAmount
        wx.setStorageSync('orders', orders)

        // 显示支付成功
        wx.showToast({
          title: '支付成功',
          icon: 'success',
          duration: 2000
        })

        // 跳转到订单详情
        setTimeout(() => {
          wx.redirectTo({
            url: `/pages/order-detail/order-detail?orderId=${this.data.orderId}`
          })
        }, 2000)
      }
    }, 2000)
  }
})