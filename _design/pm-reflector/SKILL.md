---
name: pm-reflector
description: >
  Runs a Socratic reflection dialogue on a draft PM note, weaving the user's personal perspective
  into the note and updating the vault. Use this skill whenever the user wants to reflect on a
  PM note, add their personal take, or says "reflect on [title]". Also triggers on: "let's reflect",
  "reflect on my latest note", "what do I think about [article]", "add my take on [title]",
  "review my draft notes", or any reference to reflecting, reviewing, or personalizing a PM summary
  note. This is Skill 2 of 3 in the PM Second Brain pipeline (pm-content-analyzer → **pm-reflector**
  → pm-synthesizer). If the user mentions wanting to reflect or add their perspective to any
  analyzed PM content, use this skill — even if they don't say "reflect" explicitly.
---

# PM Reflector — Socratic Dialogue for PM Notes

Skill 2 of 3 in the PM Second Brain system. Turns impersonal analysis into personal knowledge.
The full pipeline: pm-content-analyzer → **pm-reflector** → pm-synthesizer

**Core purpose**: Run an adaptive Socratic dialogue on a `draft` note, then write a polished
reflection in the user's voice back to the vault — updating the summary note, relevant
Zettelkasten notes, and action items.

---

## Note Status Model

| Status | Meaning | Set By |
|--------|---------|--------|
| `draft` | Analyzed and saved, not yet reflected upon | pm-content-analyzer |
| `reflected` | Socratic dialogue complete, user's perspective woven in | **this skill** |
| `synthesized` | Incorporated into a cross-note synthesis | pm-synthesizer |

**This skill transitions notes from `draft` → `reflected`. Never set any other status.**

---

## Configuration

**Vault paths (pre-configured):**
```
VAULT:               C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes
SUMMARIES_FOLDER:    C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\PM-Summaries
ZETTELKASTEN_FOLDER: C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\Zettelkasten
CONCEPT_INDEX:       C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\_index\concept-index.md
VOICE_PROFILE:       C:\Users\91897\OneDrive\Documents\Mahe-Product-Notes\_index\voice-profile.md
```

---

## Step 0 — Identify the Target Note

Determine which note the user wants to reflect on:

| User says | How to resolve |
|---|---|
| "reflect on [exact title]" | Search `CONCEPT_INDEX` Sources Registry for title match |
| "reflect on my latest note" | Find the most recent `draft` note in Sources Registry |
| "let's reflect" (no title) | List all `draft` notes and ask the user to pick one |
| Ambiguous title | Search for closest match, confirm with user |

Once identified, confirm the note exists and check its status:
- `draft` → proceed
- `reflected` → ask: "This note already has a reflection. Want to re-reflect (replaces existing) or skip?"
- `synthesized` → warn: "This has been synthesized into a cross-note piece. Re-reflecting may create inconsistency. Proceed anyway?"
- Not found → search concept index for closest match, suggest alternatives

---

## Step 1 — Load Context (before saying anything)

This is the most important step. The quality of the dialogue depends entirely on how much
context Claude has before asking the first question. Load all of this silently:

### 1a. Read the target summary note
Use Filesystem tools to read the full note from `SUMMARIES_FOLDER`. Extract:
- The executive summary (main topic, key points, summary)
- All action items (with their `[claude]`/`[user]` tags)
- The concept map
- The critical evaluation
- The key takeaways
- The Zettelkasten notes table (list of linked concept IDs)

### 1b. Read linked Zettelkasten notes
For each concept linked in the note's Zettelkasten table, read the full atomic note from
`ZETTELKASTEN_FOLDER`. These give Claude the detailed definitions, examples, and cross-links
needed to ask specific questions — not generic ones.

### 1c. Read the voice profile
Read `VOICE_PROFILE` if it exists. This contains accumulated observations about the user's
writing style, recurring opinions, and characteristic phrases. See `references/voice-profile-template.md`
for the structure.

If the file doesn't exist, that's fine — this is the first reflection. Claude will create it
after saving.

### 1d. Scan past reflections for cross-note awareness
Read `CONCEPT_INDEX` and identify the 3-5 most recent notes with `status: reflected`.
Read just the `💬 My Reflection` section from each of those summary notes (not the full note).

This serves two purposes:
1. **Voice calibration** — these are samples of the user's reflective voice
2. **Cross-note awareness** — if this note's concepts overlap with past reflected notes,
   Claude can surface evolving opinions during the dialogue

Build a `CROSS_NOTE_CONTEXT` list: for each overlapping concept, note what the user said
about it in past reflections.

