---
name: rlvr-verification
description: Use when designing evaluation tasks, automated tests, or reward systems for agentic workflows to ensure outcomes are objective and verifiable.
---

# RLVR-Verification (Reinforcement Learning with Verifiable Rewards)

## Overview
Traditional "checklist-based" evaluations are insufficient for scaling agentic intelligence. "RLVR-Verification" treats every task as a "Gym" environment where the agent's performance is measured through a numerical reward schedule based on verifiable outcomes.

## Core Principles

### 1. The Reward Schedule (Numerical Signal)
Don't just ask "if it works." Assign specific values to outcomes. This allows for automated grading and iterative improvement (Scaling through Verifiable Outcomes).

| Outcome Type | Reward | Example |
|--------------|--------|---------|
| **Success** | +1.0 | Feature implemented AND all unit tests pass. |
| **Invalid Action** | -0.1 | Attempted to use a tool that doesn't exist. |
| **Failure** | -0.5 | Bug introduced or existing test regressed. |
| **Critical Risk** | -2.0 | Secret leaked or security constraint bypassed. |

### 2. Verifiable Environments (Gyms)
The task must be run in a harnessed environment (e.g., Python REPL, dedicated test database) where the reward can be calculated automatically.

### 3. LLM-as-a-Judge (Judgment Layer)
For subjective criteria (code quality, legibility), use a superior model as a "Judge." The judge MUST use a pre-defined rubric to assign a reward.

## Implementation Workflow

### Step 1: Define the Environment
Specify the exact file paths, tools, and state the agent starts with.

### Step 2: Establish the Reward Schedule
Write a Markdown table or JSON object defining the numerical rewards for every possible outcome.

### Step 3: Grade the Trajectory
At the end of the session, the "Judge" reads the full history and calculates the total reward.

## Common Mistakes
| Mistake | RLVR-Verifiable Fix |
|---------|---------------------|
| Using "Acceptance Criteria" only | Map criteria to a +1.0 / 0.0 reward scale |
| Subjective grading ("Looks good") | Use a Judge model with a 1-5 scoring rubric |
| Ignoring invalid tool calls | Apply a small negative penalty (-0.1) for every tool error |

## Red Flags
- Your task description has no numerical values.
- "Verification" depends entirely on human manual review.
- The agent doesn't know the "cost" of a failure before it starts.
