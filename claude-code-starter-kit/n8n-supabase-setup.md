# n8n + Supabase Setup for Claude Code

Connect Claude Code to your n8n instance and Supabase database so it can build workflows and manage your database directly.

---

## What You'll Get

- **n8n MCP** — Claude can search 1,000+ n8n nodes, browse templates, and create/edit/deploy workflows on your n8n instance
- **n8n Skills** — 7 expert skills that teach Claude how to build proper n8n workflows (expressions, patterns, validation, etc.)
- **Supabase MCP** — Claude can create tables, write RLS policies, run queries, and manage your Supabase database

---

## What You Need Before Starting

### For n8n:
1. A running n8n instance (self-hosted or cloud)
2. Your n8n instance URL (e.g., `https://your-n8n.example.com`)
3. An n8n API key — generate one from: **n8n > Settings > API > Create API Key**

### For Supabase:
1. A Supabase project
2. Your Supabase project URL and access token — get these from: **Supabase Dashboard > Project Settings > API**

---

## Step 1: Install n8n MCP

The n8n MCP server lets Claude talk to your n8n instance.

**GitHub:** https://github.com/czlonkowski/n8n-mcp

Run this in Claude Code:
```
Add n8n-mcp to my MCP config
```

Or manually add to your `~/.claude/.mcp.json`:
```json
{
  "mcpServers": {
    "n8n-mcp": {
      "command": "npx",
      "args": ["n8n-mcp"],
      "env": {
        "MCP_MODE": "stdio",
        "LOG_LEVEL": "error",
        "DISABLE_CONSOLE_OUTPUT": "true",
        "N8N_API_URL": "YOUR_N8N_INSTANCE_URL",
        "N8N_API_KEY": "YOUR_N8N_API_KEY"
      }
    }
  }
}
```

Replace `YOUR_N8N_INSTANCE_URL` and `YOUR_N8N_API_KEY` with your actual values.

---

## Step 2: Install n8n Skills

These skills teach Claude best practices for building n8n workflows — expressions, node configuration, validation, patterns, and more.

**GitHub:** https://github.com/czlonkowski/n8n-skills

Run this in Claude Code:
```
/install-plugin czlonkowski/n8n-skills
```

That's it. The 7 skills activate automatically when you ask Claude about n8n.

---

## Step 3: Install Supabase MCP

The Supabase MCP lets Claude manage your database directly.

Run this in Claude Code:
```
Add Supabase MCP to my config
```

Or manually add to your `~/.claude/.mcp.json` (merge with existing config):
```json
{
  "mcpServers": {
    "supabase": {
      "command": "npx",
      "args": [
        "-y",
        "@anthropic-ai/mcp-server-supabase",
        "--access-token",
        "YOUR_SUPABASE_ACCESS_TOKEN",
        "--project-ref",
        "YOUR_SUPABASE_PROJECT_REF"
      ]
    }
  }
}
```

**Where to find these:**
- **Access Token:** https://supabase.com/dashboard/account/tokens → Generate new token
- **Project Ref:** Your Supabase project URL looks like `https://abcdefgh.supabase.co` — the `abcdefgh` part is your project ref

---

## Verify Everything Works

After restarting Claude Code, test each connection:

1. **n8n MCP:** Ask Claude — *"Search for the Webhook node in n8n"*
2. **n8n Skills:** Ask Claude — *"How do I access webhook data in n8n expressions?"*
3. **Supabase MCP:** Ask Claude — *"List all tables in my Supabase database"*

If any of these fail, check your API keys and URLs are correct in `~/.claude/.mcp.json`.

---

## Links

- n8n MCP: https://github.com/czlonkowski/n8n-mcp
- n8n Skills: https://github.com/czlonkowski/n8n-skills
- Supabase MCP: https://github.com/anthropics/anthropic-mcp-server-supabase
