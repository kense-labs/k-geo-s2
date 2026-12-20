# k-geo-s2

K1808 · 球面网格索引 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

S2 球面立方体投影与希尔伯特曲线网格索引，实现 6 个立方体面分类、级联希尔伯特编码与 0..15 层级校验。

## 架构与安装

根门面 [`geo_s2.k`](geo_s2.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_s2;`：

```sh
k add kense-labs/k-geo-s2 --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_s2.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：6 个球面方向与层级 -1..16 共 32 组 S2 球面索引验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
