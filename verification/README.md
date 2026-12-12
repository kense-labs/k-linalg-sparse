# 有限域契约验证

- 实现提交 `549418f6f6e933ef6193440390d8ae3bf5842212`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为零起点规范 CSR 左乘行主序稠密矩阵。列索引逐行严格递增，允许空行，拒绝重复或越界。有限 f64 补偿求和，每维 1–1048576，输出最多 4194304 项，完成后写回。未支持其他稀疏格式或分解。
- [独立判据及枚举](model.k) 生成 240 个观察值，期望为真的有 6 个，为假的有 234 个。
- 输入边界为两行两列两个非零项，中间行指针 -1–3、两个列索引各 -1–2、右侧行数 0–2。按逐项真值表和预计算乘积核对输出及失败保留。单位、零矩阵、奇异零空间和 NumPy 2.0.2 非方参考见端到端。
- 契约文件 SHA-256 为 `e3c3798ab17a83faf73748fd44db0c1f12fd9a9987d33def2962e15025ec724e`。

## 结果

```text
states: 479 generated, 240 distinct, 0 left on queue, depth 2
actions (times enabled): Done=239 Evaluate=239
VERDICT: PASS
states: 481 generated, 241 distinct, 0 left on queue, depth 2
actions (times enabled): Done=240 Evaluate=240
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `col <= last` 改为 `col < last` 后，第 65 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
