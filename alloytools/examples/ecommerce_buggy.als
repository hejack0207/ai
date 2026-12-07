module EcommerceDiscountBuggy
// 电商需求中的“逻辑矛盾”样例
// 场景：订单免运费规则（来自需求文档的误写）

abstract sig Bool {}
one sig True, False extends Bool {}

sig Order {
  vip: one Bool,        // 是否 VIP 客户
  amount: one Int,      // 订单金额（元）
  freeShip: one Bool    // 是否免运费
}

fact bounds {
  all o: Order | o.amount >= 0 and o.amount <= 2000
}

// 需求文档里的三条规则：
//   R1: VIP 客户一律免运费
//   R2: 订单满 500 元免运费
//   R3(缺陷): VIP 客户不享受免运费   <-- 与 R1 直接冲突
fact Rules {
  all o: Order {
    o.vip = True implies o.freeShip = True
    o.amount >= 500 implies o.freeShip = True
    o.vip = True implies o.freeShip = False
  }
}

// 期望：系统里至少存在一个 VIP 订单（正常业务必有 VIP 客户）
run AtLeastOneVIP { some o: Order | o.vip = True } for 5 but 12 Int
