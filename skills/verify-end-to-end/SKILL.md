---
name: verify-end-to-end
description: Before declaring any feature, pipeline, or deployment "done", trace the entire flow from user trigger to final outcome and verify each external dependency. Use when finishing setup work, deployments, integrations, or anything where a missing account/credential/endpoint could silently break the chain. Auto-trigger on phrases like "done", "ready", "deployed", "shipped", "finished setting up".
---

# Verify End-to-End

## Overview
A feature is not "done" when the code runs. It's done when a real user can complete the full happy path from trigger to outcome. The most common silent failure is a missing external dependency (account, credential, webhook target, payout method, DNS record) that nobody verified because the code compiled.

This skill catches that gap.

## When to Use
- About to tell the user something is "ready" or "shipped"
- Finished a multi-step setup (cron, pipeline, integration)
- Just deployed code to a new environment
- Built something that depends on external services (payments, auth, email, APIs)
- Anything involving money, notifications, or third-party platforms

## The Process

### Step 1: Identify the Real End State

Ask: "What concrete outcome does the user actually want?"

Not: "the script runs without error"
But: "money lands in user's bank account" or "PR is merged and bounty is paid"

Write the end state in one sentence. If you can't, stop and ask the user.

### Step 2: Trace Every Hop

List every step from trigger to outcome, including external dependencies:

```
[Trigger] -> [Step 1] -> [Step 2] -> ... -> [Step N] -> [End state]
              |             |                  |
          [Dep A]      [Dep B]            [Dep C]
```

For each step, name:
- What code runs
- What external system/account/credential it needs
- What it produces

### Step 3: Verify Each External Dependency

For each `[Dep X]`, ask:
1. Does the account/credential exist?
2. Is it configured correctly (permissions, scopes, payout method)?
3. Has it been tested with a real call (not a mock)?
4. Where is it stored, and can the running process actually read it?

Mark each: verified, assumed, or missing

### Step 4: Identify the Weakest Link

Find the first assumed or missing item in the chain. That's where the pipeline silently breaks. Surface it to the user before declaring done.

### Step 5: Report Honestly

Use this format:

```
End state: <one sentence>

Verified end-to-end: yes / partial / not yet

Chain:
[Step 1] verified — <evidence>
[Step 2] verified — <evidence>
[Step 3] assumed — <what's assumed but not tested>
[Step 4] missing — <what's missing>

Blocker: <what the user must do before this is real>
```

## Anti-patterns to Avoid

- "The cron is installed" — but did a real run produce the expected output in the database?
- "The bot is configured" — but does it actually send a message when triggered?
- "The patch was generated" — but does `git apply` succeed?
- "The pipeline is ready" — but is there an account to receive the payout?
- "The deploy succeeded" — but does the production URL return 200?

A green CI is not end-to-end verification. A successful `--dry-run` is not end-to-end. An "exit code 0" is not end-to-end.

## Key Questions

Before you say "done":
1. Who is the user, and what do they actually want?
2. What's the first step that depends on an account I have not personally seen exist?
3. What happens to silently-suppressed errors in this flow?
4. If a stranger ran this tomorrow with fresh credentials, where would it fail first?
5. Have I tested with real data or only with assumptions?

## Verification Checklist

- [ ] Identified the real end state (not just "code runs")
- [ ] Traced every step from trigger to outcome
- [ ] Listed all external dependencies (accounts, credentials, endpoints)
- [ ] Verified each dependency exists and is configured
- [ ] Tested at least one full pass with real data
- [ ] Reported any assumed or missing items honestly to the user

If any box is unchecked, the work is not done.
