# k-inference-cuda

K1727 · 显卡计算绑定 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CUDA 风格块/网格核启动配置校验器与确定性归约执行器，强制 32 线程 Warp 对齐与共享内存上限。

## 架构与安装

根门面 [`inference_cuda.k`](inference_cuda.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_cuda;`：

```sh
k add kense-labs/k-inference-cuda --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_cuda.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：线程块大小（32 倍数与上限 1024）、网格数与共享内存共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
