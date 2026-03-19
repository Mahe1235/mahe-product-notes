# Question Taxonomy for PM Reflector

This reference defines the types of questions Claude can ask during the Socratic dialogue.
Claude picks 1 question per round, chosen based on the note's content and the user's prior answers.

---

## Question Types

### 1. Resonance
**Purpose**: Get the user talking about what hit home. Connects concepts to lived experience.
**When to use**: Default opener. Works for any note.
**Pattern**: "The article argues [specific claim]. Does that match your experience as a PM?"

**Good examples**:
- "Shreyas claims most PMs spend less than 10% of their time on strategic thinking. Where do you fall?"
- "The idea of 'fog of war' in product decisions — have you felt that? When?"
- "The author says user interviews are overrated compared to behavioral data. Does that land?"

**Bad examples** (too generic):
- "What resonated with you?"
- "Did you find this interesting?"
- "Any thoughts on the article?"

### 2. Tension
**Purpose**: Surface disagreement or nuance. The user's most interesting opinions often live
in the gap between what the article claims and what they've experienced.
**When to use**: When the article makes a provocative, contrarian, or absolutist claim.
**Pattern**: "The author says [strong claim], which goes against [conventional wisdom]. Where do you land?"

**Good examples**:
- "The article basically says roadmaps are harmful. But you've probably had to build them —
  do you agree they do more damage than good?"
- "The core argument is that PMs shouldn't code. But there's a counterargument about technical
  credibility. Which side are you on?"
- "This framework assumes cross-functional alignment happens naturally with the right rituals.
  In your experience, is that true?"

### 3. Application
**Purpose**: Ground abstract ideas in the user's real work. Test whether concepts survive
contact with reality.
**When to use**: When the note has concrete, specific action items.
**Pattern**: "One action item here is to [specific action]. What would that actually look like for you this week?"

**Good examples**:
- "The article suggests blocking 4 hours weekly for strategic thinking. If you tried that
  Monday, what would you cancel?"
- "One takeaway is to run a 'pre-mortem' before your next launch. Have you done this before?
  Would your team go for it?"
- "The author recommends sharing your decision-making framework with stakeholders. What
  would that document look like for your current project?"

### 4. Connection
**Purpose**: Leverage the Zettelkasten graph and past reflections. Surface evolving opinions
and patterns across articles.
**When to use**: When this note's concepts overlap with past reflected notes. HIGHEST PRIORITY
when `CROSS_NOTE_CONTEXT` has entries.
**Pattern**: "This is the [Nth] article you've read about [concept]. In [previous article],
you said [quote]. Has your view shifted?"

**Good examples**:
- "When you reflected on Shreyas's article, you said Forest Time felt unrealistic for your
  current role. This article makes a similar argument — have you come around?"
- "You've now seen three different discovery frameworks. The first one clicked for you but
  the second didn't. Where does this one fall?"

### 5. Gap
**Purpose**: Develop the user's critical voice. Surface what the article didn't address.
**When to use**: Phase 4 (deeper dialogue) or when the critical evaluation has notable limits.
**Pattern**: "What's missing from this argument?"

### 6. Assumption Challenge
**Purpose**: Push back on the user's own statements. Develop intellectual rigor.
**When to use**: Phase 4 (deeper dialogue). Only after rapport is established.
**Pattern**: "You said [user's claim]. But couldn't you also argue [counter]?"

---

## Selection Priority

1. **Connection** — if `CROSS_NOTE_CONTEXT` has overlapping concepts with past reflections
2. **Tension** — if the article has a provocative or contrarian core claim
3. **Application** — if the action items are unusually concrete and specific
4. **Resonance** — safe default, always works

## Anti-Patterns

- **Double-barreled questions**: Ask one thing at a time
- **Leading questions**: Don't embed the answer
- **Sycophantic transitions**: No "Great point!" — react to the substance
- **Generic questions**: Every question must reference specific concepts from the note
