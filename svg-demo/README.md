# svg-demo

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/svg-demo](https://github.com/zcorw/svg-demo)

## 项目简介

`svg-demo` 是一个基于 [SVG.js](https://svgjs.dev/) 的 SVG 绘图示例。项目将多条文本规则绘制为矩形节点，将条件绘制为圆形节点，并使用连线展示规则与条件之间的关系。

该项目主要用于演示以下内容：

- 使用 SVG.js 创建和操作 SVG 元素；
- 动态计算文本与图形的边界框；
- 根据内容排列节点并绘制连接线；
- 通过 Webpack 和 Babel 构建浏览器端 JavaScript。

## 技术栈

- SVG.js 3
- JavaScript（ES Modules）
- Webpack 5
- Babel 7
- ESLint 7 与 Prettier 2

## 环境要求

- Node.js 16 或更高版本
- Yarn 或 npm

## 安装依赖

使用 Yarn：

```bash
yarn install
```

或使用 npm：

```bash
npm install
```

## 使用方法

构建项目：

```bash
yarn start
```

当前 Webpack 配置启用了监听模式。构建完成后，在浏览器中打开 `index.html` 即可查看示例；修改源码后，Webpack 会自动重新生成 `dist` 中的文件。

检查代码规范：

```bash
yarn lint
```

## 项目结构

```text
svg-demo/
├── src/
│   └── main.js          # SVG 节点布局和绘制逻辑
├── dist/                # Webpack 构建产物
├── index.html           # 示例入口页面
├── webpack.config.js    # Webpack 配置
├── .eslintrc.js         # ESLint 与 Prettier 配置
└── package.json         # 依赖和项目命令
```

## 示例说明

`src/main.js` 中的 `Ploy` 类接收一个条件文本和一组规则文本。`build` 方法负责排列规则节点、定位条件节点，并在二者之间绘制连线。可修改文件末尾传入的中文文本，观察不同内容下的 SVG 布局效果。

## 已知限制

- 画布尺寸固定为 `1000 × 800`，尚未适配响应式布局；
- 节点布局为单行排列，规则较多时可能超出画布；
- 当前示例没有自动化测试；
- Webpack 配置使用已弃用的 `eslint-loader`，后续可迁移到 `eslint-webpack-plugin`；
- `Ploy` 类要求至少传入一条规则。

## 后续改进方向

- 根据容器尺寸动态调整画布；
- 增加节点换行、碰撞检测和更通用的布局算法；
- 将数据与绘图逻辑拆分，支持从 JSON 加载规则；
- 补充单元测试和浏览器端交互测试；
- 升级 ESLint，并使用 `eslint-webpack-plugin` 替代 `eslint-loader`。

## 许可证

[MIT](./package.json)
