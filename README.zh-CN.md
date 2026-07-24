# WorkBuddy Daily Check-in Skill

> 让 Agent 安全领取腾讯 WorkBuddy 每日积分。何时运行由每个人自己的 Agent 决定，
> Skill 只定义一次签到应该怎样执行。

[English](README.md) · [安全说明](SECURITY.md) ·
[贡献指南](CONTRIBUTING.md)

## 为什么做成 Skill

“如何签到”适合沉淀成可复用 Skill；“几点运行”属于每个人的 Agent 或 Automation。
拆开以后，不需要安装后台 App、LaunchAgent，也不会强制所有人使用相同时间。

Skill 会指导 Agent：

1. 读取本地 WorkBuddy 的 Accessibility UI；
2. 判断今天是否已经领取；
3. 只点击经过严格匹配的领取按钮；
4. 重新读取界面，验证是否变为“今日已领”；
5. 登录状态或 UI 标签不确定时停止，不猜测点击。

## 安装

下载仓库后执行：

```bash
mkdir -p ~/.agents/skills
cp -R skills/workbuddy-daily-checkin ~/.agents/skills/
```

第一条命令创建个人 Skill 标准目录，第二条只复制 Skill 本体；不会安装后台程序或创建
定时任务。

## 使用

显式调用：

```text
使用 $workbuddy-daily-checkin 帮我领取今天的 WorkBuddy 积分。
```

也可以自然表达：

- “帮我领取今天的 WorkBuddy 积分。”
- “检查 WorkBuddy 今天是否已经签到。”
- “Claim my daily WorkBuddy reward.”

如果需要每天运行，让自己的 Agent 或 Automation 在所需时间调用这个 Skill。Skill 本身
永远不会选择或修改执行时间。

## 安全边界

- 需要 macOS 上已安装并登录腾讯 WorkBuddy，且 Agent 具备本机 Computer Use 能力。
- 复用现有登录状态，不输入或保存账号凭证。
- 使用 Accessibility 标签，不依赖固定屏幕坐标。
- 不点击发票、规则、授权、购买、订阅或支付控件。
- 点击后必须验证“今日已领”，验证失败不会盲目重试。
- WorkBuddy UI 变化时安全停止。

当前证据来自 WorkBuddy macOS v5.3.3：Bundle identifier 为
`com.workbuddy.workbuddy`，加油站文本为 `Buddy加油站·5期 今日可领 100 积分`，
已领取状态为 `今日已领`。

这是非官方开源 Skill，与腾讯不存在隶属或背书关系。

## Skill 结构

```text
skills/workbuddy-daily-checkin/
├── SKILL.md
└── agents/
    └── openai.yaml
```

## License

MIT © 2026 Zoey Liew
