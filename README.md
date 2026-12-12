# k-test-fakeclock

K 语言的虚拟时间库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

手动单调时钟，最多 64 个一次性定时器，按到期顺序交付，相同时间按登记顺序交付。

## 使用

```k
import test_fakeclock from "kense-labs/k-test-fakeclock@main";
```

[实际接口](test_fakeclock.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 15 的步长和待触发时间，重复提取不得再次通知。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
