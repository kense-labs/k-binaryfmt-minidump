# k-binaryfmt-minidump

K1174 · 小型转储读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

小型转储（Minidump）流读取器，校验 MDMP 魔数、流目录偏移与目标流的 RVA+DataSize 不越界。

## 架构与安装

根门面 [`binaryfmt_minidump.k`](binaryfmt_minidump.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_minidump;`：

```sh
k add kense-labs/k-binaryfmt-minidump --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_minidump.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：MDMP 魔数、流类型查询与 RVA/长度截断共 24 组 Minidump 读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