### 1e. Determine reflection maturity
Count total reflected notes in the vault. This affects voice confidence:

| Reflected count | Voice strategy |
|---|---|
| 0 (first reflection) | Lean heavily on user's exact phrases. Minimal synthesis. Flag: "I'm still learning your voice — edit freely." |
| 1-4 | Blend user phrases with light synthesis. Growing confidence. |
| 5+ | Full voice synthesis. Claude can generate paragraphs that sound like the user. |

---

## Step 2 — Opening: Recap + First Question

Claude's first message has two parts:

### 2a. Recap (always)
A 2-3 sentence summary of the article's core argument and why it matters. Written in
Claude's voice (not the user's). Purpose: re-orient the user if they haven't read the note
recently.

**Example:**
> *This article by Shreyas Doshi argues that PMs should carve out regular "Forest Time" —
> unstructured blocks for strategic thinking, separate from the daily tactical work.
> His core claim is that most PMs are trapped in "tree-level" execution and never develop
> the strategic muscle that separates good PMs from great ones.*

### 2b. Opening question (always one, never multiple)
Read `references/question-taxonomy.md` for the full taxonomy. Pick the single most interesting
question type based on the note's content:

- **Connection** questions take priority if `CROSS_NOTE_CONTEXT` has overlapping concepts
  with past reflections (this is where the "evolving opinions" feature lives)
- **Tension** questions take priority if the article has a contrarian or provocative claim
- **Resonance** is the safe default if nothing else stands out
- **Application** works well when action items are very concrete

Generate the specific question using actual concepts, quotes, and details from the note.
Never ask generic questions like "what did you think?" or "what resonated?"

---

## Step 3 — Adaptive Follow-up (1-2 rounds)

After the user responds, Claude:

1. **Engages with the substance** — not "great point" but a real reaction to their reasoning.
   If they said something surprising, say why. If they drew a connection Claude didn't see,
   acknowledge it.

2. **Follows the thread or pivots**, based on the richness of the answer:
   - Short/surface answer → probe deeper on the same thread ("Can you say more about why?")
   - Rich answer → pivot to a different question type from the taxonomy
   - Mentions a concept from a past reflection → surface the pattern: "Interesting — when
     you reflected on [other article], you said [quote]. This seems like a shift/reinforcement."

3. **Tracks material for the reflection** — mentally note the user's key opinions, exact
   phrases worth preserving, concepts they feel strongly about, and any action items they
   mentioned wanting to add or change.

### The exit ramp (after 2-3 exchanges)
Offer naturally:

> *"I have a good sense of your take on this. Want to go deeper on anything, or should I
> draft your reflection?"*

- **"Write it up" / "draft it"** → proceed to Step 4
- **"Go deeper" / asks another question** → continue with Phase 4 questions (gap analysis,
  assumption challenges, cross-note synthesis). No round limit. User exits whenever ready.
- **Very short answers throughout** → before drafting, nudge: "I don't have much to work with
  yet — can you give me one more thought on what resonated or what you'd push back on?"

---

## Step 3b — Quick Reflect Mode

