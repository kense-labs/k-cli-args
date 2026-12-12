# 命令树解析设计

## 责任范围

在命令行工具场景中处理参数及终端能力，仅负责命令树解析，向调用方交付命令结果或终端内容。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/cli.md)。

## 技术路径

- 建议采用提取评估。先核对 [klang/extensions/cordis/pkg/cordis_cli.k](https://github.com/kense-labs/klang/blob/main/extensions/cordis/pkg/cordis_cli.k) 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-text-utf8](https://github.com/kense-labs/k-text-utf8)」。这些引用只用于设计评审，不代表运行时依赖。
- 约束为「复用 Cordis 命令声明」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
