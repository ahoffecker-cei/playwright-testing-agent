# PW-Test Installation Guide

Step-by-step instructions to install PW-Test on your machine.

---

## Prerequisites

Before installing, ensure you have:

- [ ] **Node.js** v18 or higher (`node --version` to check)
- [ ] **Claude Code** (CLI or VS Code extension) installed and working
- [ ] **Figma account** with API access (for mockup analysis)

---

## Installation Steps

### Step 1: Copy the Module to Your Project

Copy this entire `pw-test` folder to your project root:

```bash
# From your project root
cp -r /path/to/pw-test-standalone ./pw-test
```

Your project should now have:
```
your-project/
├── pw-test/           <-- the module you just copied
├── src/
├── package.json
└── ...
```

---

### Step 2: Install the Commands

Copy the command files to your Claude Code commands directory:

```bash
# Create the commands directory if it doesn't exist
mkdir -p .claude/commands

# Copy all pw-test commands
cp pw-test/commands/*.md .claude/commands/
```

Verify the commands were copied:
```bash
ls .claude/commands/pw-test-*.md
```

You should see 8 command files.

---

### Step 3: Configure MCP Servers

PW-Test requires two MCP servers: **Figma** and **Playwright**.

#### Option A: Global Configuration (recommended for personal machines)

Edit your global Claude settings file:

| OS | Location |
|----|----------|
| **macOS** | `~/.claude/settings.json` |
| **Windows** | `%USERPROFILE%\.claude\settings.json` |
| **Linux** | `~/.claude/settings.json` |

Add this configuration:

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-figma"],
      "env": {
        "FIGMA_API_KEY": "YOUR_FIGMA_API_KEY_HERE"
      }
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-playwright"]
    }
  }
}
```

#### Option B: Project-Level Configuration

Create `.claude/settings.json` in your project root with the same content as above.

---

### Step 4: Get Your Figma API Key

1. Go to [https://www.figma.com/settings](https://www.figma.com/settings)
2. Scroll down to **Personal access tokens**
3. Click **Generate new token**
4. Name it something like "Claude Code PW-Test"
5. Copy the token (starts with `figd_`)
6. Paste it in your settings.json where it says `YOUR_FIGMA_API_KEY_HERE`

---

### Step 5: Install Playwright Browsers

Playwright needs browser binaries to run tests:

```bash
npx playwright install
```

This downloads Chromium, Firefox, and WebKit (takes a few minutes).

---

### Step 6: Restart Claude Code

**Important:** Close and reopen Claude Code (or reload the VS Code window) to load the new MCP servers.

---

### Step 7: Configure PW-Test

Open Claude Code in your project and run:

```
/pw-test-configure
```

You'll be prompted to set:
- **Local App URL**: Where your app runs locally (e.g., `http://localhost:3000`)
- **Dev URL**: Your staging/dev environment URL (optional)
- **Figma API Key**: Should auto-detect from MCP config
- **Artifacts Folder**: Where test screenshots/videos are saved
- **Stories Folder**: Where your story/requirements files are located

---

## Verify Installation

### Test 1: Check Commands Are Available

In Claude Code, type `/pw-test` and you should see autocomplete suggestions for all 8 commands.

### Test 2: Verify MCP Servers

Ask Claude:
```
Can you check if Figma and Playwright MCP servers are available?
```

You should see confirmation that both are detected.

### Test 3: Run a Quick Test

```
Use Playwright to navigate to https://example.com and take a screenshot
```

If a browser opens and takes a screenshot, Playwright MCP is working.

---

## Available Commands

After installation, you'll have these commands:

| Command | Purpose |
|---------|---------|
| `/pw-test-configure` | Set up URLs, API keys, artifact paths |
| `/pw-test-generate-tests` | Create tests from Figma + acceptance criteria |
| `/pw-test-run-tests` | Execute tests, capture screenshots/videos |
| `/pw-test-create-bug-stories` | Generate bug reports from failures |
| `/pw-test-generate-boundary-tests` | Auto-generate edge case tests |
| `/pw-test-view-results` | View test execution report |
| `/pw-test-rerun-failed` | Re-run only failed tests |
| `/pw-test-list-artifacts` | List all test artifacts |

---

## Typical Workflow

```
1. Complete development of a feature
2. /pw-test-generate-tests  →  Creates tests from story + Figma
3. /pw-test-run-tests       →  Runs tests, captures artifacts
4. If failures:
   /pw-test-create-bug-stories  →  Creates bug reports
5. Fix bugs, then:
   /pw-test-rerun-failed    →  Verify fixes
6. All green? Ready for review!
```

---

## Troubleshooting

### "MCP server not found" error

1. Check your settings.json syntax is valid JSON
2. Restart Claude Code after editing settings
3. Ensure Node.js is in your PATH

### "Figma API key invalid" error

1. Regenerate your token at [Figma Settings](https://www.figma.com/settings)
2. Make sure there are no extra spaces when copying
3. Verify the key is in your settings.json

### "Browser not found" error

Run this to reinstall browsers:
```bash
npx playwright install
```

### Commands not appearing

1. Verify files exist in `.claude/commands/`
2. Check file names start with `pw-test-`
3. Restart Claude Code

---

## File Locations Reference

| File | Purpose |
|------|---------|
| `pw-test/config.yaml` | Your PW-Test configuration |
| `pw-test/core/workflow.xml` | Workflow execution engine |
| `pw-test/workflows/` | All workflow definitions |
| `.claude/commands/pw-test-*.md` | Command entry points |
| `~/.claude/settings.json` | MCP server configuration |

---

## Need Help?

- Check `pw-test/docs/` for detailed documentation
- Review `pw-test/docs/setup-guide.md` for MCP troubleshooting
- See `pw-test/docs/examples.md` for usage examples
