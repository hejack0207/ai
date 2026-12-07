# 数码维修微信小程序项目

## 项目概述

这是一个用于数码产品维修订单管理的微信小程序项目，支持在线下单、微信支付、快递跟踪等功能。项目使用微信小程序原生开发技术栈（WXML、WXSS、JavaScript），当前版本使用本地存储模拟数据，适合演示和测试环境。

### 主要功能
- 📱 在线下单：支持手机、平板、电脑等数码产品维修订单创建
- 💰 微信支付：集成微信支付，支持预付款功能（预估费用的30%）
- 📦 快递管理：支持快递寄送和返回跟踪
- 📋 订单管理：实时查看订单状态和进度
- 👤 个人中心：用户信息管理和维修记录查询

### 技术栈
- 微信小程序原生开发
- WXML（页面结构）
- WXSS（页面样式）
- JavaScript（页面逻辑）
- 微信小程序 API（登录、支付、存储等）

### 项目架构
- **单页应用架构**：使用微信小程序的页面栈管理
- **数据存储**：当前使用 `wx.setStorageSync/wx.getStorageSync` 本地存储
- **状态管理**：通过页面 data 和全局 globalData 管理
- **路由管理**：使用微信小程序路由 API（wx.navigateTo、wx.switchTab 等）

## 项目结构

```
wechat-repair/
├── app.js                 # 小程序入口文件，包含全局配置和生命周期
├── app.json              # 小程序全局配置（页面路由、窗口样式、TabBar等）
├── app.wxss              # 全局样式文件
├── project.config.json   # 微信开发者工具项目配置
├── sitemap.json          # 站点地图配置
├── pages/                # 页面目录
│   ├── index/           # 首页（服务分类、快捷入口、服务流程）
│   ├── order/           # 订单列表（状态筛选、订单卡片）
│   ├── order-detail/    # 订单详情（状态展示、进度跟踪、快递信息）
│   ├── create-order/    # 创建订单（物品信息、维修类型、联系信息）
│   ├── payment/         # 支付页面（订单确认、支付金额、微信支付）
│   └── profile/         # 个人中心（用户信息、订单统计、功能菜单）
├── images/              # 图片资源目录（需要自行准备图标和图片）
└── utils/               # 工具函数目录
    └── util.js          # 通用工具函数（时间格式化、订单号生成、价格格式化等）
```

## 核心页面说明

### 1. 首页 (pages/index)
- **功能**：展示服务分类、快捷入口、服务流程介绍
- **关键文件**：index.wxml, index.wxss, index.js, index.json
- **主要交互**：点击服务分类跳转到创建订单页面

### 2. 创建订单 (pages/create-order)
- **功能**：物品信息录入、维修类型选择、联系信息和收货地址
- **关键文件**：create-order.wxml, create-order.wxss, create-order.js, create-order.json
- **数据验证**：必填字段验证、手机号格式验证
- **价格估算**：根据维修类型自动计算预估价格

### 3. 订单列表 (pages/order)
- **功能**：按状态筛选订单（待支付、维修中、已完成）、订单卡片展示
- **关键文件**：order.wxml, order.wxss, order.js, order.json
- **状态筛选**：支持全部、待支付、维修中、已完成四种状态
- **快捷操作**：去支付、取消订单

### 4. 订单详情 (pages/order-detail)
- **功能**：订单状态展示、订单进度跟踪、详细信息查看、快递信息
- **关键文件**：order-detail.wxml, order-detail.wxss, order-detail.js, order-detail.json
- **进度展示**：5步进度条（订单创建→支付预付款→快递寄送→维修中→快递返回）

### 5. 支付页面 (pages/payment)
- **功能**：订单信息确认、支付金额计算、微信支付集成
- **关键文件**：payment.wxml, payment.wxss, payment.js, payment.json
- **预付款计算**：预估费用的30%作为预付款
- **支付流程**：模拟微信支付，成功后更新订单状态为"维修中"

### 6. 个人中心 (pages/profile)
- **功能**：用户信息展示、订单统计、功能菜单
- **关键文件**：profile.wxml, profile.wxss, profile.js, profile.json
- **订单统计**：待支付、维修中、已完成订单数量

## 开发环境配置

### 环境要求
- 微信开发者工具（最新版本）
- 微信小程序账号（需要注册并配置 AppID）

### 配置步骤

1. **配置 AppID**
   - 打开 `project.config.json`
   - 将 `"appid": "your-appid"` 替换为你的小程序 AppID

2. **配置服务器地址**
   - 在 `app.js` 中修改 `globalData.serverUrl` 为你的后端服务器地址
   - 当前使用本地存储模拟，生产环境需要对接真实后端 API

3. **准备图片资源**
   - 在 `images/` 目录下添加所需的图标和图片
   - 需要的图片：banner.jpg、home.png、home-active.png、order.png、order-active.png、profile.png、profile-active.png、phone.png、tablet.png、laptop.png、other.png 等

4. **微信支付配置**（生产环境）
   - 需要在后端配置微信支付商户号和密钥
   - 实现真实的微信支付 API 调用

## 开发和运行

### 使用微信开发者工具
1. 下载并安装微信开发者工具
2. 打开工具，选择"导入项目"
3. 选择项目目录 `/home/he/ai/wechat-repair`
4. 填写 AppID（测试可以使用测试号）
5. 点击"导入"即可开始开发和预览

