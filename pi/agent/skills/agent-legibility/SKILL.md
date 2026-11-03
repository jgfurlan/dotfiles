---
name: agent-legibility
description: Use when writing, naming, or refactoring code to ensure the codebase is "Agent-Legible"—optimized for unambiguous LLM navigation and error detection.
---

# Agent-Legibility

## Overview
Large Language Models (LLMs) are the primary consumers of modern codebases. "Agent-Legibility" is a design standard that prioritizes global uniqueness, explicit failure paths, and centralized logic to prevent agent confusion (Global Dementia).

## Core Principles

### 1. Global Uniqueness (Anti-Ambiguity)
**Don't use generic names.** Agents use search tools (grep/glob) to find symbols. Generic names like `score()` or `get_data()` cause search results to be cluttered with irrelevant matches.

- **Bad:** `def score():`
- **Good:** `def fintech_core_api_health_score():` (Prefix with `{domain}_{module}_{action}`)

### 2. Explicit Error Paths (No Silent Failures)
**Agents "feel no bad" about writing brittle code.** Architects must enforce friction. Never use bare catch-alls.

- **Bad:** `try: ... except Exception: pass`
- **Good:** `try: ... except httpx.RequestError as e: raise HTTPException(502, f"Auth service unreachable: {e}")`

### 3. Single Query Interfaces (Anti-Fragmentation)
**Avoid logic fragmentation.** Centralize database or external service interactions into a single interface. Multiple ways to fetch the same data leads to "Global Dementia," where the agent understands a local change but misses the secondary, redundant path.

### 4. Erasable Syntax (Single Source of Truth)
Adopt strong typing and schemas (e.g., Pydantic in Python, TypeScript-only mode) to ensure the source code contains its own documentation and constraints.

## Common Mistakes
| Mistake | Agent-Legible Fix |
|---------|-------------------|
| Naming a function `init()` | Name it `fintech_core_api_init()` |
| Catching all errors to "keep it running" | Explicitly catch and name the failure mode |
| Copying a snippet to 3 files | Create a shared utility with a unique name |

## Red Flags - STOP and Rename
- You just named a function with a single common word (`save`, `load`, `run`).
- You used a generic variable name (`data`, `result`) across many functions.
- You wrote a `try...except` without a specific exception type.
- You are about to add a feature by duplicating an existing logic block.
