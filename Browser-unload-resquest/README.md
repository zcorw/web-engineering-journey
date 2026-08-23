# Browser-unload-resquest（页面离开请求实验）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/Browser-unload-resquest](https://github.com/zcorw/Browser-unload-resquest)

## 项目简介

该项目用于比较页面关闭或离开时发送请求的几种方式，包括 `navigator.sendBeacon()`、带 `keepalive` 的 Fetch，以及同步 XMLHttpRequest。仓库包含一个 Express 服务端，用延迟响应帮助观察浏览器在页面卸载期间是否完成请求。

> 仓库名中的 `resquest` 沿用原项目拼写；常见英文拼写为 `request`。

更完整的实验背景和原始记录参见 [Description.md](./Description.md)。

## 安装与运行

```bash
npm install
npm start
```

服务默认监听 3000 端口。启动后访问：

```text
http://127.0.0.1:3000/html/1.html
```

点击“发送”可以主动执行同步请求；关闭或离开页面时还会触发页面中的卸载处理。服务端会在控制台输出收到的请求，并延迟 5 秒返回，便于对比不同浏览器的行为。

## 实验内容

- `navigator.sendBeacon()`：面向无需读取响应的后台 POST 数据发送；
- `fetch(..., { keepalive: true })`：允许自定义请求方法等 Fetch 选项；
- 同步 XMLHttpRequest：用于对照的旧方案，会阻塞主线程；
- `beforeunload`：演示页面离开提示；
- Express 延迟接口：观察页面销毁前后的请求完成情况。

## 项目结构

```text
Browser-unload-resquest/
├── public/html/1.html  # 浏览器端实验页面
├── routes/users.js     # GET、DELETE 和 POST 测试接口
├── app.js              # Express 应用
├── bin/www             # HTTP 服务入口
├── Description.md      # 原始实验记录
└── package.json
```

## 注意事项

- 页面卸载阶段的执行时间有限，请求成功不能作为业务事务完成的唯一依据；
- `sendBeacon` 不提供响应内容，也不能像 Fetch 一样任意配置请求；
- 同步 XMLHttpRequest 会阻塞页面，且属于兼容性对照方案；
- `beforeunload` 提示文本由浏览器控制，页面不能依赖自定义文案；
- 示例依赖版本较旧，仅用于学习和复现实验，不建议直接用于生产。

## 改进方向

- 将各种发送方式拆成独立按钮并显示请求结果；
- 为服务端记录请求时间、连接状态和请求 ID；
- 增加 `pagehide`、`visibilitychange` 等页面生命周期对照；
- 升级 Express 依赖，移除未使用的脚手架路由和 Jade 模板；
- 使用 Playwright 等工具补充跨浏览器自动化实验。
