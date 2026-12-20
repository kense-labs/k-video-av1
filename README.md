# k-video-av1

K1589 · 开放视频后端 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K AV1 帧瓦片(Tile)网格与超级块(64/128)解码规划器，验证瓦片行列上限(1..64)与像素覆覆盖。

## 架构与安装

根门面 [`video_av1.k`](video_av1.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import video_av1;`：

```sh
k add kense-labs/k-video-av1 --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](video_av1.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：瓦片列/行数(0..65)、超级块尺寸(64/128/非法)与帧宽高共 24 组 AV1 瓦片验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
