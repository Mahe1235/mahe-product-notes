---
title: "The Adjacent User Theory"
date: 2026-03-07
source: "https://andrewchen.com/the-adjacent-user-theory/"
content_type: article
tags:
  - pm-notes
  - growth
  - adjacent-users
  - retention
  - product-strategy
  - user-segmentation
status: reviewed
---

# The Adjacent User Theory

> **Source**: [Andrew Chen / Bangaly Kaba (Guest Post)](https://andrewchen.com/the-adjacent-user-theory/)
> **Date Analyzed**: 2026-03-07
> **Content Type**: article

---

## 📋 Executive Summary

**Main Topic**: The Adjacent User Theory is a growth framework for identifying and solving for users who are aware of your product and show intent, but face barriers that prevent them from becoming engaged — and systematically unlocking them is how products move from linear to exponential growth.

**Key Points**:
- Adjacent Users sit at the edges of your product's user states (visitor → signed up → activated → core → power) — they have intent but face adoption barriers that keep them from crossing the next threshold
- Your current retention curve doesn't represent the true potential of your product-market fit; adjacent users represent the gap between actual and potential PMF
- Traditional personas are too static, too broad, and describe current users rather than your *next* users — Adjacent User definitions should evolve every 3–6 months
- Product teams are gravitationally pulled toward power users (they *are* power users), which blinds them to the struggles of adjacent users
- Solving for adjacent users compounds over time — unlocking one segment brings new users via word-of-mouth who become the next adjacent segment
- Sequencing matters: pick adjacent users who differ on only one or two attributes, solve in-house problems first, and align with strategic direction

**Summary**:
Bangaly Kaba, drawing on his experience reigniting Instagram's growth from 400M to 1B+ users, introduces Adjacent User Theory as a systematic approach to sustained growth. The core insight is that beyond your current engaged users, there are groups who show intent but fail to convert — and their struggles change over time as the product and audience evolve. Rather than chasing entirely new markets (home runs), disciplined sequential execution on adjacent users fulfills the true potential of existing PMF while compounding into future growth. The methodology involves mapping user states, identifying where cohort decay signals adjacent user struggles, building deep empathy through four techniques (be, watch, talk to, visit the adjacent user), and carefully sequencing which segments to solve for next. This framework directly challenges the static persona approach and demands that teams continuously cross the cognitive threshold of seeing the product through adjacent users' eyes.

**Action Items**:
- [ ] Map your product's user states and identify the conversion metrics at each threshold — look for cohort decay as the signal of adjacent user friction
- [ ] Define your current successful user profile across 8–10 attributes, then hypothesize adjacent users by varying one or two attributes at a time
- [ ] Replace static personas with a dynamic Adjacent User definition that your team revisits every quarter
- [ ] Schedule a dogfooding session where your team experiences the product as the hypothesized adjacent user (different device, network, language, empty state)
- [ ] Run user research specifically recruiting adjacent users (those who signed up but didn't activate, or activated but didn't retain)

---

## 🗺️ Concept Map

```
PM007 (Adjacent User Theory — core framework)
  → PM008 (Power User Gravity — why teams miss adjacent users)
  → PM009 (User State Thresholds & Cohort Decay — where they live, how to detect them)
  → PM011 (Building Empathy — how to understand them)

PM008 (Power User Gravity)
  → PM011 (Building Empathy — the antidote)
  → PM002 (Fog of War — same blindness, different domain) [cross-article]

PM009 (User State Thresholds & Cohort Decay)
  → PM010 (Sequencing — choosing which threshold to focus on)
  → PM012 (Dynamic Personas — decay triggers persona updates)

PM010 (Sequencing Adjacent Users)
  → PM007 (operationalizes the theory)
  → PM006 (High-Leverage Shaping — parallel prioritization concept) [cross-article]
```

---

## 🗃️ Zettelkasten Notes

This article produced 6 atomic notes, stored in the `Zettelkasten/` folder:

| ID | Concept | Link |
|---|---|---|
| PM007 | Adjacent User Theory | [[PM007 - Adjacent User Theory]] |
| PM008 | Power User Gravity | [[PM008 - Power User Gravity]] |
| PM009 | User State Thresholds & Cohort Decay | [[PM009 - User State Thresholds and Cohort Decay]] |
| PM010 | Sequencing Adjacent Users | [[PM010 - Sequencing Adjacent Users]] |
| PM011 | Building Empathy with Adjacent Users | [[PM011 - Building Empathy with Adjacent Users]] |
| PM012 | Dynamic Personas over Static Personas | [[PM012 - Dynamic Personas over Static Personas]] |

**Cross-article connections**: PM008 (Power User Gravity) ↔ PM002 (Fog of War) describe the same blindness in different domains. PM011 (Building Empathy) ↔ PM004 (Structured Reflection) are parallel methodologies. PM010 (Sequencing) ↔ PM006 (High-Leverage Shaping) both address the outsized impact of strategic prioritization.

---

## ⚖️ Critical Evaluation

### Challenges & Limitations
- The framework assumes you have enough scale and data volume to observe cohort decay — early-stage products with small user bases may struggle to get statistically significant signals
- Building simulation tools like Facebook's "Air Traffic Control" requires significant engineering investment that most companies can't afford
- There's a tension between this framework and founder-led vision: some of the best products were built by ignoring adjacent users and doubling down on a core audience (e.g., early-stage Superhuman's deliberate focus on power users)
- The article draws primarily from consumer and PLG examples (Instagram, Slack, Instacart) — the methodology needs adaptation for sales-led B2B where users don't self-serve through a funnel in the same way

