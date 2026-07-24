# Security

The Skill instructs an agent to interact only with the local WorkBuddy desktop
UI. It does not contain an executable, background service, scheduler,
credential store, network client, or analytics.

The workflow must not enter credentials, solve CAPTCHAs, dump a complete
Accessibility tree, or bypass authentication and access controls. It stops when
the UI is unfamiliar and verifies the claimed state after any click.

Avoid posting screenshots containing account information in public issues.
Report exploitable problems through a private GitHub Security Advisory.

This project is unofficial and is not affiliated with Tencent.
