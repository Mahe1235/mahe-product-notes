---
name: pm-content-analyzer
description: >
  Analyzes product management content (articles, podcast transcripts, YouTube videos) using a
  multi-method framework (Cornell, Zettelkasten, Feynman, Pyramid Principle, Progressive
  Summarization) and saves the structured analysis as a Markdown note directly into the user's
  Obsidian vault. Always use this skill when the user wants to summarize, analyze, or take notes
  on any article URL, podcast transcript, YouTube video, or PM-related content — especially when
  they mention Obsidian, saving to vault, or "summarize this for me". Triggers on phrases like
  "analyze this", "summarize this article/podcast/video", "save to Obsidian", "take notes on",
  "add to my vault", or any content URL drop with intent to learn from it.
---

# PM Content Analyzer → Obsidian Vault

Skill 1 of 3 in the PM Second Brain system. Captures and structures PM content into the vault.
The full pipeline: **pm-content-analyzer** → pm-reflector → pm-synthesizer

---

## Note Status Model

Every note saved by this skill gets `status: draft`. This is intentional — draft means
"captured but not yet reflected upon." The status progresses through:

| Status | Meaning | Set By |
|--------|---------|--------|
| `draft` | Analyzed and saved, not yet reflected upon | this skill (on save) |
| `reflected` | Socratic dialogue complete, your perspective woven in | pm-reflector skill |
| `synthesized` | Incorporated into a cross-note synthesis | pm-synthesizer skill |

**Never set status to anything other than `draft` in this skill.**

---

## Step 0 — Configuration

**Vault paths (pre-configured):**
```
VAULT:              C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes
SAVE_FOLDER:        C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\PM-Summaries
CONCEPT_INDEX:      C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\_index\concept-index.md
ZETTELKASTEN_FOLDER: C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\Zettelkasten
```

---

## Step 1 — Draft Queue Check

Before ingesting new content, read `CONCEPT_INDEX` and scan the **Status Dashboard** table.

Count notes with `status: draft`. If count ≥ 2, open with a gentle nudge:

> *"You have [N] notes waiting for reflection ([titles]). Want to reflect on one before adding another? You can say 'skip' to proceed with the new article."*

If user says skip (or count is 0–1), proceed silently.

---

## Step 1.5 — Check Existing Zettelkasten Notes

Before creating any new Zettelkasten notes, list all files in `ZETTELKASTEN_FOLDER` using the Filesystem `list_directory` tool. This serves two purposes:

1. **Duplicate prevention**: If a concept from the new article already has an existing atomic note (e.g., `PM001 - Forest Time.md`), do NOT create a new file. Instead, update the existing note by:
   - Adding the new article to the `sources:` frontmatter list
   - Enriching Key Points, Examples, or Related links with new context from the current article
   - Preserving all existing content — only add, never remove

2. **Global ID continuity**: The highest existing PM number (e.g., PM012) determines the starting ID for any genuinely new concepts from this article. New notes start at the next available number (e.g., PM013).

---

## Step 2 — Ingest Content

Determine input type and fetch accordingly:

| Input Type | How to Handle |
|---|---|
| **URL (article/blog)** | Use `web_fetch` to retrieve full page text |
| **YouTube URL** | Use `web_fetch`; extract transcript if available, else use description + metadata |
| **Podcast transcript** | Use pasted text directly |
| **PDF** | Read from `/mnt/user-data/uploads/` |
| **Raw pasted text** | Use directly |

If content is paywalled or fetch fails, ask the user to paste it manually.

**Extract immediately:**
- `SOURCE_URL` — canonical URL (or "none" for transcripts/pastes)
- `AUTHOR_SPEAKER` — author byline, podcast host, or speaker name
- `TITLE` — headline or episode title

---

## Step 3 — Duplicate Detection

Scan the **Sources Registry** table in `CONCEPT_INDEX` for:

- **Check 1 — URL match**: exact match on URL column
- **Check 2 — Author + Title match**: same Author/Speaker AND similar Title (even if URL differs)

**If duplicate found**, tell the user:
> *"I found an existing note for this: [[filename]] (status: [current status]). Do you want to (a) skip, (b) update the existing note, or (c) save as a new note anyway?"*

Wait for response before proceeding. If no duplicate, proceed silently.

---

## Step 4 — Cross-Article Linking

Scan the **Concept Map** table in `CONCEPT_INDEX` for concepts that overlap with the themes of the new content.

Build `RELATED_NOTES` — a list of existing summary note filenames that share 2+ concepts with this content. These become wiki-links in the new note's **Related Notes** section.

---

## Step 5 — Apply the PM Analysis Framework

