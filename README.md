# WorkBuddy Daily Check-in Skill

> Let your agent safely claim the Tencent WorkBuddy daily reward. The agent
> decides when to run; the skill only defines how to perform one check-in.

[简体中文](README.zh-CN.md) · [Security](SECURITY.md) ·
[Contributing](CONTRIBUTING.md)

![macOS](https://img.shields.io/badge/macOS-WorkBuddy-black)
![Skill](https://img.shields.io/badge/Agent-Skill-6D5DFB)
![License](https://img.shields.io/badge/license-MIT-blue)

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
mkdir -p ~/.agents/skills
cp -R skills/workbuddy-daily-checkin ~/.agents/skills/
```

The first command creates the standard personal Skill directory. The second
copies only the self-contained Skill; it does not install a background app or
create a schedule.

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
