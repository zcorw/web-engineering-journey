# screen-interaction（跨窗口位置联动实验）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/screen-interaction](https://github.com/zcorw/screen-interaction)

## 项目简介

该项目演示同源浏览器窗口之间的位置联动。主窗口持续计算红色方块相对于屏幕的坐标，并通过 `BroadcastChannel` 发送给子窗口；子窗口再结合自身位置重新计算方块坐标，从而让两个窗口中的方块尽量显示在同一个屏幕位置。

## 运行方式

建议通过本地 HTTP 服务运行，以确保两个窗口处于同一源：

```bash
python -m http.server 8080
```

访问 `http://127.0.0.1:8080/`，然后点击“打开滤镜”。如果浏览器拦截弹窗，请允许该页面打开弹窗。

打开子窗口后，移动主窗口或子窗口，可以观察红色方块的位置变化。

## 实现原理

1. 主窗口通过 `window.open()` 打开带有 `#child` 标记的同源页面；
2. 两个窗口加入名为 `position_channel` 的 `BroadcastChannel`；
3. 主窗口每 30 毫秒计算方块的屏幕坐标并广播；
4. 子窗口根据自身 `screenLeft`、`screenTop` 和浏览器边框尺寸换算元素位置。

## 项目结构

```text
screen-interaction/
├── index.html  # 页面、样式和全部窗口通信逻辑
└── README.md
```

## 当前限制

- 坐标计算依赖浏览器窗口边框尺寸，不同操作系统和浏览器可能表现不同；
- 多显示器、系统缩放比例和负坐标场景没有完整处理；
- 30 毫秒轮询会持续占用 CPU；
- 没有处理子窗口关闭后的频道清理；
- 依赖 `BroadcastChannel` 和弹窗权限；
- 当前 CSS 使用嵌套语法，旧浏览器可能无法解析。

## 改进方向

- 使用 `requestAnimationFrame` 或按需更新降低轮询开销；
- 增加多显示器和缩放比例校准；
- 为不支持 `BroadcastChannel` 的浏览器提供 `postMessage` 方案；
- 拆分脚本和样式，并增加兼容性检测与错误提示。
