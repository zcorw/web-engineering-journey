# Rokid HUD Calibration v0.1

## 目标
验证用户佩戴眼镜时看到的虚实相对位置是否与 Hi Rokid 的荧幕截图一致。只绘制九个标记，无相机调用、权限、网络、后台服务或自动截屏。

## 文件
- `app.json`, `app.js`, `AGENTS.md`, `pages/index/index.ink`：AIUI 源码。
- `preview.html`：普通浏览器静态示意，不代表真机渲染。
- `test-log.csv`：手动记录模板。

## 使用
1. 在 AIUI Studio 创建一个最小 Page 项目，或者使用官方脚手架：`npm create @yodaos-pkg/aiui-agent@latest rokid-hud-calibration`。
2. 将本目录的 `app.json`、`app.js`、`AGENTS.md` 和 `pages/index/index.ink` 合入工程；如脚手架有额外必要字段，保留它们。
3. 可通过 `npm install -g @yodaos-pkg/aix-cli` 安装 CLI，再执行 `aix check .` 和 `aix preview .`。也可在 Studio 中预览并同步眼镜资源。
4. Hi Rokid 设置 → 开发者 → 更新眼镜资源包（实际菜单随版本变化），启动该 Agent。

## 真机实验
- 选择静止、轮廓清晰的小标记（例如墙上贴纸上的黑点）。在安全的室内，固定头部，将 B2 中心点对准现实目标。不要在行走或驾驶时测试。
- 保持头部和眼镜位置不变，通过手机 Hi Rokid 手动触发荧幕截图。最好由另一人操作手机，以减少头部移动。保存原图，避免裁剪。
- 每个距离 0.3、0.5、1、2、3、5 m 重复至少三次；分别测试 B2 和 A1/A3/C1/C3，记录所用标记、距离和佩戴状态。必要时分别闭左眼/右眼进行测试，记录单眼或双眼结果。
- 先确认截图包含九个标记、没有自动退出 Agent 或系统弹层遮挡。
- 在截图中读取 HUD 准星中心 (hud_x_px,hud_y_px) 与目标中心 (target_x_px,target_y_px)，差值定义为 target - HUD，右/下为正。以同一截图 A1 到 A3 的水平距离作为归一化尺度（误差/该跨度）；可同时以 A1 到 C1 的垂直距离归一化垂直误差。九点布局跨度为 320×200 个逻辑像素，但不能把逻辑像素直接视为摄像头像素或角度。
- 记录多次结果的均值及变化范围；不要依据单张截图判断视差规律。
- 若不同距离、不同位置、不同佩戴状态下偏差都足够小，可进一步尝试选区识别；若偏差随距离变化，需要距离相关校准或更宽容的选区。

## 验证状态
页面使用官方文档描述的 Ink / WXSS 语法；320 高度低于单色主题参考最大高度 352。实际宿主可能有边距、状态栏或自动布局，B2 是测试面板中心，不保证为物理光学中心。此版本没有调用截图接口，没有连接真实眼镜，不声称已通过 AIUI 编译或真机测试。

## 参考
- https://open.rokid.com/aiui/tutorials/getting-started/create-first-agent?lang=zh-CN&version=latest
- https://open.rokid.com/aiui/design/visual/monochrome?lang=zh-CN&version=latest
- https://open.rokid.com/aiui/framework/wxss/property?lang=zh-CN&version=latest
- https://open.rokid.com/aiui/api/media/media-library?lang=zh-CN&version=latest
