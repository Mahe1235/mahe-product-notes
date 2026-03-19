# 🧠 Second Brain — Three-Skill Architecture

> **Type**: Design Note
> **Created**: 2026-03-07
> **Last Updated**: 2026-03-07
> **Status**: in-progress (2 of 3 skills built)
> **Purpose**: Blueprint for the full PM knowledge system built on top of the Obsidian vault

---

## The Core Problem This Solves

Reading without reflection is just filing. Reflection without synthesis is just journaling.
The goal is a system where **each article you read compounds into a growing body of your own thinking** — not just a searchable archive of other people's ideas.

---

## The Three-Skill Pipeline

```
[pm-content-analyzer]  →  [pm-reflector]  →  [pm-synthesizer]
      "capture"               "process"            "connect"
      ✅ BUILT                 ✅ BUILT              🔲 TO BUILD

   Fetch & analyze         Socratic dialogue      Pattern recognition
   Save structured         Enrich with your       across reflected notes
   note to vault           perspective            Build synthesis notes
   Status: draft           Status: reflected      Status: synthesized
```

Each skill has one job. The **note status field** is the thread that connects all three.

---

## Note Status State Machine

```
draft  ──→  reflected  ──→  synthesized
  ↑              ↑                ↑
Set by        Set by          Set by
analyzer     reflector       synthesizer
on save      on complete     on complete
```

| Status | Meaning | Set By |
|--------|---------|--------|
| `draft` | Analyzed and saved, not yet reflected upon | pm-content-analyzer |
| `reflected` | Dialogue complete, your perspective woven in | pm-reflector |
| `synthesized` | Incorporated into a cross-note synthesis | pm-synthesizer |

**Rule**: The synthesizer only operates on `reflected` notes. Raw drafts don't feed into synthesis — your perspective is what makes synthesis meaningful.

---

## Skill 1 — pm-content-analyzer ✅ Built

**Trigger**: URL / transcript / video dropped with intent to learn
**Input**: Any PM-relevant content
**Output**: Structured Markdown note saved to `PM-Summaries/` + atomic Zettelkasten notes

**Key behaviors:**
- Duplicate detection (URL + Author/Speaker + concept-level dedup)
- Cross-article bidirectional linking via concept index
- Global sequential Zettelkasten IDs (PM001, PM002…) across all articles
- Sets `status: draft` on every saved note
- Nudges user to reflect if 2+ draft notes are pending

---

## Skill 2 — pm-reflector ✅ Built

**Trigger**: "reflect on [title]", "let's reflect", "reflect on my latest note"
**Input**: A `draft` note from the vault
**Output**: Summary note enriched with reflection + Zettelkasten annotations + action item updates

### Design Decisions (resolved)

| Decision | Resolution |
|---|---|
| Dialogue depth | **Adaptive** — starts with 2-3 questions, user can go deeper or exit early |
| Reflection format | **Claude writes polished reflection in user's voice** — always shown as draft for approval before saving |
| Write-back scope | **All three**: summary note reflection, Zettelkasten personal annotations, action item updates |
| Recap on open | **Always** — 2-3 sentence recap before first question |
| Draft approval | **Always show draft** — user reviews and approves before any vault writes |
| Cross-note patterns | **Yes** — surfaces evolving opinions when concepts overlap with past reflections |

### Dialogue Flow

**Phase 1 — Recap + Opening Probe** (always)
- 2-3 sentence recap of article's core argument
- One sharp question from the taxonomy (Connection > Tension > Application > Resonance)

**Phase 2 — Adaptive Follow-up** (1-2 rounds)
- Engages with substance, follows thread or pivots based on answer richness
- Surfaces cross-note patterns when concepts overlap with past reflections

**Phase 3 — Exit Ramp**
- After 2-3 exchanges: "Should I draft your reflection?"
- User can go deeper (gap analysis, assumption challenges) or proceed to drafting

### Write-Back Targets

