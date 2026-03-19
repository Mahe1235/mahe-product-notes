# PM Second Brain — Project One-Pager

## What This Is

A three-skill pipeline that turns product management content (articles, podcasts, YouTube videos) into a structured, interconnected knowledge graph inside an Obsidian vault — and eventually into blog posts. The system is designed so that reading PM content is never a passive activity; every piece gets analyzed, reflected upon, and woven into a growing body of personal PM knowledge.

## The Three Skills

### 1. `pm-content-analyzer` ✅ Built
**Trigger**: Drop a URL, paste a transcript, or say "analyze this."
**What it does**: Fetches content, runs a multi-method analysis (Cornell, Zettelkasten, Feynman, Pyramid Principle, Progressive Summarization), and writes structured notes directly into the vault.
**Outputs**:
- A **summary note** in `PM-Summaries/` with executive summary, concept map, critical evaluation, and action items
- **Atomic Zettelkasten notes** in `Zettelkasten/` (e.g., `PM013 - Jobs To Be Done.md`) — one per key concept, globally numbered, deduplicated, and cross-linked across articles
- Updates to the **concept index** (`_index/concept-index.md`) tracking sources, concepts, tags, and emerging themes

**Status on save**: `draft` (always).

### 2. `pm-reflector` ✅ Built
**Trigger**: "Reflect on [title]", "let's reflect", or picking a draft note.
**What it does**: Runs an adaptive Socratic dialogue on a `draft` note — recaps the article, asks probing questions, challenges assumptions, surfaces cross-note patterns, and writes a polished reflection in the user's voice.
**Outputs**:
- Updates the `💬 My Reflection` section in the summary note (polished, in user's voice)
- **Zettelkasten annotations** — `💬 Personal Note` appended to concepts discussed during dialogue
- **Action item updates** — revises/adds/removes items based on dialogue (`[user]` vs `[claude]` tags)
- Updates the **voice profile** (`_index/voice-profile.md`) with style observations

**Key design features**:
- Adaptive dialogue: starts with 2-3 questions, user can go deeper or exit early
- Always shows draft for approval before saving anything
- Voice calibration: gets better at writing in the user's voice with each reflection
- Cross-note awareness: surfaces evolving opinions when concepts overlap past reflections

**Status on completion**: Changes note from `draft` → `reflected`.

### 3. `pm-synthesizer` 🔲 Not yet built
**Trigger**: "Synthesize [theme]" or when enough reflected notes share a concept.
**What it does**: Looks across multiple `reflected` notes that share overlapping concepts, identifies patterns and contradictions, and produces a cross-note synthesis — the raw material for a blog post.
**Output**: A synthesis note or blog draft connecting ideas across sources.
**Status on completion**: Marks constituent notes as `synthesized`.

## How They Interact

```
Article / Podcast / Video
        │
        ▼
┌─────────────────────┐
│  pm-content-analyzer │  → Summary note (draft) + Zettelkasten notes + Index updates
└─────────┬───────────┘
          │  "reflect on [title]"
          ▼
┌─────────────────────┐
│    pm-reflector      │  → Reflection + Zettelkasten annotations + Action updates
│                      │    + Voice profile update, status → reflected
└─────────┬───────────┘
          │  "synthesize [theme]"
          ▼
┌─────────────────────┐
│    pm-synthesizer    │  → Cross-note synthesis → Blog draft, status → synthesized
└─────────────────────┘
```

## Note Lifecycle

| Status | Meaning | Set By |
|---|---|---|
| `draft` | Analyzed and saved, not yet personal | pm-content-analyzer |
| `reflected` | Socratic dialogue done, user's voice woven in | pm-reflector |
| `synthesized` | Incorporated into a cross-note synthesis | pm-synthesizer |

## Vault Structure

```
Product-Notes/                          (Obsidian vault root)
├── PM-Summaries/                       (one summary per article/podcast/video)
│   └── 2026-03-07 - Article Title.md
├── Zettelkasten/                       (atomic concept notes, globally numbered)
│   ├── PM001 - Forest Time.md
│   ├── PM002 - Fog of War.md
│   └── ...
├── _index/
│   ├── concept-index.md                (source registry, concept map, tag index, status dashboard)
│   └── voice-profile.md               (accumulated voice observations from reflections)
├── _design/                            (architecture docs, skill source files, one-pager)
│   ├── second-brain-architecture.md
│   ├── PM-Second-Brain-One-Pager.md    (this file)
│   ├── pm-content-analyzer/            (skill 1 source)
│   └── pm-reflector/                   (skill 2 source)
└── _skills/                            (local copies of skill files + templates)
```

**Vault path**: `C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes`

## Key Design Decisions

- **Zettelkasten notes are separate files**, not inline sections — they're the real knowledge graph nodes, reusable across articles.
- **Global sequential IDs** (PM001, PM002…) span all articles. Before creating notes, the skill scans the Zettelkasten folder to find the next available ID and prevent duplicates.
- **Duplicate detection** works at two levels: summary notes (URL/title match in concept index) and Zettelkasten notes (concept already exists → update, don't recreate).
- **Cross-article linking is bidirectional** — when a new note links to an old one, the old note gets updated too.
- **Action items carry `[claude]` and `[user]` tags** to distinguish AI-suggested actions from user-generated ones (the reflector adds `[user]` items).
- **The concept index is the single source of truth** for what's in the vault — sources, concepts, tags, emerging themes, and note statuses.
- **Voice profile accumulates over time** — the reflector builds a compact style profile at `_index/voice-profile.md` to improve voice matching across reflections.
- **Reflections are always shown as drafts** before saving — the user approves or edits before any vault writes happen.
- **Zettelkasten annotations are append-only** — the reflector adds `💬 Personal Note` fields but never modifies existing concept content.

## What's Working / What's Next

| Done | To Do |
|---|---|
| Analysis framework (Cornell + Zettelkasten + Feynman + Pyramid + Progressive Summarization) | Build `pm-synthesizer` skill |
| Content ingestion (URLs, transcripts, YouTube, PDFs) | Blog pipeline (synthesis → publishable post) |
| Atomic Zettelkasten notes with global IDs | Dataview queries for surfacing draft backlog |
| Concept index with auto-updating tables | MOC (Map of Content) pages for major themes |
| Cross-article bidirectional linking | Maturity tagging (seedling → evergreen) |
| Draft queue nudge (warns if 2+ unreviewed drafts) | |
| **Adaptive Socratic reflection dialogue** | |
| **Polished reflection in user's voice with draft approval** | |
| **Zettelkasten personal annotations from reflections** | |
| **Action item updates (add/revise/remove) from dialogue** | |
| **Voice profile system with maturity ladder** | |
| **Cross-note awareness (evolving opinions across articles)** | |
| **Quick reflect mode for fast takes** | |
| Tested on first article ("A Key Ritual: Forest Time") | |