If the user provides their take upfront (e.g., "reflect on [title] — my quick take is that
the framework is solid but ignores B2B contexts"), skip the dialogue and go straight to
drafting. Still load all context from Step 1, and still show the draft for approval.

The user's pasted take becomes the raw material. Claude polishes it and expands it slightly
using the note's content for context, but keeps the user's core argument and phrasing intact.

---

## Step 4 — Draft the Write-Back Package

Once the user says "write it up," assemble everything and present it for review.
**Do NOT save anything yet.** Present the full package in a single message:

### 4a. The Reflection (for `💬 My Reflection` section)

Write 2-4 paragraphs in the user's voice. Guidelines:

- **Use the voice profile** for tone, sentence patterns, and vocabulary. If no profile exists
  yet, lean on exact phrases from the dialogue.
- **Preserve the user's strongest opinions verbatim** — if they said something punchy, keep it.
- **Structure naturally**: what resonated → where you disagree or see nuance → how it connects
  to your work or past reading → what you'll do differently. Not every reflection needs all
  four — follow where the dialogue went.
- **End with the date**: `*Reflected on: YYYY-MM-DD*`
- **Don't hedge excessively** — this is the user's opinion space. If they were opinionated,
  the reflection should be too.

### 4b. Action Item Updates

Review the note's existing action items against what the user said in the dialogue:

- Items the user explicitly endorsed → keep, optionally refine wording
- Items the user challenged or dismissed → mark for removal, explain why
- New actions the user mentioned → add with `[user]` tag
- Items untouched in dialogue → keep as-is

Present as a diff:
```
## Action Item Updates
- ✅ Keep: [item] [claude]
- ❌ Remove: [item] — you said [reason]
- ✏️ Revised: [old] → [new] [user]
- ➕ Added: [new item] [user]
```

### 4c. Zettelkasten Annotations

For each Zettelkasten concept the user expressed an opinion about during the dialogue,
draft a `💬 Personal Note` annotation:

```markdown
## Zettelkasten Annotations
- [[PM013 - Jobs To Be Done]]: "JTBD feels less applicable in B2B where switching costs
  dominate. The framework assumes buyer freedom that enterprise customers don't have."
  — via [[2026-03-07 - Article Title]]
```

Only annotate concepts the user actually discussed. Don't fabricate opinions for concepts
that didn't come up.

### 4d. Present for approval

End with:
> *Save this to your vault? You can say "save as is", suggest changes, or "redo [section]".*

Handle responses:
- **"Save as is"** → proceed to Step 5
- **Specific edits** → revise the relevant section, show again
- **"Redo [section]"** → ask a targeted follow-up question to get more material for that
  section, then redraft and show again

---

## Step 5 — Save to Vault

Once approved, write all changes using Filesystem tools:

### 5a. Update the summary note
1. Replace the `💬 My Reflection` placeholder/section with the approved reflection
2. Update `status: draft` → `status: reflected` in YAML frontmatter
3. Apply action item changes (add/remove/revise)

**Important**: Read the current file, make surgical edits, write back. Don't rewrite
the entire note — other sections must be preserved exactly.

### 5b. Annotate Zettelkasten notes
For each concept with an approved annotation:
1. Read the current Zettelkasten note
2. Append the `💬 Personal Note` section at the end (before any trailing whitespace)
3. Write back

If a `💬 Personal Note` section already exists (from a previous reflection on a different
article), append to it — don't replace.

**Format for the annotation:**
```markdown

**💬 Personal Note**:
"[User's take]" — reflected via [[YYYY-MM-DD - Article Title]]
```

### 5c. Update the concept index
In `CONCEPT_INDEX`:
- Update the Sources Registry row: change status from `draft` → `reflected`
- Update the Status Dashboard: move filename from draft list to reflected list, adjust counts

### 5d. Update the voice profile
Read `references/voice-profile-template.md` for the structure. After each reflection:
1. Read the current `VOICE_PROFILE` (or create from template if first reflection)
2. Update the relevant sections based on what was observed in this dialogue:
   - **Tone & style** observations (e.g., "tends toward direct, opinionated statements")
   - **Characteristic phrases** (any recurring expressions or speech patterns)
   - **Recurring themes** (topics they keep gravitating toward)
   - **Opinion patterns** (e.g., "consistently skeptical of frameworks that ignore context")
   - **Vocabulary preferences** (e.g., "says 'my bet is' instead of 'I think'")
3. Append, don't replace — the profile grows over time
4. Keep it compact: max ~50 lines. If it gets longer, consolidate older observations.

---

## Step 6 — Confirm & Report

Tell the user:
- ✅ **Reflection saved**: filename, status now `reflected`
- ✏️ **Action items**: what changed (added/removed/revised)
- 🗃️ **Zettelkasten annotations**: which notes were annotated
- 🧠 **Voice profile**: updated (or created for the first time)
- 🔗 **Cross-note patterns spotted** (if any): briefly note evolving opinions discovered

End with the synthesizer nudge (once enough reflected notes exist):
> *"You now have [N] reflected notes. When [concept] has enough perspectives across articles,
> you can say 'synthesize [theme]' to connect them into a bigger picture."*

If fewer than 3 reflected notes exist, skip the nudge — too early.

---

## Error Handling

| Situation | Response |
|---|---|
| Note not found | Search concept index, suggest closest match |
| Already reflected | Ask: re-reflect (replace) or skip? |
| Already synthesized | Warn about inconsistency, ask to confirm |
| Voice profile missing | Create from template after first reflection |
| No past reflections | Skip cross-note awareness, note voice calibration is limited |
| User gives very short answers | Nudge for more material before drafting |
| Multiple notes match title | List matches, ask user to pick |
| User wants to reflect on multiple | "Let's do one at a time — which first?" |
| Zettelkasten note missing | Skip annotation for that concept, note in report |
| Concept index missing | Warn user, still save reflection to summary note |
