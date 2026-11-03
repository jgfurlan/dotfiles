---
name: graphify-resumption
description: Use when starting a new session or resuming work on a project with a graphify knowledge graph to maximize token efficiency and architectural context.
---

# Graphify-Resumption

## Overview
This project uses `graphify` to maintain a persistent knowledge graph of the codebase and research. To save tokens and avoid "Global Dementia" (losing track of systemic dependencies), you must use the graph as your primary navigation tool.

## Resumption Rules

### 1. Read the Report FIRST
Before running `grep`, `glob`, or reading individual files, you MUST read `graphify-out/GRAPH_REPORT.md`.
- Identify the **God Nodes** (core hubs).
- Scan the **Surprising Connections** to understand hidden dependencies.
- Use the **Suggested Questions** as starting points for architectural understanding.

### 2. Navigate the Wiki
If `graphify-out/wiki/index.md` exists, use it to browse the codebase at a community level. Do not read raw files one-by-one until you have identified the exact target via the wiki.

### 3. Query, Don't Search
For cross-module questions ("How does X relate to Y?"), use the graph tools instead of brute-force searching:
- `graphify path "A" "B"`: Find the shortest logic path between two concepts.
- `graphify query "<question>"`: Use BFS/DFS traversal to understand context.
- `graphify explain "<concept>"`: Get a plain-language summary of a node and its neighbors.

### 4. Maintain the Map
After modifying any code or documentation, run `graphify update .`. This ensures the knowledge graph remains a trustworthy "Trust Anchor" for future sessions.

## Token Savings Benchmark
| Operation | Naive Full-Corpus | Graphify Query | Token Reduction |
|-----------|-------------------|----------------|-----------------|
| Understanding Auth | ~73,000 tokens | ~300 tokens | **241x** |
| Finding Entry Point | ~73,000 tokens | ~400 tokens | **186x** |

## Red Flags
- You just ran `grep -r` on the whole project without checking the graph.
- You are reading every file in a directory to "understand what it does."
- You finished a task but didn't run `graphify update .`.
