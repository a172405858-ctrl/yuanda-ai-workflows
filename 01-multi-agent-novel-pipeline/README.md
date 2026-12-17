# 01 · Multi-Agent Long-Form Writing & Publishing Pipeline

A clean **4-role separation architecture** for automated chapter drafting, independent quality control, Git single-source-of-truth storage, and human-in-the-loop browser publishing.

> **Core Principle:** Never ask the same chat session that wrote a chapter to review its own continuity. Separate **Writer**, **Critic**, **Storage**, and **Operator** into distinct stages.

---

## Architecture Overview

| Stage | Recommended Tool | Single Responsibility |
| :--- | :--- | :--- |
| **1. Draft** | Google AI Studio / LLM | Continue Chapter `N` strictly from the master outline, character/rules sheet, and last 500 words of Chapter `N-1`. |
| **2. Critic (Fresh Session)** | Independent Gemini / LLM tab | Hostile continuity check only — character drift, rule contradictions, timeline gaps, filler prose. Outputs `PASS` or `REJECT` + max 5 fixes. |
| **3. Final Store** | Private GitHub Repo | Store only `PASS`-verified finals (`chXX_final.md`). Keeps drafts separate from publishable truth. |
| **4. Browser Operator** | Browser Agent / MCP | Read `chXX_final.md` → verify word count (stop if delta > 20) → run platform compliance check → disclose AI assistance honestly → submit. |

---

## Prompt 1 — Relay Chapter Writer

```text
You are a serialized fiction writer. Continue Chapter {N} strictly following the [Master Outline] and [Previous Chapter Ending] below.

[Hard Constraints]
1. Target length: 2,800–3,600 words/characters. Open directly from the previous scene's action/emotion — no recap narration.
2. Never alter character names, speech habits, world rules, or current inventory.
3. End with a clear cliffhanger or tension hook for Chapter {N+1}.
4. Output only the chapter title and story text.

[Master Outline]
(Paste 300–800 word outline + chapter beat sheet)

[Character & World Rules Card]
(Paste names, traits, hard worldbuilding laws)

[Previous Chapter Ending (Last 500 chars)]
(Leave empty for Chapter 1)
```

---

## Prompt 2 — Independent Continuity Critic (Always Open a Fresh Chat!)

```text
You are a strict developmental editor. Audit the [Draft Chapter] against the [Character & World Rules Card] and [Previous Chapter Ending].

Check 4 dimensions and return PASS or REJECT:
1. Character consistency: names, nicknames, voice, motivation.
2. Logic & rules: power limits, item counts, timeline continuity.
3. Seamless handoff: no missing gap or repeated paragraph from the previous ending.
4. Pacing: flag empty lectures, repeated metaphors, or zero-progress dialogue.

Output format:
- Verdict: PASS / REJECT
- Must-fix list (quote exact line + concrete fix, max 5 critical issues)
- If all pass, reply only: PASS — ready to commit as ch{N}_final.md.
```

---

## Prompt 3 — Foolproof Publishing Guardrails

```text
Goal: Publish verified ch{N}_final.md to the logged-in creator dashboard. Follow 5 safety rules:
1. Single source of truth: read strictly from ch{N}_final.md; never rewrite plot text.
2. Clean slate: if a broken/partial draft exists for Chapter {N}, delete it first rather than overwriting blindly.
3. Word-count check: stop and report if dashboard word count differs from ch{N}_final.md by > 20.
4. Compliance first: run built-in content check and honestly check "AI-assisted content" where required.
5. Stop on boundary: pause immediately for login, CAPTCHA, unexpected errors, or ambiguous prompts.
```
