// utils/util.js
const formatTime = date => {
  const year = date.getFullYear()
  const month = date.getMonth() + 1
  const day = date.getDate()
  const hour = date.getHours()
  const minute = date.getMinutes()
  const second = date.getSeconds()

  return `${[year, month, day].map(formatNumber).join('/')} ${[hour, minute, second].map(formatNumber).join(':')}`
}

const formatNumber = n => {
  n = n.toString()
  return n[1] ? n : `0${n}`
}

// 生成订单号
const generateOrderId = () => {
  const timestamp = Date.now()
  const random = Math.floor(Math.random() * 10000).toString().padStart(4, '0')
  return `ORD${timestamp}${random}`
}

// 格式化价格
const formatPrice = price => {
  if (!price) return '¥0.00'
  return `¥${parseFloat(price).toFixed(2)}`
}

// 格式化日期
const formatDate = dateStr => {
  if (!dateStr) return ''
  const date = new Date(dateStr)
  const year = date.getFullYear()
  const month = (date.getMonth() + 1).toString().padStart(2, '0')
  const day = date.getDate().toString().padStart(2, '0')
  return `${year}-${month}-${day}`
}

// 验证手机号
const validatePhone = phone => {
  return /^1[3-9]\d{9}$/.test(phone)
}

module.exports = {
  formatTime,
  generateOrderId,
  formatPrice,
  formatDate,
  validatePhone
}