Read `references/analysis-framework.md` for full method details. Run ALL sections:

### 5a. Progressive Summarization (always first)
Identify 8–12 most insight-dense sentences → distil to 3–5 essential ideas → rewrite in your own words. These drive everything below.

### 5b. Cornell Method → Executive Summary
- **Main Topic**: one sentence — subject + PM significance
- **Key Points**: 4–6 bullets
- **Summary**: 3–5 sentences on PM implications
- **Action Items**: 3–5 specific, implementable tasks (marked `[claude]`)

### 5c. Zettelkasten Notes (4–6 notes)
Each note is saved as a **separate .md file** in `ZETTELKASTEN_FOLDER`. Use `references/zettelkasten-note-template.md` for structure.

**Filename format**: `PMxxx - Concept Name.md` (no date prefix)
Example: `PM013 - Jobs To Be Done.md`

**ID assignment**: Use a global sequential ID across ALL articles. The list from Step 1.5 gives you the highest current ID — increment from there. Do NOT restart at PM001 per article.

**Duplicate handling**: If a concept already exists as a Zettelkasten note, do NOT create a new file. Instead update the existing note:
- Add the new source to the `sources:` frontmatter list
- Append new key points, examples, or related links
- Preserve all existing content — only add, never remove

**Cross-article linking**: Actively look for connections between new notes and existing ones. Add bidirectional links — update the older note's Related section too. This cross-article linking is the core value of the Zettelkasten system.

### 5d. Concept Map
Arrow notation showing relationships between this article's Zettelkasten IDs.

### 5e. Critical Evaluation
Challenges, context sensitivity (B2B/B2C, early-stage/enterprise), suggested metrics.

### 5f. Key Takeaways & Action Plan
3–5 insights (bold the most important), 3–5 prioritized actions (all marked `[claude]`).

---

## Step 6 — Assemble & Save the Summary Note

Use `references/note-template.md` as the base structure.

**The summary note does NOT embed Zettelkasten content inline.** The Zettelkasten section contains a table that links OUT to the atomic notes in `ZETTELKASTEN_FOLDER` using `[[PMxxx - Concept Name]]` wiki-links.

**Key additions:**

1. Set `status: draft` in YAML frontmatter (always)

2. Add a reflection placeholder after the source metadata block:
```markdown
## 💬 My Reflection
> *Not yet reflected upon. Run the pm-reflector skill to start a dialogue on this note.*
```

3. If `RELATED_NOTES` is non-empty, add before the Executive Summary:
```markdown
## 🔗 Related Notes
- [[filename]] — shared concepts: concept-a, concept-b
```

4. All Claude-generated action items carry `[claude]` tag.

**Filename**: `YYYY-MM-DD - <Slugified Title>.md`
**Save to**: `SAVE_FOLDER` using Filesystem `write_file`.

Save both the summary note AND all new/updated Zettelkasten files.

---

## Step 7 — Update the Concept Index

After saving, update `CONCEPT_INDEX` with Filesystem `write_file`:

**Sources Registry** — add one new row (with `status: draft`):
```
| YYYY-MM-DD | Title | Author/Speaker | URL | [[filename]] | draft |
```

**Concept Map** — for each concept/theme from the new note:
- Existing concept → append `· [[new-filename]]` to its Appears In cell
- New concept → add a new row

**Tag Index** — same logic: increment count and append, or add new row.

**Status Dashboard** — increment the `draft` count and append `[[new-filename]]`.

**Emerging Themes** — if any concept now appears in 2+ notes, add it here.

---

## Step 8 — Confirm & Report

Tell the user:
- ✅ **Saved**: full file path of summary note, status set to `draft`
- 🗃️ **Zettelkasten**: how many notes created (new) vs. updated (existing), list filenames
- 🔗 **Cross-article connections discovered**: list any bidirectional links added
- 🧠 **Concepts indexed**: list new concepts added to the index
- 🌱 **Emerging themes**: call out any concept now at 2+ notes
- 💡 **Top action item** from the analysis
- 🪞 **Reflection nudge** (always end with this):
  > *"When you're ready to reflect on this, just say 'reflect on [title]' to start a dialogue with the pm-reflector skill."*

---

## Error Handling

| Situation | Response |
|---|---|
| Duplicate summary found | Ask: skip / update / save anyway |
| Concept index missing | Recreate from scratch by scanning existing PM-Summaries notes |
| Zettelkasten folder missing | Create it, then proceed |
| Content paywalled | Ask user to paste manually |
| Content < 300 words | Proceed, note analysis may be thinner |
| Non-PM content | Proceed, adapt framework to domain |
| YouTube no transcript | Use title + description + metadata; note limitation clearly |
