# k-linalg-sparse

K1602 · 稀疏矩阵操作 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

零起点规范 CSR 左乘行主序稠密矩阵。列索引逐行严格递增，允许空行，拒绝重复或越界。有限 f64 补偿求和，每维 1–1048576，输出最多 4194304 项，完成后写回。未支持其他稀疏格式或分解。

## 架构与安装

公开接口与实现位于 [`linalg_sparse.k`](linalg_sparse.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_sparse;`：

```sh
k add kense-labs/k-linalg-sparse --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_sparse.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两行两列两个非零项，中间行指针 -1–3、两个列索引各 -1–2、右侧行数 0–2。按逐项真值表和预计算乘积核对输出及失败保留。单位、零矩阵、奇异零空间和 NumPy 2.0.2 非方参考见端到端。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
