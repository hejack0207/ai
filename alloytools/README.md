# AlloyTools 需求分析与验证

Alloy 是 MIT 出品的**轻量级形式化建模语言 + 分析器**，用 SAT 求解做“找实例 / 找反例”，
专门用来在写代码之前揪出需求与规格里的**逻辑矛盾、歧义、欠定**问题。

## 安装位置（Fedora 主机 192.168.122.1）
- 工具本体：`~/ai/alloytools/alloy.jar`（Alloy 6.2.0 官方发行包）
- 无头运行器：`~/ai/alloytools/AlloyCheck.java`（调用 Alloy API，命令行跑模型）
- 启动脚本：`~/ai/alloytools/alloy`（GUI）、`~/ai/alloytools/run.sh`（无头）
- 样例模型：`~/ai/alloytools/examples/*.als`

## 运行环境
- 需要 Java 8 及以上（本机 OpenJDK 1.8.0_201 已满足）。
- GUI 需要图形界面 / X11 转发；服务器无显示时一律用“无头方式”。

## 方式一：GUI（交互式，推荐学习/排错用）
在本机或有 X11 转发（`ssh -X`）的终端里：
```sh
~/ai/alloytools/alloy ~/ai/alloytools/examples/ecommerce_buggy.als
```
在界面里选中命令、点 Execute，Alloy 会用可视化关系图把实例/反例画出来。

## 方式二：无头（命令行，适合服务器 / CI）
```sh
cd ~/ai/alloytools
./run.sh examples/ecommerce_buggy.als
```
脚本会编译 `AlloyCheck.java`，再用 Alloy 的 API 跑完模型里**所有** `run`/`check` 命令，
把 `SATISFIABLE / UNSATISFIABLE` 与（check 命中时的）反例实例打印到终端。

## 电商需求样例说明（三个文件，逐步进阶）

### 1. `ecommerce_buggy.als` —— 规则自相矛盾
需求文档误写了三条免运费规则：
- R1：VIP 客户一律免运费
- R2：订单满 500 元免运费
- R3（缺陷）：VIP 客户**不**享受免运费  ← 与 R1 直接冲突

任何 VIP 订单都会被同时要求 `freeShip=True` 和 `freeShip=False`，不可能存在。
`run AtLeastOneVIP` ⇒ **UNSATISFIABLE**，Alloy 报告“找不到实例”，
直接说明这组需求**不自洽**——这就是形式化方法抓到的第一个逻辑错误。

### 2. `ecommerce_fixed.als` —— 修正后一致
删掉矛盾的 R3，明确 `免运费 = VIP 或 满500`：
- `run Show` ⇒ **SATISFIABLE**（能生成合法订单实例）
- `check FreeShipConsistent` ⇒ 无反例（关键不变量恒真）

前后对比，直观看到“改一处规则”如何消除矛盾。

### 3. `ecommerce_ambiguity.als` —— 措辞歧义 / 欠定
文档只写了“满 500 元免运费”（这是**充分非必要**条件），
工程师却误当成了“**当且仅当**满 500 才免运费”，并据此写断言：
```alloy
assert FreeShipOnlyWhen500 {
  all o: Order | o.freeShip = True implies o.amount >= 500
}
```
`check FreeShipOnlyWhen500` ⇒ **找到反例**：存在一个 `免运费` 但 `金额<500` 的订单
（比如某个 VIP 订单，规则并未禁止）。这说明该断言**并不能从需求推出**——
需求欠定，工程师的假设是错的。这正是“以为写对了，其实没保证”的典型坑。

## 核心套路
把需求写成约束（`fact` / `assert`），然后：
- `run X` 找不到实例 ⇒ 约束**自相矛盾**（如 buggy）
- `check P` 找到反例 ⇒ 你以为成立的性质**其实不成立**（如 ambiguity）

这就是形式化需求验证的本质：用机器穷举，把人脑容易漏的逻辑漏洞摊开给你看。
