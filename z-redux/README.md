# z-redux（Redux 核心机制实验）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/z-redux](https://github.com/zcorw/z-redux)

## 项目简介

`z-redux` 是一个用于理解 Redux 核心机制的教学实现。项目自行实现了 `createStore` 和 `combineReducers`，并通过 React、React DOM 和 React Redux 构建了一个双计数器/文本输入示例。

该项目适合阅读状态容器的基本工作流程，不应作为 Redux 的生产替代品。

## 已实现 API

### `createStore(reducer)`

返回包含以下方法的 store：

- `getState()`：读取当前状态；
- `dispatch(action)`：将 action 交给 reducer，并通知订阅者；
- `subscribe(listener)`：注册监听器并返回取消订阅函数；
- `replaceReducer(nextReducer)`：替换当前 reducer 的实验性实现。

### `combineReducers(reducers)`

接收 reducer 对象，并返回一个按键组合各子状态的 reducer。

## 安装与构建

```bash
yarn install
yarn build
```

构建完成后，使用浏览器打开 `demo/index.html`。也可以通过静态文件服务器访问：

```bash
python -m http.server 8080
```

然后打开 `http://127.0.0.1:8080/demo/`。

## 项目结构

```text
z-redux/
├── src/
│   ├── creatStore.js       # Store 实现（文件名沿用原项目拼写）
│   ├── combineReducers.js  # Reducer 组合
│   └── index.js            # 公共导出
├── demo/                   # React + React Redux 示例
├── webpack.config.js
└── package.json
```

## 当前限制

- `replaceReducer` 调用 `dispatch` 的参数不正确，不能可靠完成 reducer 替换；
- 重复调用取消订阅函数时可能误删最后一个监听器；
- `dispatch` 没有校验 action，也不返回 action；
- 监听器通知期间修改订阅列表可能产生不稳定行为；
- 缺少中间件、增强器、可观察对象和错误检查等 Redux 能力；
- 当前没有测试、lint 或开发服务器命令；
- 依赖版本较旧，仅适合作为学习示例。

## 改进方向

- 对照 Redux 行为修复 `replaceReducer` 和订阅快照逻辑；
- 增加 action、reducer 和监听器的输入校验；
- 补充 store 生命周期与边界场景的单元测试；
- 升级构建依赖，并增加 lint、测试和开发命令；
- 将核心实现与 React 演示拆分为独立包或目录。
