// pages/create-order/create-order.js
const app = getApp()

Page({
  data: {
    types: ['手机', '平板', '电脑', '其他'],
    typeIndex: 0,
    model: '',
    description: '',
    repairTypes: ['屏幕维修', '电池更换', '主板维修', '摄像头维修', '接口维修', '其他'],
    selectedRepairType: '',
    contactName: '',
    contactPhone: '',
    receiverName: '',
    receiverPhone: '',
    address: '',
    estimatedPrice: '待确认',
    submitting: false
  },

  onLoad(options) {
    if (options.type) {
      const index = this.data.types.indexOf(options.type)
      if (index !== -1) {
        this.setData({ typeIndex: index })
      }
    }
  },

  // 物品类型选择
  onTypeChange(e) {
    this.setData({
      typeIndex: parseInt(e.detail.value)
    })
  },

  // 型号输入
  onModelInput(e) {
    this.setData({ model: e.detail.value })
  },

  // 故障描述输入
  onDescriptionInput(e) {
    this.setData({ description: e.detail.value })
  },

  // 维修类型选择
  selectRepairType(e) {
    const type = e.currentTarget.dataset.type
    this.setData({
      selectedRepairType: type,
      estimatedPrice: this.calculatePrice(type)
    })
  },

  // 计算预估价格
  calculatePrice(type) {
    const priceMap = {
      '屏幕维修': '200-800',
      '电池更换': '100-300',
      '主板维修': '300-1500',
      '摄像头维修': '200-600',
      '接口维修': '100-400',
      '其他': '待确认'
    }
    return priceMap[type] || '待确认'
  },

  // 联系人输入
  onContactNameInput(e) {
    this.setData({ contactName: e.detail.value })
  },

  // 联系电话输入
  onContactPhoneInput(e) {
    this.setData({ contactPhone: e.detail.value })
  },

  // 收货人输入
  onReceiverNameInput(e) {
    this.setData({ receiverName: e.detail.value })
  },

  // 收货电话输入
  onReceiverPhoneInput(e) {
    this.setData({ receiverPhone: e.detail.value })
  },

  // 地址输入
  onAddressInput(e) {
    this.setData({ address: e.detail.value })
  },

  // 表单验证
  validateForm() {
    const { typeIndex, model, description, selectedRepairType, contactName, contactPhone, receiverName, receiverPhone, address } = this.data

    if (!model) {
      wx.showToast({ title: '请输入品牌型号', icon: 'none' })
      return false
    }
    if (!description) {
      wx.showToast({ title: '请描述故障情况', icon: 'none' })
      return false
    }
    if (!selectedRepairType) {
      wx.showToast({ title: '请选择维修类型', icon: 'none' })
      return false
    }
    if (!contactName) {
      wx.showToast({ title: '请输入联系人', icon: 'none' })
      return false
    }
    if (!contactPhone || !/^1[3-9]\d{9}$/.test(contactPhone)) {
      wx.showToast({ title: '请输入正确的联系电话', icon: 'none' })
      return false
    }
    if (!receiverName) {
      wx.showToast({ title: '请输入收货人', icon: 'none' })
      return false
    }
    if (!receiverPhone || !/^1[3-9]\d{9}$/.test(receiverPhone)) {
      wx.showToast({ title: '请输入正确的收货电话', icon: 'none' })
      return false
    }
    if (!address) {
      wx.showToast({ title: '请输入详细地址', icon: 'none' })
      return false
    }
    return true
  },

  // 提交订单
  submitOrder() {
    if (!this.validateForm()) return

    this.setData({ submitting: true })

    const orderData = {
      type: this.data.types[this.data.typeIndex],
      model: this.data.model,
      description: this.data.description,
      repairType: this.data.selectedRepairType,
      contactName: this.data.contactName,
      contactPhone: this.data.contactPhone,
      receiverName: this.data.receiverName,
      receiverPhone: this.data.receiverPhone,
      address: this.data.address,
      estimatedPrice: this.data.estimatedPrice,
      status: '待支付',
      createTime: new Date().toISOString()
    }

    // 模拟提交订单
    setTimeout(() => {
      this.setData({ submitting: false })

      // 保存订单到本地存储
      const orders = wx.getStorageSync('orders') || []
      const newOrder = {
        ...orderData,
        orderId: 'ORD' + Date.now(),
        id: orders.length + 1
      }
      orders.unshift(newOrder)
      wx.setStorageSync('orders', orders)

      wx.showToast({
        title: '订单创建成功',
        icon: 'success'
      })

      // 跳转到支付页面
      setTimeout(() => {
        wx.navigateTo({
          url: `/pages/payment/payment?orderId=${newOrder.orderId}`
        })
      }, 1500)
    }, 1000)
  }
})