### 本地开发流程
1. 使用微信开发者工具打开项目
2. 在模拟器中查看页面效果
3. 使用调试工具查看 console 输出和 network 请求
4. 修改代码后自动编译和刷新
5. 点击"预览"生成二维码，在手机上扫码预览

### 测试数据
当前版本使用本地存储模拟数据，订单数据存储在 `wx.getStorageSync('orders')` 中。可以在微信开发者工具的"Storage"面板中查看和管理本地数据。

## 代码规范和约定

### 命名规范
- **页面目录**：使用小写字母和连字符（如 `create-order`）
- **文件命名**：页面文件与目录名称一致（如 `index.wxml`, `index.js`）
- **变量命名**：使用驼峰命名法（如 `contactName`, `orderId`）
- **函数命名**：使用驼峰命名法，事件处理函数以 `on` 或动词开头（如 `onTypeChange`, `submitOrder`）

### 代码风格
- **缩进**：使用 2 个空格缩进
- **注释**：关键逻辑添加中文注释
- **数据绑定**：使用 `{{}}` 进行数据绑定
- **事件绑定**：使用 `bindtap`、`bindinput` 等绑定事件

### 页面生命周期
```javascript
Page({
  onLoad(options) {
    // 页面加载时触发，options 包含页面参数
  },

  onShow() {
    // 页面显示时触发，每次切换回来都会触发
  },

  onReady() {
    // 页面初次渲染完成时触发
  },

  onHide() {
    // 页面隐藏时触发
  },

  onUnload() {
    // 页面卸载时触发
  }
})
```

### 数据存储约定
- 订单数据：存储在 `orders` 键下，数组格式
- 用户信息：存储在 `userInfo` 键下，对象格式
- 优惠券数据：存储在 `coupons` 键下，数组格式

### 订单状态流转
- **待支付** → **维修中**（支付预付款后）
- **维修中** → **已完成**（维修完成，快递发出）
- **待支付** → **已取消**（用户取消订单）

## 工具函数（utils/util.js）

### 可用函数
- `formatTime(date)` - 格式化时间为字符串
- `generateOrderId()` - 生成订单号（格式：ORD + 时间戳 + 随机数）
- `formatPrice(price)` - 格式化价格（添加 ¥ 符号，保留两位小数）
- `formatDate(dateStr)` - 格式化日期为 YYYY-MM-DD 格式
- `validatePhone(phone)` - 验证手机号格式（中国大陆手机号）

### 使用示例
```javascript
const util = require('../../utils/util.js')

// 生成订单号
const orderId = util.generateOrderId()

// 格式化价格
const priceText = util.formatPrice(199.99) // ¥199.99

// 验证手机号
const isValid = util.validatePhone('13800138000') // true
```

## 重要注意事项

### 当前限制
1. **数据存储**：使用本地存储，数据仅保存在当前设备，清除缓存后会丢失
2. **支付功能**：当前为模拟支付，需要对接真实的微信支付 API
3. **用户登录**：未实现完整的用户登录和授权流程
4. **快递跟踪**：快递信息为静态数据，需要对接快递公司 API

### 生产环境改造
1. **后端对接**：将所有本地存储操作改为 API 调用
2. **支付集成**：实现真实的微信支付流程（需要商户号和密钥）
3. **用户系统**：实现微信登录、用户信息管理
4. **错误处理**：完善网络请求错误处理和用户提示
5. **安全验证**：添加数据验证和权限控制

### 图片资源
项目需要的图片资源需要自行准备并放置在 `images/` 目录下：
- TabBar 图标：home.png, home-active.png, order.png, order-active.png, profile.png, profile-active.png
- 服务图标：phone.png, tablet.png, laptop.png, other.png
- 功能图标：my-order.png, price.png, help.png, contact.png, address.png, coupon.png, favorite.png, history.png, settings.png, about.png
- 其他：banner.jpg, empty-order.png, default-avatar.png, arrow-right.png, wechat-pay.png, status-待支付.png, status-维修中.png, status-已完成.png

## 后续开发计划

- [ ] 对接真实后端 API
- [ ] 完善微信支付功能
- [ ] 添加快递跟踪 API 集成
- [ ] 实现用户登录和授权
- [ ] 添加优惠券功能
- [ ] 实现地址管理
- [ ] 添加评价系统
- [ ] 完善错误处理和用户提示
- [ ] 添加数据统计和分析

## 常见问题

### Q: 如何修改小程序的名称和图标？
A: 在微信开发者工具中，点击"详情" → "基本信息"中修改小程序名称和图标。

### Q: 如何添加新的页面？
A:
1. 在 `pages/` 目录下创建新的页面文件夹
2. 创建 `.wxml`, `.wxss`, `.js`, `.json` 四个文件
3. 在 `app.json` 的 `pages` 数组中添加页面路径
4. 如需在 TabBar 中显示，在 `app.json` 的 `tabBar.list` 中添加配置

### Q: 如何调试小程序？
A:
- 使用微信开发者工具的调试工具查看 console 输出
- 在代码中使用 `console.log()` 打印调试信息
- 使用 `debugger` 语句设置断点
- 查看 Network 面板监控网络请求

### Q: 如何清除本地存储数据？
A: 在微信开发者工具中，点击"清除缓存" → "清除数据缓存"，或在代码中使用 `wx.clearStorage()`。

## 许可证

MIT License