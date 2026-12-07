// pages/index/index.js
const app = getApp()

Page({
  data: {
    userInfo: {}
  },

  onLoad() {
    if (app.globalData.userInfo) {
      this.setData({
        userInfo: app.globalData.userInfo
      })
    }
  },

  // 跳转到创建订单页面
  goToCreateOrder(e) {
    const type = e.currentTarget.dataset.type
    wx.navigateTo({
      url: `/pages/create-order/create-order?type=${type}`
    })
  },

  // 跳转到订单页面
  goToOrder() {
    wx.switchTab({
      url: '/pages/order/order'
    })
  },

  // 跳转到价格表
  goToPriceList() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 跳转到帮助中心
  goToHelp() {
    wx.showToast({
      title: '功能开发中',
      icon: 'none'
    })
  },

  // 联系客服
  contactService() {
    wx.showModal({
      title: '联系客服',
      content: '客服电话: 400-888-8888\n工作时间: 9:00-18:00',
      showCancel: false
    })
  }
})