---
id: PM009
title: "User State Thresholds and Cohort Decay"
sources:
  - "[[2026-03-07 - The Adjacent User Theory]]"
tags:
  - zettelkasten
  - growth
  - metrics
  - retention
  - cohort-analysis
created: 2026-03-07
---

# User State Thresholds and Cohort Decay

**Definition**: Every product can be modeled as concentric circles of user states (Visitor → Signed Up → Activated → Casual → Core → Power). Adjacent users live at the boundaries of these circles. Cohort decay — the pattern where conversion metrics at these thresholds decline from cohort to cohort over time — is the quantitative signal that adjacent users are struggling.

**Key Points**:
- Each threshold has a quantitative conversion metric (signup rate, activation rate, free-to-paid, etc.) that you can track on a cohorted basis
- At sufficient volume, you'll see decay in virtually every conversion metric as you reach beyond your initial audience
- Decay accelerates when investing in new acquisition channels (especially paid) — they bring lower-intent or less-aware users
- Cohort decay is not a failure; it's the natural consequence of growth and the signal to start adjacent user work
- Different thresholds may have different adjacent user segments with entirely different barriers

**Example**: At Instagram, users who gained 10+ followers in their first 7 days had over 65% chance of activation — users just below that were the adjacent users at the activation boundary. At Slack, users active 3 out of 7 days had a roughly 50/50 chance of churning or retaining. Across freemium SaaS, free-to-paid conversion commonly declines cohort over cohort.

**Related**:
- [[PM007 - Adjacent User Theory]] — the framework these metrics validate
- [[PM010 - Sequencing Adjacent Users]] — choosing which threshold to focus on
- [[PM012 - Dynamic Personas over Static Personas]] — cohort decay triggers persona updates

**Action Item**: Pull your key conversion metrics on a cohorted basis for the past 6–12 months. If you see persistent decline at any threshold, that's your starting point. Dig into which user attributes are shifting across cohorts.
