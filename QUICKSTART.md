# PW-Test Quick Start

## 5-Minute Install

```bash
# 1. Copy module to your project
cp -r /path/to/pw-test-standalone ./pw-test

# 2. Install commands
mkdir -p .claude/commands && cp pw-test/commands/*.md .claude/commands/

# 3. Install Playwright browsers
npx playwright install
```

## MCP Setup (one-time)

Add to `~/.claude/settings.json`:

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-figma"],
      "env": { "FIGMA_API_KEY": "YOUR_KEY" }
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-playwright"]
    }
  }
}
```

Get Figma key: https://www.figma.com/settings → Personal access tokens

**Restart Claude Code after editing settings!**

---

## Commands

| Command | What it does |
|---------|--------------|
| `/pw-test-configure` | Setup (run first!) |
| `/pw-test-generate-tests` | Create tests from Figma + story |
| `/pw-test-run-tests` | Run tests, capture artifacts |
| `/pw-test-create-bug-stories` | Bug reports from failures |
| `/pw-test-rerun-failed` | Re-run failed tests |
| `/pw-test-view-results` | See test report |
| `/pw-test-list-artifacts` | List screenshots/videos |
| `/pw-test-generate-boundary-tests` | Edge case tests |

---

## Typical Flow

```
/pw-test-configure          ← First time only
/pw-test-generate-tests     ← Create tests
/pw-test-run-tests          ← Run them
/pw-test-create-bug-stories ← If failures
/pw-test-rerun-failed       ← After fixes
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| MCP not found | Restart Claude Code |
| Figma key invalid | Regenerate at figma.com/settings |
| Browser not found | `npx playwright install` |
| Commands missing | Check `.claude/commands/` has files |

---

## Key Files

```
pw-test/config.yaml     ← Your settings
.claude/commands/       ← Command files
~/.claude/settings.json ← MCP config
```

---

*Full docs: `pw-test/INSTALL.md` and `pw-test/docs/`*