### Context Sensitivity
| Context | How It Applies |
|---|---|
| B2B | Adjacent users often exist at the team/org level, not just individual level. Focus on expansion within accounts (new roles, departments) as the "adjacent" dimension. Free-to-paid cohort decay is the clearest signal |
| B2C | Directly applicable — the Instagram and Instacart examples are canonical. Demographic, geographic, and device vectors are typically the most actionable expansion dimensions |
| Early-stage | Use cautiously — premature adjacent user work can distract from finding initial PMF. Apply only once you have healthy retention in a core segment and are seeing signs of saturation |
| Enterprise/Mature | Extremely valuable — cohort decay is almost always present. The bigger risk is organizational: enterprise teams may resist reorienting away from their existing power-user roadmaps |

### Suggested Metrics
- Cohort-over-cohort conversion rates at each user state threshold (the primary signal metric)
- Adjacent user segment activation rate before vs. after targeted intervention
- Retention curve delta: compare retention curves of the targeted adjacent user segment across quarters to measure whether interventions are closing the gap to the "true PMF" curve
- Percentage of roadmap items dedicated to adjacent user problems vs. power user requests

---

## 🎯 Key Takeaways & Action Plan

**Main Insights**:
- **Your current retention doesn't represent the true potential of your product-market fit — adjacent users are the gap, and systematically solving for them is how you unlock exponential growth on top of existing PMF** ← most important
- Product teams are gravitationally pulled toward power users because they *are* power users — you have to intentionally cross a cognitive threshold to see the adjacent user's experience
- Static personas are the wrong tool for growth; you need dynamic, usage-based adjacent user definitions that evolve every 3–6 months
- Sequencing discipline matters more than ambition: solve for users who differ on one or two attributes and are already showing up in your funnel before chasing entirely new markets
- Cohort decay is the quantitative signal that adjacent users exist and need attention — treat key flows as ongoing programs, not one-off projects

**Prioritized Action Steps** (highest impact first):
1. [ ] Pull cohort-over-cohort conversion data for your 3–4 key user state thresholds and identify where the steepest decay is happening
2. [ ] Profile your successful users across 8–10 attributes and hypothesize 3–5 adjacent user segments by varying one attribute at a time
3. [ ] Run a "Be the Adjacent User" dogfooding sprint: have the team use the product on low-end devices, in empty states, or with a new account in a different locale
4. [ ] Recruit 10 adjacent users (signed up but didn't activate, or activated but didn't retain) for interviews to validate your hypotheses and build empathy
5. [ ] Create a living "Adjacent User Landscape" document, present it in your next planning cycle, and commit to reviewing it quarterly

---
*Note generated by PM Content Analyzer skill*
