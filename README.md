# k-verify-trace

K0878 · 执行轨迹规范化 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

执行轨迹规范化器，将绝对时间戳平移为相对基线零点偏移，严格拒绝时钟倒退与非法事件类型。

## 架构与安装

根门面 [`verify_trace.k`](verify_trace.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_trace;`：

```sh
k add kense-labs/k-verify-trace --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_trace.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：基线时间、上一个时间戳、当前时间戳与事件类型共 36 组规范化校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
