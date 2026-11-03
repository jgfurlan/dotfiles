---
name: configuring-mcp-servers
description: Use when setting up or troubleshooting Model Context Protocol (MCP) servers across different agent environments (Gemini CLI vs. Pi Agent).
---

# Configuring MCP Servers

## Overview
Model Context Protocol (MCP) servers allow agents to use external tools. However, different agent environments use incompatible configuration syntaxes in their `settings.json` files.

## When to Use
- You are adding a new MCP server (e.g., Linear, GitHub, Filesystem).
- An agent reports an MCP server as "Disconnected" or "Error during discovery."
- You need to sync tool access between Gemini CLI and Pi Agent.

## Syntax Comparison

### 1. Gemini CLI (`.gemini/settings.json`)
Uses the standard "Claude Desktop" format.

```json
{
  "mcpServers": {
    "server-name": {
      "command": "npx",
      "args": ["-y", "package-name"],
      "env": {
        "API_KEY": "your_key"
      }
    }
  }
}
```

### 2. Pi Agent (`~/.pi/agent/settings.json`)
Requires an array for the command and specific metadata fields.

```json
{
  "mcp": {
    "server-name": {
      "type": "local",
      "command": ["/usr/sbin/npx", "-y", "package-name"],
      "env": {
        "API_KEY": "your_key"
      },
      "enabled": true
    }
  }
}
```

## Implementation Rules
1. **Absolute Paths:** Always use absolute paths for the command (e.g., `/usr/sbin/npx` instead of `npx`) for Pi Agent reliability.
2. **Environment Variables:** Prefer `env` objects within the settings file rather than relying on host environment variables, to ensure consistency during background spawns.
3. **Correct Key:** Check if you are editing `.gemini/settings.json` (use `mcpServers`) or `~/.pi/agent/settings.json` (use `mcp`).

## Common Mistakes
| Error | Fix |
|-------|-----|
| Using `mcpServers` in Pi Agent | Rename key to `mcp` and add `"type": "local"` |
| `npx` not found in background | Use `which npx` to find the absolute path and use it in the config |
| Connection closed | Check if the `args` array contains the correct package name and URLs |
