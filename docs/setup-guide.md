# PW-Test Setup Guide

Complete setup instructions for the PW-Test module, including MCP configuration and initialization.

---

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [MCP Server Setup](#mcp-server-setup)
   - [Figma MCP](#figma-mcp)
   - [Playwright MCP](#playwright-mcp)
3. [Connecting MCPs to Claude Code](#connecting-mcps-to-claude-code)
4. [Module Installation](#module-installation)
5. [Configuration](#configuration)
6. [Verification](#verification)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before setting up PW-Test, ensure you have:

- [ ] **Node.js** v18+ installed (`node --version`)
- [ ] **npm** or **pnpm** package manager
- [ ] **Claude Code** CLI installed and working
- [ ] **Figma account** with API access
- [ ] **Target application** running locally or on a dev server

---

## MCP Server Setup

PW-Test requires two MCP (Model Context Protocol) servers:

| MCP Server | Purpose | Required For |
|------------|---------|--------------|
| **Figma MCP** | Fetches design mockups and specifications | `generate-tests` workflow |
| **Playwright MCP** | Browser automation and test execution | `run-tests`, `rerun-failed` workflows |

### Figma MCP

#### 1. Get Your Figma API Key

1. Go to [Figma Account Settings](https://www.figma.com/settings)
2. Scroll to **Personal access tokens**
3. Click **Generate new token**
4. Name it (e.g., "Claude Code PW-Test")
5. Copy the token — you won't see it again

#### 2. Install Figma MCP

**Option A: NPX (recommended)**
```bash
npx @anthropic/mcp-figma
```

**Option B: Global install**
```bash
npm install -g @anthropic/mcp-figma
```

#### Reference Documentation
- [Figma API Documentation](https://www.figma.com/developers/api)
- [MCP Figma Server (npm)](https://www.npmjs.com/package/@anthropic/mcp-figma)

---

### Playwright MCP

#### 1. Install Playwright MCP

**Option A: NPX (recommended)**
```bash
npx @anthropic/mcp-playwright
```

**Option B: Global install**
```bash
npm install -g @anthropic/mcp-playwright
```

#### 2. Install Playwright Browsers

Playwright needs browser binaries:

```bash
npx playwright install
```

This installs Chromium, Firefox, and WebKit browsers.

#### Reference Documentation
- [Playwright Documentation](https://playwright.dev/docs/intro)
- [MCP Playwright Server (npm)](https://www.npmjs.com/package/@anthropic/mcp-playwright)

---

## Connecting MCPs to Claude Code

MCPs are configured in Claude Code's settings file.

### Locate Your Settings File

| Platform | Location |
|----------|----------|
| **macOS** | `~/.config/claude-code/settings.json` or `~/Library/Application Support/Claude Code/settings.json` |
| **Windows** | `%APPDATA%\Claude Code\settings.json` |
| **Linux** | `~/.config/claude-code/settings.json` |

**Or use Claude Code's built-in command:**
```
/settings
```

### Add MCP Server Configuration

Edit your settings file to include both MCP servers:

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["@anthropic/mcp-figma"],
      "env": {
        "FIGMA_API_KEY": "figd_YOUR_API_KEY_HERE"
      }
    },
    "playwright": {
      "command": "npx",
      "args": ["@anthropic/mcp-playwright"]
    }
  }
}
```

### Alternative: Project-Level Configuration

For project-specific MCP configuration, create `.claude/mcp.json` in your project root:

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["@anthropic/mcp-figma"],
      "env": {
        "FIGMA_API_KEY": "figd_YOUR_API_KEY_HERE"
      }
    },
    "playwright": {
      "command": "npx",
      "args": ["@anthropic/mcp-playwright"]
    }
  }
}
```

### Verify MCP Connection

After configuring, restart Claude Code and verify:

1. **Check available tools** — You should see Figma and Playwright tools listed
2. **Test Figma MCP:**
   ```
   Can you fetch data from this Figma file? [paste a Figma URL]
   ```
3. **Test Playwright MCP:**
   ```
   Navigate to https://example.com and take a screenshot
   ```

---

## Module Installation

### Quick Installation

1. Copy the `pw-test` folder to your project root
2. Copy the commands from `pw-test/commands/` to your `.claude/commands/` directory
3. Run the configure workflow (see next section)

---

## Configuration

### Run the Configure Workflow

Invoke the configuration workflow:

```
/pw-test-configure
```

Or select `[CF] Configure` from the pw-test menu.

### Configuration Values

You'll be prompted for:

| Setting | Description | Example |
|---------|-------------|---------|
| **Local App URL** | Where your app runs locally | `http://localhost:3000` |
| **Dev Instance URL** | Staging/dev environment URL | `https://dev.yourapp.com` |
| **Figma API Key** | Your Figma personal access token | `figd_WxY5Jeg...` |
| **Artifacts Folder** | Where test artifacts are stored | `{project-root}/dev-test-docs` |
| **Stories Folder** | Where story/requirements files live | Path to CSV or story folder |

### Configuration File Location

Settings are stored in:
```
pw-test/config.yaml
```

Example config:
```yaml
target_url_local: "http://localhost:3000"
target_url_dev: "https://dev.yourapp.com"
figma_api_key: "figd_YOUR_API_KEY"
artifacts_folder: "{project-root}/pw-test-artifacts"
stories_folder: "{project-root}/stories"
```

---

## Verification

### Complete Setup Checklist

Run through this checklist to verify everything is working:

#### 1. MCP Servers Running
- [ ] Figma MCP responds to file requests
- [ ] Playwright MCP can navigate to URLs and take screenshots

#### 2. Configuration Complete
- [ ] `config.yaml` has all values populated
- [ ] Artifacts folder exists and is writable
- [ ] Stories folder path is valid

#### 3. Test the Full Flow

**Quick smoke test:**

1. **Navigate test:**
   ```
   Use Playwright to navigate to [your local URL] and take a screenshot
   ```

2. **Figma test:**
   ```
   Fetch the Figma data for [a Figma file URL you have access to]
   ```

3. **Workflow test:**
   ```
   /pw-test-list-artifacts
   ```

---

## Troubleshooting

### MCP Not Detected

**Symptoms:** Claude says "Playwright MCP not available" or "Figma MCP not detected"

**Solutions:**
1. Verify settings.json has correct MCP configuration
2. Restart Claude Code after editing settings
3. Check that npx can run the MCP package: `npx @anthropic/mcp-playwright --help`
4. Ensure Node.js is in your PATH

### Figma API Key Invalid

**Symptoms:** "401 Unauthorized" or "Invalid token" errors

**Solutions:**
1. Regenerate your Figma API key
2. Ensure the key is correctly copied (no extra spaces)
3. Verify the key has access to the files you're trying to fetch

### Playwright Browser Issues

**Symptoms:** "Browser not found" or "Executable doesn't exist"

**Solutions:**
```bash
# Reinstall browsers
npx playwright install

# Install system dependencies (Linux)
npx playwright install-deps
```

### Artifacts Folder Permission Errors

**Symptoms:** "Cannot write to directory" errors

**Solutions:**
1. Ensure the artifacts folder exists
2. Check write permissions on the folder
3. Use an absolute path in config.yaml

### Configuration Not Loading

**Symptoms:** Workflows use default values instead of your config

**Solutions:**
1. Check `pw-test/config.yaml` exists
2. Verify YAML syntax is valid (no tabs, proper indentation)
3. Ensure no quotes issues with paths containing spaces

---

## Quick Reference

### Workflow Commands

| Command | Purpose |
|---------|---------|
| `/pw-test-configure` | Set up or update configuration |
| `/pw-test-generate-tests` | Create tests from a story |
| `/pw-test-run-tests` | Execute tests |
| `/pw-test-view-results` | See test report |
| `/pw-test-rerun-failed` | Rerun only failed tests |
| `/pw-test-create-bug-stories` | Create bug reports from failures |
| `/pw-test-list-artifacts` | List stored artifacts |
| `/pw-test-generate-boundary-tests` | Generate edge case tests |

### Key File Locations

| File | Purpose |
|------|---------|
| `pw-test/config.yaml` | Module configuration |
| `pw-test-artifacts/tests/{story}/` | Test files and artifacts per story |
| `~/.config/claude-code/settings.json` | MCP server configuration |

---

## Additional Resources

- [Playwright Test Documentation](https://playwright.dev/docs/test-intro)
- [Figma REST API Reference](https://www.figma.com/developers/api)
- [Model Context Protocol (MCP) Specification](https://modelcontextprotocol.io/)
- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
