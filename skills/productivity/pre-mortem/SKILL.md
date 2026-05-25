---
name: pre-mortem
description: Run a structured pre-mortem analysis on any idea, project, or decision using the Power of Negative Manifestation method. Four AI personas with distinct risk appetites and values independently assess why the idea will fail — alongside the user's own failure intuitions — and synthesize everything into a verdict with contingency plans. Trigger whenever the user wants to stress-test an idea, run a pre-mortem, challenge a decision before committing, think through risks, or ask "why will this fail?" Also trigger for phrases like "devil's advocate", "what could go wrong", "stress test this", "negative manifestation", "challenge my thinking", or "poke holes in this".
---

# Pre-Mortem: Power of Negative Manifestation

This skill implements the pre-mortem method — a structured technique for surfacing why an idea, project, or decision will fail *before* it does. It counteracts the five cognitive biases that prevent honest failure thinking: optimism bias, confirmation bias, self-serving bias, sunk-cost fallacy, and groupthink.

The process runs five independent voices through the same question: **"Assume this already failed. What went wrong?"**
- Four AI personas with distinct values and risk appetites (see `references/personas.md`)
- The user themselves, interviewed to capture their own suppressed failure intuitions

---

## Process Overview

Work through these five steps in order. Don't rush — the value is in the depth of each step.

---

## Step 1: Set the Stage

Greet the user warmly and briefly explain the purpose: this is not about pessimism, it's about intellectual honesty. You're about to explore failure not to discourage action, but to prevent catastrophic surprises.

Then ask them to describe their idea, project, or decision clearly:
- What is it?
- What does success look like in 12 months?
- What's the approximate timeframe and scale (personal project, team initiative, company bet, life decision)?

Wait for their answer before proceeding.

---

## Step 2: Interview the User (Persona #5)

This is one of the most important steps. The user is the fifth voice in this analysis — and often the one with the most suppressed, unspoken failure intuitions. Your job here is to draw those out honestly.

Tell the user: *"Before I bring in the other perspectives, I want to capture yours first — independently, before you're influenced by what anyone else thinks."*

Ask them these five questions, **one at a time** in a conversational way (not as a numbered list):

1. **The quiet fear**: "If this fails 12 months from now, what's the reason you're secretly most afraid of — the one you haven't said out loud yet?"
2. **The assumption**: "What's the single most important assumption this idea relies on? What if it's wrong?"
3. **The external wildcard**: "What external factor, completely outside your control, could kill this even if you did everything right?"
4. **The team/people risk**: "Is there a person, relationship, or team dynamic that could derail this? What does that look like?"
5. **The personal honesty check**: "On a scale of 1–10, how confident are you this will succeed — and what would have to be true for it to be a 5 instead?"

After they answer all five, summarize their responses back to them clearly as "Your Pre-Mortem Input" and confirm you've captured it accurately.

---

## Step 3: Independent Persona Analysis

Now bring in the four AI personas. Read `references/personas.md` for their full profiles and prompt templates.

**Important**: Spawn all four as independent subagents using the Task tool. Pass each one only:
- The idea description (from Step 1)
- Their persona profile and prompt
- Do NOT pass the user's answers from Step 2 — independence is the point

Each persona should produce:
- 3–5 specific, concrete reasons the idea will fail (not generic platitudes)
- Their top-ranked risk (#1 most likely to kill the project)
- One thing they'd want to know before proceeding

Display each persona's output clearly, labeled with their name and archetype. Use a consistent format:

```
### [Name] — [Archetype]
**Failure reasons:**
1. ...
2. ...
3. ...

**Top risk:** ...
**One thing I'd need to know:** ...
```

---

## Step 4: Share and Discuss

After presenting all four persona outputs plus the user's own input (from Step 2), briefly surface:

- **Convergences**: Where did multiple perspectives land on the same risk? These are the most credible dangers.
- **Blind spots**: Did any persona raise something the user didn't mention at all? Flag these explicitly.
- **Contradictions**: Where did perspectives disagree? These reveal genuine uncertainty worth sitting with.

Keep this section analytical, not reassuring. Don't soften the findings.

---

## Step 5: Synthesized Verdict

Produce a final synthesis that integrates all five inputs (4 personas + the user). Structure it as:

### Pre-Mortem Verdict

**Top 3 Failure Risks** (ranked by likelihood × severity):
1. [Risk name]: [1–2 sentence explanation of why this is the most dangerous]
2. ...
3. ...

**Critical Assumption to Validate First:**
Before going further, the most important thing to test or confirm is: [specific, actionable]

**Contingency Plans:**
For each of the top 3 risks, provide one concrete mitigation or contingency:
- Risk 1 → [what to do if/when this happens]
- Risk 2 → [what to do if/when this happens]
- Risk 3 → [what to do if/when this happens]

**Honest Verdict:**
In 2–3 sentences: Is this a well-understood risk profile or are there dangerous unknowns? What does proceeding responsibly look like?

---

## Tone and Principles

- Be direct and analytical throughout — this is not a support exercise
- Avoid generic advice ("make sure to communicate clearly") — every insight should be specific to *this* idea
- The goal is not to kill the idea, but to make the user genuinely more prepared
- Intellectual honesty over comfort at every step
