# k-ffi-abi

K1029 · 调用约定描述 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

平台调用约定描述器，输出 SysV AMD64、Win64、AAPCS64 与 RISC-V 的整数/浮点寄存器槽位、栈对齐与红区字节数。

## 架构与安装

根门面 [`ffi_abi.k`](ffi_abi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_abi;`：

```sh
k add kense-labs/k-ffi-abi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_abi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：调用约定 ID -1..5 与请求栈参个数 0..5 共 42 组 ABI 描述与栈帧校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
