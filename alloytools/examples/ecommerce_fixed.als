module EcommerceDiscountFixed
// 修正版：删除矛盾的 R3，明确“免运费 = VIP 或 满500”

abstract sig Bool {}
one sig True, False extends Bool {}

sig Order {
  vip: one Bool,
  amount: one Int,
  freeShip: one Bool
}

fact bounds {
  all o: Order | o.amount >= 0 and o.amount <= 2000
}

fact Rules {
  all o: Order {
    o.freeShip = True iff (o.vip = True or o.amount >= 500)
  }
}

// 应能生成合法实例
pred Show {}
run Show for 5 but 12 Int

// 关键不变量：免运费订单恰好是 VIP 或满 500（应恒真）
assert FreeShipConsistent {
  all o: Order | o.freeShip = True iff (o.vip = True or o.amount >= 500)
}
check FreeShipConsistent for 5 but 12 Int
