# ECN tool map, by job

## Contents
- Orientation
- Onboarding
- Growth Plan
- ICP and context
- Signals and prospects
- Outreach (draft-first)
- CRM
- Automation
- Approval boundaries

Tools are exposed by the `ecn` MCP server. Names below are the tool names; your
client may prefix them (e.g. `mcp__ecn__get_workspace_journey`).

## Orientation

| Tool | Use |
|---|---|
| `get_workspace_journey` | Current beat + what's done. **Call first, always.** |
| `get_workspace_summary` | Contacts, deals, tasks, listings — is the connector live? |
| `get_onboarding_status` | Step progress + whether the gift window is open |
| `get_wallet_balance` | Credits before a metered run |

## Onboarding

| Tool | Use |
|---|---|
| `update_life_context` | One door: `purpose`, `dream`, `challenges`, `season` |
| `create_first_enterprise` | Name + optional website; returns `already_onboarded` if one exists |
| `mark_onboarding_step` | `onboard_new_customer`, `setup_new_workspace` |

## Growth Plan

| Tool | Use |
|---|---|
| `get_growth_plan` | Plan, per-module state (`empty` / `drafted` / `confirmed`), `next_module`, `progress`. No metrics block — that is a different document |
| `update_content_plan` | Objective, pillars, cadence, baselines and targets. **This is the Content Plan, formerly called "growth plan"** — no tool named update_growth_plan has ever existed |
| `update_growth_plan_module` | Draft one module — see the shape table below |
| `confirm_growth_plan_module` | Human approval; returns `next_module`. Refuses a module with no content under it |

**Confirmation order** (all seven accepted by `confirm_growth_plan_module`):
`story → offer → icp → signals → prospects → moves → automation_plan`.

**Drafting is a smaller set, and the parameter differs.** There is no `value`
parameter; sending one writes nothing:

| Module | Parameter |
|---|---|
| `story`, `offer`, `icp` | `content` — a string |
| `targets` | `payload` — `{d30, d60, d90}` |
| `channel_bets`, `challenges`, `agentic_solutions` | `payload` — `{items: [...]}` |
| `signals`, `prospects`, `moves`, `automation_plan` | not draftable here — confirm only |

Pass `confirm: false` when revising a module that already has content: it lands a
reviewable draft without touching confirmed context or re-arming the lead hunt.

Confirming `automation_plan` computes its own recommendations from the
workspace's confirmed data and returns them.

## ICP and context

| Tool | Use |
|---|---|
| `update_gtm_icp` | The live ICP used by discovery |
| `get_business_context_private` | Workspace modules including private ICP |
| `get_business_context` | Public compiled pack for a slug |
| `update_business_context_section` | Patch one module |
| `get_gtm_status` | Profiles, lead counts, email activity |

## Signals and prospects

| Tool | Use | Notes |
|---|---|---|
| `create_signal_watchlist` | Arm monitoring | Check which platforms scan |
| `list_buying_signals` | Scored signals | Filter `min_score` 70+ first |
| `scan_buying_signals` | Run a watchlist now | Results land async |
| `find_b2b_intent_signals` | Funding / hiring / news | Carries proof URLs |
| `find_hiring_market` | Hiring as demand | |
| `discover_prospects` | Scored ICP-fit prospects | Metered; needs confirmed ICP |
| `find_prospects_crustdata` | Sales / recruiting / fundraising search | Metered |
| `enrich_contact_info` | Fill in a contact | Metered |

## Outreach (draft-first)

| Tool | Use |
|---|---|
| `draft_signal_reply` | Reply to one signal |
| `suggest_outreach_plan` | A sequence |
| `draft_gtm_emails` | Emails across ranked leads |
| `compose_email` | One message — **present for review** |
| `list_outreach_drafts` | Everything awaiting approval |
| `approve_outreach_draft` | The gate — see below |

**The two gates.** Nothing outbound leaves in one step:

1. `list_outreach_drafts` — read the queue. Every draft lands `seeded`.
2. `approve_outreach_draft` with `draft_id` — marks it `approved`. **This does
   not send.** Optionally pass `edited_body` first.
3. The same tool with `send: true` — this is the one that actually posts. Only
   call it when the person says to send, in those words.

Approve ≠ Publish. Signal replies are draft-only on every channel regardless.

## CRM

`list_contacts`, `create_contact`, `create_deal`, `list_deals`, `list_tasks`,
`create_task`.

## Automation

| Tool | Use |
|---|---|
| `create_workflow_from_template` | Instantiate as a **draft** |
| `list_workflow_steps` | Editable steps + `republish_needed` |
| `update_workflow_step` | Edit the draft |

Templates: `daily-lead-digest`, `signal-inbox-digest`, `daily-gtm-followups`,
`sales-inquiry-pipeline`, `sales-follow-up-3day`, `welcome-site-lead`,
`thank-new-customer`, plus recruiting, operations, and investor sets.

## Approval boundaries

These are human decisions. Draft and propose; never execute unprompted:

- `send_invite_draft`, `invite_owner_to_claim` — sending
- `approve_outreach_draft` with `send: true` — posting to a public channel
- `publish_funnel`, `publish_article` — publishing
- `enable_payments`, `add_checkout_block` — money
- Publishing any workflow — it starts acting on real contacts

Every AI action is metered transparently to the connected workspace. Say so
before a large discovery run.
