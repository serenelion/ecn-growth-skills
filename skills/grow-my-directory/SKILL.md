---
name: grow-my-directory
description: Explore the Earth Care Network directory and refer businesses into it. Use when someone wants to find regenerative businesses or partners, read a business's AI-ready context, or invite a business to claim its profile.
---

# Grow my directory

The directory is a public graph of regenerative enterprises. Reading it is free
of consequence; adding to it puts a real business's name in public, so the
adding half is always reviewed.

## Explore

1. `search_directory` — keywords to verified businesses (slug, name, city,
   website).
2. `get_business_profile` — the public profile for one slug.
3. `get_business_context` — the compiled, AI-ready Context Pack: offers and
   wants, taxonomy, FAQ, provenance. This is what another AI would read to
   understand them.
4. `get_ecosystem_network` — a business's partner graph (nodes and edges).

Summarize as a short ranked list with why each one fits. Three explained
results beat twenty rows.

## Refer a business in

- `refer_business` — nominate a business as an ambassador. Attribution goes to
  the referring workspace.
- `refer_business_with_icp_and_leads` — the one-shot version: from a website
  plus the owner's name and email, it nominates the business, infers its ICP,
  finds its top buyers, and drafts a claim invite. Everything it returns is a
  **draft**, including the email.

Then, and only then:

- `create_invite_draft` → show it → `send_invite_draft` after they say to send.
- `invite_owner_to_claim` — invite the owner to claim the profile.

Never send an invite the person has not read. A claim invite arrives in a
stranger's inbox with your user's name on it.

## Enrol as an ambassador

`join_affiliate_program` enrols the current member so they can share a referral
link and earn commission. `get_affiliate_setup` shows the terms first — read
them back before enrolling anyone.
