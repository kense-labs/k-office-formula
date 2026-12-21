# 有限域契约验证

- 实现提交 `37e72871266f7c1f9757376d143ad95956a500cd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为电子表格公式求值引擎，支持 SUM/AVG/MIN/MAX/DIV 等标准函数并显式捕获 `#DIV/0!` 与未知函数 `#NAME?` 错误。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 28 个，为假的有 8 个。
- 输入边界为函数编号（SUM/AVG/MIN/MAX/DIV）与三操作数样本共 48 组公式求值验证。
- 契约文件 SHA-256 为 `6028425f8881d194d649f5fe19f705a43d2a70d8fbd0de013b77f0f50d1f297c`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if op == 4 {` 改为 `    if op == 99 {` 后，第 26 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
