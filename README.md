# PM Second Brain

A three-skill pipeline for [Claude.ai](https://claude.ai) that turns product management content (articles, podcasts, YouTube videos) into a structured, interconnected knowledge graph inside this [Obsidian](https://obsidian.md) vault — and eventually into blog posts.

This repo **is** the Obsidian vault. Clone it, open it in Obsidian, and your notes sync everywhere via git.

## The Pipeline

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
│    pm-reflector      │  → Reflection in your voice + Zettelkasten annotations
│                      │    + Action updates + Voice profile, status → reflected
└─────────┬───────────┘
          │  "synthesize [theme]"
          ▼
┌─────────────────────┐
│    pm-synthesizer    │  → Cross-note synthesis → Blog draft (coming soon)
└─────────────────────┘
```

## Skills

| Skill | Status | What it does |
|---|---|---|
| `pm-content-analyzer` | ✅ Built | Multi-method analysis → summary note + Zettelkasten + concept index |
| `pm-reflector` | ✅ Built | Socratic dialogue → polished reflection in your voice |
| `pm-synthesizer` | 🔲 Planned | Cross-note synthesis → blog drafts |

## Setup on a New Machine

### 1. Clone the vault

```bash
git clone https://github.com/YOUR_USERNAME/mahe-product-notes.git Mahe-Product-Notes
```

### 2. Open in Obsidian

Open the cloned folder as a vault in Obsidian. The `.obsidian/` config is tracked, so your settings carry over.

### 3. Install skills in Claude.ai

```powershell
cd Mahe-Product-Notes
.\package.ps1        # Creates dist/pm-content-analyzer.zip and dist/pm-reflector.zip
```

Then in Claude.ai: **Customize → Skills → "+" → upload each .zip file**.

### 4. Configure vault path

Update the `Configuration` section in each skill's `SKILL.md` (under `_design/`) to match your local path, then re-package and re-upload the ZIPs.

### 5. Enable Filesystem MCP

In Claude.ai, enable the Filesystem MCP connector and allow access to your vault directory.

## Vault Structure

```
Mahe-Product-Notes/                    ← git repo root = Obsidian vault root
├── PM-Summaries/                 ← One summary per article/podcast/video
├── Zettelkasten/                 ← Atomic concept notes (PM001, PM002…)
├── _index/
│   ├── concept-index.md          ← Source registry, concept map, status dashboard
│   └── voice-profile.md         ← Accumulated voice observations (created by reflector)
├── _design/                      ← Skill source files + architecture docs
│   ├── pm-content-analyzer/
│   ├── pm-reflector/
│   ├── second-brain-architecture.md
│   └── PM-Second-Brain-One-Pager.md
├── .obsidian/                    ← Obsidian config (tracked, minus volatile files)
├── .gitignore
├── README.md                     ← This file
├── LICENSE
└── package.ps1                   ← Packages skills as ZIPs for Claude.ai
```

## Syncing Your Notes

After Claude adds new notes or you edit in Obsidian, commit and push:

```bash
git add .
git commit -m "Add notes on [article title]"
git push
```

On another machine, pull the latest:

```bash
git pull
```

**Tip**: Consider the [Obsidian Git plugin](https://github.com/denolehov/obsidian-git) for automatic commits on a schedule.

## Usage

### Analyze content
Drop a URL or paste content and say:
- "Analyze this article"
- "Summarize this for my vault"
- "Take notes on this"

### Reflect on a note
After analyzing, say:
- "Reflect on [article title]"
- "Reflect on my latest note"
- "Let's reflect"

### Note lifecycle
| Status | Meaning | Set By |
|---|---|---|
| `draft` | Analyzed, not yet personal | pm-content-analyzer |
| `reflected` | Your voice woven in | pm-reflector |
| `synthesized` | Cross-note synthesis done | pm-synthesizer |

## Documentation

- [One-Pager](_design/PM-Second-Brain-One-Pager.md) — Project overview and design decisions
- [Architecture](_design/second-brain-architecture.md) — Full technical architecture
- [Question Taxonomy](_design/pm-reflector/references/question-taxonomy.md) — How the reflector asks questions

## License

MIT
