module EcommerceAmbiguity
// 需求“措辞歧义 / 欠定”导致的逻辑漏洞样例

abstract sig Bool {}
one sig True, False extends Bool {}

sig Order {
  vip: one Bool,
  amount: one Int,
  freeShip: one Bool
}

fact bounds { all o: Order | o.amount >= 0 and o.amount <= 2000 }

// 需求文档只明确写了这一条（充分但不必要）：
//   “订单满 500 元免运费”
fact DocumentedRule {
  all o: Order | o.amount >= 500 implies o.freeShip = True
}

// 工程师误解为“免运费 当且仅当 满 500”，并据此写断言
assert FreeShipOnlyWhen500 {
  all o: Order | o.freeShip = True implies o.amount >= 500
}
check FreeShipOnlyWhen500 for 5 but 12 Int
