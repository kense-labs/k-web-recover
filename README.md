# k-web-recover

K0452 · 异常转响应 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Web 异常与 Panic 恢复转 RFC 9457 HTTP 错误响应：生产环境敏感细节脱敏、关联 ID 保留及上下文释放标记。

## 架构与安装

根门面 [`web_recover.k`](web_recover.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_recover;`：

```sh
k add kense-labs/k-web-recover --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_recover.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：错误分类（客户端/鉴权/限流/内部崩溃）、生产与调试模式、请求 ID 缺失边界。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
