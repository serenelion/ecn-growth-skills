---
name: setup-ambassador-program
description: Configure or review an Earth Care Network workspace's affiliate/ambassador program — commission, payouts, attribution window, tracking. Use when someone wants to set up referral incentives, check their current terms, or adjust commission and payout settings.
---

# Set up an ambassador program

These are payment terms, not settings. Real people will be paid under whatever
you write, so read the current terms back before changing them and get the
number confirmed in the person's own words.

## Check what exists first

`get_affiliate_setup` — current enrollment paths and commission summary. If a
program already exists, show its terms before proposing anything. A partner may
already be relying on them; silently overwriting a live commission rate is the
one unrecoverable mistake in this skill.

## Configure

`configure_affiliate_program` creates or updates the program:

- `name`, `landing_url` — what partners see when they enroll.
- `commission_percent`, `lifetime_commission` — the payout terms. Confirm both
  the percentage and whether it is one-time or lifetime before writing.
- `days_before_referrals_expire` — the attribution window.
- `minimum_payout_cents`, `payout_methods` (paypal / wire / crypto / venmo).
- `referral_query_param`, `block_self_referrals` — tracking hygiene.
- `program_id` — pass it when updating, so you do not create a second program
  alongside the live one. `business_slug` targets a specific workspace the
  account owns.

## Bringing ambassadors in

This skill sets the terms. Recruiting into them is a different job:

- `join_affiliate_program` — enrol the current member.
- `refer_business` and `refer_business_with_icp_and_leads` — nominate a
  business, as a draft.
- `create_invite_draft` → review → `send_invite_draft`.

Anything that reaches a real partner is an explicit, reviewed step. Never
automatic.
