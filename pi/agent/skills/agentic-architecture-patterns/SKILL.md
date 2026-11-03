---
name: agentic-architecture-patterns
description: Use when designing, architecting, or implementing agent-driven features (AI budgeters, automated advisors, fraud detection) to ensure they follow robust agentic orchestration frameworks.
---

# Agentic Architecture Patterns

## Overview
This skill defines the transition from "CRUD-based" features to "Agentic-based" features. It categorizes logic into Reactive and Deliberative paths and uses the CWD framework for task orchestration.

## Core Frameworks

### 1. Reactive vs. Deliberative Paths
Every agentic feature must explicitly choose one or both paths:

- **Reactive (Fast Path):** Immediate, event-driven responses. Use when the goal is speed and safety (e.g., blocking an over-limit transaction).
- **Deliberative (Slow Path):** Reasoning-based, multi-step planning. Use when the goal is insight and long-term value (e.g., suggesting a budget based on retirement goals).

### 2. Coordinator-Worker-Delegator (CWD)
Structure agentic logic into three distinct roles to prevent "Global Dementia":

- **Coordinator:** The LLM-driven core that clarifies intent and assigns tasks.
- **Worker:** Specialized tools/scripts that execute atomic actions (fetch data, run math). Workers MUST return verifiable outcomes.
- **Delegator:** A sub-agent or microservice that handles specialized sub-domains (e.g., a "Tax Sub-Agent").

### 3. Anticipatory Design
UX/UI should be proactive, not just historical.
- **Bad:** "Here is your spending history."
- **Good:** "Based on current trends, you will exceed your grocery budget by $50. Would you like to adjust your savings goal?"

## Implementation Checklist
- [ ] Is this feature **Reactive** (immediate) or **Deliberative** (reasoned)?
- [ ] Are the **Workers** (tools) returning verifiable outcomes (e.g., +1.0 for success)?
- [ ] Is the **Coordinator** responsible for clarifying the user's "Why" before acting?

## Common Mistakes
| CRUD Approach (Bad) | Agentic Approach (Good) |
|----------------------|-------------------------|
| `avg(spending) - 5%` | Deliberative reasoning based on goals + spending |
| Logic in the UI | CWD logic in a dedicated agent service |
| Manual user data entry | Anticipatory suggestions based on detected patterns |

## Red Flags
- You are writing a simple heuristic (IF/ELSE) and calling it "AI."
- The agent has no way to verify if its "Deliberation" was successful.
- The UI only shows the past, not the future.
