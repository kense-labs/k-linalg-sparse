# k-linalg-sparse

K1602 · 稀疏矩阵操作 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

零起点规范 CSR 左乘行主序稠密矩阵。列索引逐行严格递增，允许空行，拒绝重复或越界。有限 f64 补偿求和，每维 1–1048576，输出最多 4194304 项，完成后写回。未支持其他稀疏格式或分解。

## 使用与验证

在消费项目运行 `k add kense-labs/k-linalg-sparse` 和 `k lock`，然后在源码中使用 `import linalg_sparse;`。

[实现](linalg_sparse.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两行两列两个非零项，中间行指针 -1–3、两个列索引各 -1–2、右侧行数 0–2。按逐项真值表和预计算乘积核对输出及失败保留。单位、零矩阵、奇异零空间和 NumPy 2.0.2 非方参考见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