| Target | What changes |
|---|---|
| Summary note `💬 My Reflection` | Placeholder → polished reflection (2-4 paragraphs in user's voice) |
| Summary note frontmatter | `status: draft` → `status: reflected` |
| Summary note Action Items | Revise/add/remove; new items get `[user]` tag |
| Zettelkasten notes | `💬 Personal Note` field appended to concepts user discussed |
| Concept Index | Status dashboard updated |
| Voice Profile | Observations appended after each reflection |

### Voice Profile System

A new file at `_index/voice-profile.md` accumulates observations about the user's writing
style across reflections. Five sections: tone & style, characteristic phrases, recurring
themes, opinion patterns, vocabulary preferences.

**Voice maturity ladder:**
- **1st-2nd reflection**: Heavy reliance on exact user phrases, minimal synthesis
- **3rd-5th**: Blend user phrases with growing synthesis confidence
- **6th+**: Full voice synthesis — Claude generates paragraphs that sound like the user

---

## Skill 3 — pm-synthesizer 🔲 Not yet built

**Trigger**: "synthesize [theme]", or when enough reflected notes share a concept
**Input**: All `reflected` notes (optionally filtered by tag or concept)
**Output**: A new synthesis note connecting ideas across sources

### What it will do:
- Read across reflected notes for recurring concepts (uses Emerging Themes from concept index)
- Identify where thinking has **evolved** across articles (not just what appeared twice)
- Flag **contradictions** between reflected notes
- Surface user's patterns: e.g. "In 6 reflections, you consistently connect discovery
  frameworks back to stakeholder alignment"
- Generate a synthesis note with `status: synthesized`, linked back to all source notes

### Natural trigger point:
Build after **5+ reflected notes** and 2-3 populated Emerging Themes in the concept index.

---

## The Concept Index as Connective Tissue

The `_index/concept-index.md` file is what makes all three skills work together:

- **Analyzer** writes to it (new concepts, new sources)
- **Reflector** updates it (status transitions, reflected count)
- **Synthesizer** reads from it (Emerging Themes section drives synthesis topics)

Without the index, each skill works in isolation. With it, the system compounds.

---

## Vault Structure

```
Mahe-Product-Notes/                          (Obsidian vault root)
├── PM-Summaries/                       (one summary per article/podcast/video)
│   └── 2026-03-07 - Article Title.md
├── Zettelkasten/                       (atomic concept notes, globally numbered)
│   ├── PM001 - Forest Time.md
│   └── ...
├── _index/
│   ├── concept-index.md                (source registry, concept map, tag index, status dashboard)
│   └── voice-profile.md               (NEW — accumulated voice observations from reflections)
├── _design/                            (architecture docs and skill source files)
│   ├── second-brain-architecture.md    (this file)
│   ├── pm-content-analyzer/            (skill 1 source)
│   └── pm-reflector/                   (skill 2 source)
└── _skills/                            (local copies of skill files + templates)
```

---

## Remaining Open Design Decisions

- [ ] **Synthesis frequency**: On-demand only, or should the synthesizer proactively suggest when themes are ripe?
- [ ] **Cross-vault linking**: If multiple Obsidian vaults exist, should the index support cross-vault references?
- [ ] **Blog pipeline**: How does a synthesis note become a publishable blog post?

### Resolved Decisions

- [x] **Reflector dialogue depth**: Adaptive — starts light (2-3 questions), user can go deeper
- [x] **Reflection output format**: Claude writes polished reflection in user's voice, shown as draft for approval
- [x] **Reflector write-back scope**: All three (summary, zettelkasten annotations, action items)
- [x] **Your input persistence**: Reflections stay in summary notes; opinions propagate to Zettelkasten via `💬 Personal Note` annotations
- [x] **Voice calibration**: Voice profile file at `_index/voice-profile.md` grows over time; maturity ladder from phrase-heavy to full synthesis

---

*This note is a living document — update as the system evolves.*
