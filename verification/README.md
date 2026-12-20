# 有限域契约验证

- 实现提交 `775b105c587832e120f9c2581969c30c95045e9e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为平台调用约定描述器，输出 SysV AMD64、Win64、AAPCS64 与 RISC-V 的整数/浮点寄存器槽位、栈对齐与红区字节数。
- [独立判据及枚举](model.k) 生成 66 个观察值，期望为真的有 40 个，为假的有 26 个。
- 输入边界为调用约定 ID -1..5 与请求栈参个数 0..5 共 42 组 ABI 描述与栈帧校验。
- 契约文件 SHA-256 为 `1310d582fc09a0e72eb21f7d989a782035ba995b965b1be5f9def76d2b013ecd`。

## 结果

```text
states: 131 generated, 66 distinct, 0 left on queue, depth 2
actions (times enabled): Done=65 Evaluate=65
VERDICT: PASS
states: 133 generated, 67 distinct, 0 left on queue, depth 2
actions (times enabled): Done=66 Evaluate=66
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let spill = if arg_count > spec_int_regs { arg_count - spec_int_regs } else { 0 };` 改为 `    let spill = arg_count;` 后，第 13 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
