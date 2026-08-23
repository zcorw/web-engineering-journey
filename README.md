# Web Engineering Labs

[English](./README.en.md)

## 关于本仓库

这个仓库汇集了我在学习 Web 前端、Node.js、浏览器 API、网络协议和图形技术过程中完成的小型实验。

这些项目主要用于验证想法、理解底层原理和记录阶段性的学习过程。它们的代码风格、依赖版本和完成度各不相同，部分项目保留了当时的实现方式、拼写和已知问题。因此，本仓库更适合作为学习记录和技术实验集合，而不是可以直接投入生产环境的软件套件。

## 项目目录

| 项目 | 实验内容 | 原仓库 |
| --- | --- | --- |
| [`avater-cutter`](./avater-cutter/) | 使用 Canvas 实现图片拖动、缩放、旋转和裁剪遮罩。 | [zcorw/avater-cutter](https://github.com/zcorw/avater-cutter) |
| [`backScroll`](./backScroll/) | 基于 jQuery 的滚动加载插件与页面状态恢复实验。 | [zcorw/backScroll](https://github.com/zcorw/backScroll) |
| [`Browser-unload-resquest`](./Browser-unload-resquest/) | 比较页面离开阶段的 Beacon、Fetch keepalive 和同步请求。 | [zcorw/Browser-unload-resquest](https://github.com/zcorw/Browser-unload-resquest) |
| [`CORS-test`](./CORS-test/) | 演示简单请求、预检请求和携带凭据的 CORS 行为。 | [zcorw/CORS-test](https://github.com/zcorw/CORS-test) |
| [`screen-interaction`](./screen-interaction/) | 使用 BroadcastChannel 进行跨窗口屏幕位置联动。 | [zcorw/screen-interaction](https://github.com/zcorw/screen-interaction) |
| [`spider-demo`](./spider-demo/) | 特定页面抓取、Torrent 下载、aria2 调度和消息通知实验。 | [zcorw/spider-demo](https://github.com/zcorw/spider-demo) |
| [`StaticServer`](./StaticServer/) | 使用 Node.js 文件流实现静态服务、目录列表和 Range 请求。 | [zcorw/StaticServer](https://github.com/zcorw/StaticServer) |
| [`svg-demo`](./svg-demo/) | 使用 SVG.js 绘制规则节点、条件节点和连接线。 | [zcorw/svg-demo](https://github.com/zcorw/svg-demo) |
| [`webgl`](./webgl/) | 《WebGL 编程指南》相关的点、图元、变换和着色器练习。 | [zcorw/webgl](https://github.com/zcorw/webgl) |
| [`wesocket-demo`](./wesocket-demo/) | 基于 `ws` 的 WebSocket 客户端、服务端和心跳实验。 | [zcorw/wesocket-demo](https://github.com/zcorw/wesocket-demo) |
| [`z-redux`](./z-redux/) | 自行实现 `createStore` 和 `combineReducers`，理解 Redux 核心机制。 | [zcorw/z-redux](https://github.com/zcorw/z-redux) |

## 如何使用

各项目彼此独立，没有统一的根级安装或构建命令。进入目标项目目录并阅读其 `README.md`，按照其中的环境要求和运行方式操作。

例如：

```bash
cd svg-demo
yarn install
yarn start
```

对于没有构建步骤的浏览器实验，可以使用任意静态文件服务器：

```bash
python -m http.server 8080
```

## 已知情况

这些项目跨越不同的学习阶段，可能存在以下情况：

- 依赖和工具链版本较旧；
- API 或浏览器兼容策略已经发生变化；
- 缺少测试、错误处理或生产级安全措施；
- 示例与某个特定网站、浏览器或运行环境耦合；
- 仓库名和文件名保留历史拼写。

具体限制和改进方向参见各项目 README。

## 许可证

各项目沿用其目录中已有的许可证或包元数据声明。没有独立许可证说明的项目，不因收录到本仓库而自动获得新的授权条款。
