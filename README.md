# k-cli-args

K 语言的命令树解析库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析单层子命令、长选项和 -- 后的位置参数，保留含空格的参数，拒绝重复和缺值。

## 使用

```k
import cli_args from "kense-labs/k-cli-args@main";
```

[实际接口](cli_args.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为缺值、重复项和 -- 分隔符的八种组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
