---
name: running-growth-experiments
description: Reviews an Earth Care Network Growth Plan and turns its recommendations into armed, running automations. Use when someone wants a growth-plan checkup, asks what is confirmed versus open, wants to know what to work on next, or wants to automate their sales follow-up.
---

# Running growth experiments

The Growth Plan is the living deliverable: **story → offer → icp → signals →
prospects → moves → automation_plan**. This skill audits it and closes the gaps.

## Audit

`get_growth_plan` returns `modules` — every one of the seven as
`empty | drafted | confirmed`, plus `pending_draft` (a revision is waiting on the
owner) and `confirmed_empty` (it was stamped before there were any words under
it). Alongside it, `next_module` and a `progress` count. Report plainly what the
map says. Do not describe an empty plan as a start — if `progress.modules_empty`
is 7, say it's empty.

`confirmed_empty` modules come first: a module confirmed with nothing under it is
the plan lying to its owner.

(There is no `metrics` block on this payload and there never was — the numbers
that exist are in `progress`. Content-cadence measurement lives on a different
document, the Content Plan, which you write with `update_content_plan`; its
measurement read is in-app only, so do not promise numbers you cannot fetch.)

## Close gaps in order

Modules compound — an `automation_plan` is only as good as the `icp` under it.
Work the earliest open one first.

- `update_growth_plan_module` — draft or revise. The parameter differs by module:
  **`content`** (a string) for `story`/`offer`/`icp`, **`payload`** for
  `targets`/`channel_bets`/`challenges`/`agentic_solutions`. `signals`,
  `prospects`, `moves`, and `automation_plan` are confirm-only. There is no
  `value` parameter — sending one writes nothing.
  Pass **`confirm: false`** whenever you are revising a module that already has
  content: it lands a reviewable draft and touches neither their confirmed
  context nor the lead hunt. Confirming the module later promotes that draft.
- `confirm_growth_plan_module` — after the owner approves it. Accepts all seven,
  and REFUSES any module with no content under it, naming what is missing.

If `icp` is thin, stop and use `refining-your-icp` rather than drafting a weak
one inline.

## Arm the automations

Confirming `automation_plan` returns 2-3 recommendations computed from that
business's own confirmed ICP, watchlists, and leads. **These are computed, not
authored — narrate what comes back, don't invent additions.**

`create_workflow_from_template` instantiates one as a **draft**. Templates
include `daily-lead-digest`, `signal-inbox-digest`, `daily-gtm-followups`,
`sales-inquiry-pipeline`, `sales-follow-up-3day`.

Say clearly: it is a draft, it does not run until they publish it, and nothing
sends without their approval. A person who believes automation is live when it
isn't will miss real leads.

Don't arm a template the plan didn't recommend. If they ask for one anyway,
that's their call — just say it isn't grounded in their data.

## Choosing what's next

When someone asks "what should I do?", answer from their data, not best
practice in general:

1. **No confirmed ICP** → that, before anything else.
2. **ICP confirmed, no watchlist** → arm monitoring; it compounds while they sleep.
3. **Signals arriving, none triaged** → triage; unread signals are worth nothing.
4. **Leads with no follow-up** → drafts; the pipeline leaks here.
5. **All of the above healthy** → then automate the repeated motion.

Name the one next action, not five. A person with five priorities has none.
