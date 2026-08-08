---
name: draft-outreach
description: Turn Earth Care Network buying signals and prospects into drafted outreach, and walk the two-gate approval that publishes it. Use when someone wants outreach written, wants to review what is waiting for approval, or says to send something.
---

# Draft outreach

Everything here is draft-first. Your job ends at a message the person has read
and agreed to — not at a message that went out.

## Find who to reach

- `discover_prospects` — scored prospects for the workspace's confirmed ICP.
  Metered; say so before a large run. Needs a confirmed ICP; if it returns
  `onboarding_required`, finish the Growth Plan's `icp` module first.
- `list_buying_signals` / `scan_buying_signals` — live intent, scored 0-100.
  Start at `min_score` 70+.
- `find_b2b_intent_signals`, `find_hiring_market` — funding, hiring and news
  triggers, with proof URLs.

## Write the draft

- `draft_signal_reply` — a platform-appropriate reply to one signal.
- `draft_x_reply` — a public X reply, queued for approval, never posted.
- `draft_gtm_emails` — emails across ranked leads.
- `compose_email` — one message.
- `suggest_outreach_plan` — a sequence when one signal deserves several touches.

Every one of these lands as `seeded`. Seeded means nothing has been sent and
nothing can be sent. Say what you drafted; never say you contacted anyone.

## The two gates

This is the part people get wrong, so be explicit about it out loud:

1. `list_outreach_drafts` — the queue. Read it back before proposing anything.
2. `approve_outreach_draft` with `draft_id` (and `edited_body` if they want a
   change) — moves it to `approved`. **This does not send.** Approve ≠ Publish.
3. The same tool with `send: true` — this is the one that posts or emails.

Only reach for gate 3 when the person tells you to send it, in those words. A
warm "looks good" on a draft is approval of the words, not permission to
publish. If you are unsure, ask and wait — an unsent message costs nothing, and
a sent one cannot be recalled.

Signal replies stay draft-only on every channel regardless of what you pass.

## Honesty rules

Ground the message in what the signal actually says. "This post mentions they
are hiring two salespeople" is evidence; "they need a CRM" is your invention.
The person reading your draft may send it to a real customer, so anything you
made up becomes something they said.

Track follow-ups with `create_task` so nothing drops.
