---
name: journal-content-writing
description: Draft, review, and publish a grounded Earth Care Network journal article from approved enterprise strategy and research. Use when someone wants to write a journal post, revise one, or publish an approved article.
---

# Journal content writing

Read `journal_strategy`, `journal_research`, `brand_voice`, and
`list_articles`. If the research brief is absent or materially incomplete, stop
and use `journal-content-research`.

Call `draft_article` with the approved topic. Put the verified research brief
and source URLs in `notes` so the drafting truth guard receives them.

Review the returned title, dek, body, CTA, and provenance against:

- the actual reader question
- the enterprise's voice and claim constraints
- the research brief and sources
- overlap with existing articles
- one useful next action

Revise until the owner explicitly approves publication in so many words —
"publish it" or equivalent, not a passing "looks good" on a draft revision.
Call `publish_article` only after that explicit instruction, then return the
live permalink. Never invent people, quotes, results, numbers, or
capabilities.
