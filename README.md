# k-publish-pdfread

K1941 · 页面对象读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

PDF 文档头尾与页面对象解析器，校验 %PDF-1./%PDF-2. 文件头、%%EOF 结尾与 /Type /Page 页数统计。

## 架构与安装

根门面 [`publish_pdfread.k`](publish_pdfread.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import publish_pdfread;`：

```sh
k add kense-labs/k-publish-pdfread --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](publish_pdfread.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法多页 PDF、缺失头/尾标识与零页文档共 16 组 PDF 读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
