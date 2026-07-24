# WorkBuddy Daily Check-in Skill

> Let your agent safely claim the Tencent WorkBuddy daily reward. The agent
> decides when to run; the skill only defines how to perform one check-in.

[简体中文](README.zh-CN.md) · [Security](SECURITY.md) ·
[Contributing](CONTRIBUTING.md)

![macOS](https://img.shields.io/badge/macOS-WorkBuddy-black)
![Skill](https://img.shields.io/badge/Agent-Skill-6D5DFB)
![License](https://img.shields.io/badge/license-MIT-blue)

## Who it is for

- Tencent WorkBuddy users on macOS who are already signed in.
- People using Codex or another local agent with Computer Use who want one
  repeatable instruction for the daily reward.
- Users who prefer a narrow, inspectable workflow over a background helper,
  stored credentials, or blind coordinate clicks.

It is not a login bot, CAPTCHA solver, Windows automation, or general-purpose
WorkBuddy clicker. If the app is signed out or the reward UI is unfamiliar, the
Skill stops and hands control back to you.

## What one request does

Ask your agent once and it will inspect today's state, claim only a narrowly
matched daily-reward control when needed, and verify the claimed state. You can
invoke it manually or let your own automation call it on a schedule.

## Why a Skill

The workflow belongs in a reusable Skill; scheduling belongs to each user's
agent or automation environment. This separation avoids imposing a fixed time
and keeps the package free of background apps, LaunchAgents, credentials, and
platform-specific installers.

The Skill instructs an agent to:

1. inspect the local WorkBuddy Accessibility UI;
2. detect whether today's reward was already claimed;
3. click only a narrowly matched claim button;
4. fetch fresh UI state and verify `今日已领`;
5. stop safely when the UI, login state, or labels are unfamiliar.

## Install

Clone the repository and copy the Skill folder:

```bash
git clone https://github.com/zoeyliew192/workbuddy-daily-checkin.git
mkdir -p ~/.agents/skills
cp -R workbuddy-daily-checkin/skills/workbuddy-daily-checkin ~/.agents/skills/
```

The first command downloads the public repository, the second creates the
standard personal Skill directory, and the third copies only the self-contained
Skill. It does not install a background app or create a schedule.

## Use

Invoke it explicitly:

```text
Use $workbuddy-daily-checkin to claim today's WorkBuddy reward.
```

Or ask naturally:

- “帮我领取今天的 WorkBuddy 积分。”
- “检查 WorkBuddy 今天是否已经签到。”
- “Claim my daily WorkBuddy reward.”

To run it on a recurring schedule, configure your own agent or automation to
invoke the Skill at the desired time. The Skill itself deliberately never
chooses or modifies that time.

## Safety

- Requires Tencent WorkBuddy on macOS and a local Computer Use capability.
- Reuses the existing signed-in WorkBuddy session; never enters credentials.
- Uses Accessibility labels, not fixed screen coordinates.
- Rejects unrelated claim, purchase, authorization, and payment controls.
- Verifies the claimed state after clicking and does not retry blindly.
- Stops if WorkBuddy changes its UI instead of guessing.

The workflow was observed on WorkBuddy macOS v5.3.3 with bundle identifier
`com.workbuddy.workbuddy`, station text `Buddy加油站·5期 今日可领 100 积分`,
and claimed state `今日已领`.

This is an unofficial open-source Skill and is not affiliated with or endorsed
by Tencent.

## Repository layout

```text
skills/workbuddy-daily-checkin/
├── SKILL.md
└── agents/
    └── openai.yaml
```

See [SECURITY.md](SECURITY.md) before reporting UI or authentication issues.

## License

MIT © 2026 Zoey Liew
