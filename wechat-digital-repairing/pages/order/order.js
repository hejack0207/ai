// pages/order/order.js
Page({
  data: {
    currentTab: 0,
    orders: [],
    filteredOrders: []
  },

  onLoad() {
    this.loadOrders()
  },

  onShow() {
    this.loadOrders()
  },

  // 加载订单列表
  loadOrders() {
    const orders = wx.getStorageSync('orders') || []
    this.setData({ orders })
    this.filterOrders()
  },

  // 切换标签
  switchTab(e) {
    const index = parseInt(e.currentTarget.dataset.index)
    this.setData({ currentTab: index })
    this.filterOrders()
  },

  // 筛选订单
  filterOrders() {
    const { orders, currentTab } = this.data
    let filtered = orders

    if (currentTab === 1) {
      filtered = orders.filter(order => order.status === '待支付')
    } else if (currentTab === 2) {
      filtered = orders.filter(order => order.status === '维修中')
    } else if (currentTab === 3) {
      filtered = orders.filter(order => order.status === '已完成')
    }

    this.setData({ filteredOrders: filtered })
  },

  // 跳转到订单详情
  goToDetail(e) {
    const orderId = e.currentTarget.dataset.id
    wx.navigateTo({
      url: `/pages/order-detail/order-detail?orderId=${orderId}`
    })
  },

  // 跳转到支付页面
  goToPay(e) {
    const orderId = e.currentTarget.dataset.id
    wx.navigateTo({
      url: `/pages/payment/payment?orderId=${orderId}`
    })
  },

  // 取消订单
  cancelOrder(e) {
    const orderId = e.currentTarget.dataset.id

    wx.showModal({
      title: '确认取消',
      content: '确定要取消这个订单吗?',
      success: (res) => {
        if (res.confirm) {
          const orders = this.data.orders
          const index = orders.findIndex(order => order.orderId === orderId)
          if (index !== -1) {
            orders[index].status = '已取消'
            wx.setStorageSync('orders', orders)
            this.loadOrders()
            wx.showToast({
              title: '订单已取消',
              icon: 'success'
            })
          }
        }
      }
    })
  },

  // 跳转到创建订单页面
  goToCreateOrder() {
    wx.navigateTo({
      url: '/pages/create-order/create-order'
    })
  }
})