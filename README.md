# k-audio-seek

K1559 · 音频时间定位 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 音频时间定位与帧/字节偏移换算器，校验目标毫秒不超总时长并保证返回偏移严格按帧字节对齐。

## 架构与安装

根门面 [`audio_seek.k`](audio_seek.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_seek;`：

```sh
k add kense-labs/k-audio-seek --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_seek.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标时刻(-10..2000ms)、采样率与总时长共 24 组定位验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
