# 有限域契约验证

- 实现提交 `5b5090849eab67cc2051dc4c48e43f0b1d29107e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 音频时间定位与帧/字节偏移换算器，校验目标毫秒不超总时长并保证返回偏移严格按帧字节对齐。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 2 个，为假的有 6 个。
- 输入边界为目标时刻(-10..2000ms)、采样率与总时长共 24 组定位验证。
- 契约文件 SHA-256 为 `8bfd02ba67d3fa86ec17ff3b2c650bdc9af0a69114b6064b4e66d8f66a77ec1c`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.target_ms < 0 || req.target_ms > req.duration_ms {` 改为 `    if req.target_ms < 0 || req.target_ms > req.duration_ms + 500 {` 后，第 7 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
