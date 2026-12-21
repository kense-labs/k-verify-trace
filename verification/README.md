# 有限域契约验证

- 实现提交 `a8c9c729a0aa08f887f65a72ca8b27010225b1fb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为执行轨迹规范化器，将绝对时间戳平移为相对基线零点偏移，严格拒绝时钟倒退与非法事件类型。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 12 个，为假的有 12 个。
- 输入边界为基线时间、上一个时间戳、当前时间戳与事件类型共 36 组规范化校验。
- 契约文件 SHA-256 为 `4d0bed9bcd515a7802de02a495ccc03936ada19e646dde4cbf2b4c01f55a6958`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ts < tr.last_ts {` 改为 `    if ts < tr.base_ts {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
