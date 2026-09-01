# spider-demo（定时抓取与下载实验）

[English](./README.en.md)

> 原仓库：[https://github.com/zcorw/spider-demo](https://github.com/zcorw/spider-demo)

## 项目简介

这是一个面向特定论坛页面结构的 Node.js 爬虫实验。它从入口页面筛选配置中的节目，进入详情页查找新的 Torrent 附件，下载种子文件、更新 YAML 中的附件 ID，并通过钉钉机器人发送运行状态。另一个定时任务会把本地种子提交给 aria2 JSON-RPC。

该实现与目标站点的 DOM、标题格式和附件 URL 规则强耦合，不能直接作为通用爬虫使用。

## 环境要求

- Node.js 14 或更高版本
- Yarn 或 npm
- 可访问的 aria2 JSON-RPC 服务（仅在提交下载任务时需要）
- 钉钉机器人 Webhook（仅在发送通知时需要）

## 安装依赖

```bash
yarn install
```

## 配置

在项目根目录创建不会提交到 Git 的 `target.yml`：

```yaml
host: https://example.com/
url: https://example.com/list-page
list:
  - name: 示例节目
    group: 示例发布组
    id: "0"
```

字段说明：

- `host`：补全附件和详情页相对地址使用的站点根地址；
- `url`：爬虫入口列表页；
- `list[].name`：标题中需要匹配的节目名称；
- `list[].group`：详情页中需要匹配的发布组；
- `list[].id`：上一次处理的附件 ID，发现新 ID 后会写回文件。

在项目根目录创建 `.env`：

```dotenv
ARIA_URL=http://127.0.0.1:6800
ARIA_TOKEN=token:your-secret
DING_URL=https://example.invalid/your-webhook
```

请勿提交真实令牌或 Webhook 地址。

## 运行方式

执行一次抓取：

```bash
node -e "require('./index')()"
```

启动定时任务：

```bash
node crontab.js
```

当前定时配置会在每小时第 15 分钟抓取页面，并在每天 01:00 将 `torrent/` 中的文件提交给 aria2。

只提交已经下载的 Torrent 文件：

```bash
node exec.js
```

## 文件说明

```text
spider-demo/
├── index.js         # 页面抓取、筛选和 Torrent 下载
├── crontab.js       # 定时任务
├── downloadFile.js  # 遍历种子并提交 aria2
├── aria.js          # aria2 JSON-RPC 调用
├── sendMessage.js   # 钉钉通知
├── exec.js          # 手动提交下载任务
└── target.yml       # 本地目标配置，不纳入版本控制
```

## 当前限制与风险

- 选择器和正则表达式绑定特定站点，页面改版后容易失效；
- 使用同步文件 API，且错误处理和重试策略不完整；
- `downloadFile.js` 提交任务后会立即清空本地 Torrent 文件；
- aria2 下载目录固定为 `/downloads/animes`；
- 缺少 robots、访问频率、授权和版权合规检查；
- 没有测试、结构化日志、任务锁或重复运行保护。

请仅抓取你有权访问和保存的内容，并遵守目标站点规则及适用法律。

## 改进方向

- 把选择器、附件规则和下载目录移入配置；
- 在确认 aria2 接受任务后再归档种子文件；
- 增加请求限速、超时、重试、去重和失败队列；
- 使用 schema 校验 YAML 与环境变量；
- 为解析器和调度逻辑补充测试。

## 许可证

[MIT](./package.json)
