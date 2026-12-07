// pages/profile/profile.js
const app = getApp()

Page({
  data: {
    userInfo: {},
    stats: {
      pendingPayment: 0,
      repairing: 0,
      completed: 0
    },
    couponCount: 0
  },

  onLoad() {
    this.loadUserInfo()
    this.loadOrderStats()
    this.loadCouponCount()
  },

  onShow() {
    this.loadOrderStats()
  },

  // 加载用户信息
  loadUserInfo() {
    const userInfo = wx.getStorageSync('userInfo') || {}
    this.setData({ userInfo })
  },

  // 加载订单统计
  loadOrderStats() {
    const orders = wx.getStorageSync('orders') || []
    const stats = {
      pendingPayment: orders.filter(o => o.status === '待支付').length,
      repairing: orders.filter(o => o.status === '维修中').length,
      completed: orders.filter(o => o.status === '已完成').length
    }
    this.setData({ stats })
  },

  // 加载优惠券数量
  loadCouponCount() {
    // 模拟优惠券数据
    const coupons = wx.getStorageSync('coupons') || []
    this.setData({ couponCount: coupons.length })
  },

  // 跳转到订单页面
  goToOrders(e) {
    const status = e.currentTarget.dataset.status
    wx.switchTab({
      url: '/pages/order/order'
    })
    // 可以通过全局变量或事件传递状态筛选
  },

  // 收货地址
  goToAddress() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 优惠券
  goToCoupons() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 我的收藏
  goToFavorites() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 维修记录
  goToHistory() {
    wx.switchTab({
      url: '/pages/order/order'
    })
  },

  // 帮助中心
  goToHelp() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 关于我们
  goToAbout() {
    wx.showModal({
      title: '关于我们',
      content: '数码维修小程序\n版本: 1.0.0\n专业数码产品维修服务',
      showCancel: false
    })
  },

  // 联系客服
  contactService() {
    wx.showModal({
      title: '联系客服',
      content: '客服电话: 400-888-8888\n工作时间: 9:00-18:00',
      showCancel: false
    })
  },

  // 设置
  goToSettings() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 退出登录
  handleLogout() {
    wx.showModal({
      title: '提示',
      content: '确定要退出登录吗?',
      success: (res) => {
        if (res.confirm) {
          wx.removeStorageSync('userInfo')
          this.setData({ userInfo: {} })
          wx.showToast({
            title: '已退出登录',
            icon: 'success'
          })
        }
      }
    })
  }
})