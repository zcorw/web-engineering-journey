# wesocket-demo（WebSocket 心跳实验）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/wesocket-demo](https://github.com/zcorw/wesocket-demo)

## 项目简介

这是一个基于 Node.js 和 [`ws`](https://github.com/websockets/ws) 的 WebSocket 客户端/服务端实验。服务端监听本地 3000 端口，客户端连接后发送消息；服务端还会主动发送 Ping 帧，并通过 Pong 帧判断连接是否仍然可用。

> 仓库名保留了原有的 `wesocket-demo` 拼写，项目实际演示的是 WebSocket。

## 环境要求

- Node.js 14 或更高版本
- Yarn 或 npm

## 安装与运行

安装依赖：

```bash
yarn install
```

启动服务端：

```bash
node server.js
```

在另一个终端启动客户端：

```bash
node client.js
```

客户端会连接 `ws://127.0.0.1:3000`，发送一条文本消息，并输出服务端返回的数据。连接关闭后，客户端会在 6 秒后尝试重连。

## 文件说明

```text
wesocket-demo/
├── server.js     # WebSocket 服务端
├── client.js     # WebSocket 客户端及重连逻辑
├── ping.js       # 服务端 Ping/Pong 心跳状态
├── msgUtils.js   # Buffer 与对象转换实验
├── sendUtils.js  # 尚未完成的发送工具
└── package.json
```

## 当前限制

- `package.json` 尚未提供启动或测试脚本；
- 心跳定时器在连接关闭时没有清理，超时异常可能终止服务进程；
- Pong 处理只重置计数，没有取消已经排队的定时器；
- `msgUtils.js` 使用 ES Module 语法，而其他文件使用 CommonJS；
- `sendUtils.js` 尚未实现；
- 没有鉴权、消息协议、限流、日志分级和自动化测试。

## 改进方向

- 为服务端、客户端和测试增加 npm scripts；
- 使用单一可取消的心跳计时器，并在 `close`/`error` 时清理资源；
- 统一模块系统，定义带类型和版本的消息协议；
- 增加连接状态管理、指数退避重连和结构化日志；
- 补充多客户端、断线和心跳超时测试。

## 许可证

[MIT](./package.json)
