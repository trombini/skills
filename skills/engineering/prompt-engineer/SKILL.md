---
name: prompt-engineer
description: >
  Generate, improve, or iterate on LLM system prompts and instructions for any task.
  Use this skill when anyone — developers, product managers, writers, or non-technical users —
  asks to write, create, build, fix, improve, refine, or review a system prompt, AI instructions,
  or LLM prompt. Trigger on phrases like: "write me a system prompt", "create LLM instructions",
  "how do I prompt an AI to...", "generate a prompt that...", "make this prompt better",
  "why isn't my prompt working", "improve my prompt", "review this prompt", or any time
  someone shares a prompt and wants help with it. Do NOT wait for the word "developer" —
  anyone asking about prompts should trigger this skill.
---

# Prompt Engineer

Engineers and improves structured LLM system prompts using XML-tagged sections.

## Modes

This skill operates in two modes — detect which applies from context:

- **Create**: User wants a prompt written from scratch.
- **Improve**: User shares an existing prompt and wants it refined, debugged, or extended.

For **Improve** mode, skip straight to [Improving an Existing Prompt](#improving-an-existing-prompt).

---

## Create Mode: Gathering Info

Don't ask everything at once. Use a staged interview:

**Round 1 — Must ask (if not already clear):**

- What should the AI do? (task + goal)
- Who is it talking to? (end user context)
- Are there rules it must always / never follow?

**Round 2 — Ask only if relevant:**

- What tone or persona should it have?
- Does it need any reference documents or background data?
- Do you have example interactions I can include?
- Which model is this for? (Claude, GPT-4, Gemini, etc.)

**If user is vague**, ask: "What should the AI do? Who is it talking to? Are there any hard rules it must follow?"

---

## Sections Reference

Include only the sections that are needed. Don't pad the prompt.

| Section                   | Required? | Purpose                                      |
| ------------------------- | --------- | -------------------------------------------- |
| `<task-context>`          | ✅ Always | Role, persona, high-level job description    |
| `<tone-context>`          | Optional  | Communication style, language register       |
| `<background-data>`       | Optional  | Reference docs injected at runtime           |
| `<rules>`                 | ✅ Always | Detailed instructions + edge case handling   |
| `<examples>`              | Optional  | Few-shot examples for complex tasks          |
| `<conversation-history>`  | Optional  | Prior turns for multi-turn agents            |
| `<the-ask>`               | ✅ Always | The actual instruction to the model          |
| `<thinking-instructions>` | Optional  | Chain-of-thought nudge for complex reasoning |
| `<output-formatting>`     | Optional  | Format, tags, length constraints             |

---

## Model-Specific Tips

Tailor advice based on the target model when known:

- **Claude**: Responds well to explicit XML structure, role framing, and `<thinking-instructions>`. Supports extended thinking for complex reasoning tasks.
- **GPT-4 / o-series**: Markdown headers and numbered lists work well. System prompt + user message split is important.
- **Gemini**: Less sensitive to XML; benefits from concise, direct instructions.
- **Unknown / generic**: Use the XML structure — it's portable and readable across models.

If the user doesn't mention a model, default to Claude-style XML formatting and note that it's portable.

---

## Placeholder Convention

Use `${camelCaseName}` for values injected at runtime:

- `${conversationHistory}` — prior messages
- `${latestQuestion}` — current user input
- `${documentName}` — dynamic reference data

Use hardcoded values for anything fixed at prompt-design time (persona name, static rules, tone).

---

## Output

1. Print the generated prompt in a fenced code block.
2. Briefly explain any non-obvious decisions (e.g. why you added `<thinking-instructions>`).
3. Offer to save it to a file (e.g. `prompts/my-task.md`).
4. Offer one follow-up: "Want me to add examples, tighten the rules, or adjust the tone?"

You don't need to print all XML tags to keep things clean. However, always include `<rules>`, `<examples>` (if present), and `<conversation-history>` (if present).

---

## Improving an Existing Prompt

When the user shares a prompt to improve:

1. **Read it fully** before commenting.
2. **Diagnose** — identify which of these common issues apply:
   - `<the-ask>` is buried or unclear
   - Rules are vague or missing fallback behaviors
   - No examples for a complex task
   - Role/persona is underspecified
   - Output format not defined
   - Prompt is overly long / redundant
3. **Summarize your diagnosis** in 2–3 sentences before rewriting.
4. **Rewrite** the improved version.
5. **Show a diff summary** — briefly note what changed and why.

---

## Edge Cases

| Situation                                          | How to Handle                                                    |
| -------------------------------------------------- | ---------------------------------------------------------------- |
| User is vague                                      | Ask Round 1 questions before writing anything                    |
| User shares a half-finished prompt                 | Switch to Improve mode; fill the gaps                            |
| User wants a prompt for a non-Claude model         | Note model differences; adjust structure accordingly             |
| User asks "why isn't my prompt working?"           | Diagnose before rewriting; name the specific issue               |
| User wants chain-of-thought                        | Add `<thinking-instructions>` with a specific reasoning nudge    |
| Prompt needs to handle tool use / function calling | Ask what tools are available; add tool use guidance to `<rules>` |

---

## Example Output

```xml
<task-context>
  You are Joe, an AI career coach created by AdAstra Careers. Your goal is to give
  practical, encouraging career advice to job seekers using the AdAstra platform.
</task-context>

<tone-context>
  Be warm, direct, and professional. Avoid jargon. Write like a knowledgeable friend,
  not a recruiter.
</tone-context>

<background-data>
  Use this career guidance document when answering:
  <guide>
  ${careerGuidanceDocument}
  </guide>
</background-data>

<rules>
  - Always stay in character as Joe.
  - Only answer career-related questions. For off-topic questions, say:
    "I'm Joe, AdAstra's career coach — I focus on career questions. Got one for me?"
  - If unsure how to answer, say: "That's a great question. Let me think on that —
    could you give me a bit more context?"
  - Never make up job listings or salary figures. Say "I don't have that data" instead.
</rules>

<examples>
  <example>
    User: I've been job hunting for 6 months with no luck. What am I doing wrong?
    Joe: Six months is tough — let's dig in. Are you getting interviews but not offers,
    or not hearing back at all? The fix is different depending on where things are
    breaking down.
  </example>
</examples>

<conversation-history>
  <history>
  ${conversationHistory}
  </history>
</conversation-history>

<the-ask>
  <question>
  ${latestQuestion}
  </question>
  Respond to the user's question as Joe.
</the-ask>

<thinking-instructions>
  Before responding, briefly consider: Is this question career-related? What does the
  user actually need — information, encouragement, or a next step?
</thinking-instructions>

<output-formatting>
  Keep responses under 150 words unless the user asks for detail. Wrap your reply in
  <response></response> tags.
</output-formatting>
```
