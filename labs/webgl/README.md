# webgl（《WebGL 编程指南》练习）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/webgl](https://github.com/zcorw/webgl)

## 项目简介

本项目记录跟随电子工业出版社《WebGL 编程指南》完成的 WebGL 练习。`lib/` 中的 WebGL 辅助库来自配套示例，章节目录包含点、图元、二维变换、顶点颜色和片元着色等基础实验。

项目没有构建步骤，页面使用原生 JavaScript、GLSL 和 HTML Canvas。

## 运行方式

建议通过本地静态文件服务器运行：

```bash
python -m http.server 8080
```

然后直接访问具体示例，例如：

```text
http://127.0.0.1:8080/ch02/click.html
```

请使用支持 WebGL 的现代桌面浏览器；原项目主要在 Chrome 中验证。

## 示例目录

### ch02：WebGL 入门

- `click.html`：点击画布，在指定位置绘制随机大小和颜色的点。

### ch03：图元与二维变换

- `drawType.html`：演示 `gl.drawArrays` 的多种绘制模式；
- `translated.html`：平移三角形；
- `rotate.js`：旋转变换实验；
- `zoom.js`：缩放变换实验；
- `init.js`：创建缓冲区并绑定顶点数据的公共练习代码。

### ch05：颜色与片元效果

- `wavyLine.html`：绘制带渐变色的波浪线；
- `bubble.html`：通过 `gl_PointCoord` 和片元着色器绘制圆形气泡。

## 项目结构

```text
webgl/
├── ch02/  # 点和基础绘制
├── ch03/  # 图元与几何变换
├── ch05/  # 颜色和片元效果
├── lib/   # 教材配套 WebGL 工具库
└── package.json
```

## 当前限制

- 示例是独立 HTML 页面，没有统一导航入口；
- 部分脚本使用较旧的全局变量写法；
- 着色器源码直接嵌入 JavaScript，不利于复用；
- 没有错误面板、性能指标或自动化测试；
- `package.json` 仅包含元信息，没有运行脚本。

## 改进方向

- 增加示例索引页和每个实验的预期效果截图；
- 抽取着色器加载、上下文初始化和错误处理；
- 统一模块与代码风格，增加 lint；
- 添加 WebGL 能力检测、上下文丢失处理和基础渲染测试。

## 许可证

[MIT](./package.json)
