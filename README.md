# k-business-ledger

K1882 · 复式记账模型 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

复式记账总账过账引擎，严格强制借贷平衡 (debit == credit) 与交易 ID 幂等去重，重放同一笔凭证绝不重复变动余额。

## 架构与安装

根门面 [`business_ledger.k`](business_ledger.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_ledger;`：

```sh
k add kense-labs/k-business-ledger --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_ledger.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：借贷平衡/失衡与重复交易 ID 重放共 16 组复式记账验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
