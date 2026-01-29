# Getting Started with PW-Test

Welcome to pw-test! This guide will help you get up and running.

> **First time?** Start with the [Setup Guide](setup-guide.md) for complete MCP installation and configuration instructions.

---

## What This Module Does

PW-Test is an automated QA bridge that takes completed user stories and generates comprehensive Playwright E2E tests. It analyzes Figma mockups, inspects the live page DOM for real element selectors, generates tests, executes them, captures artifacts (screenshots, videos), and creates dev-compatible bug stories when tests fail.

---

## Installation

If you haven't installed the module yet, see the main [README](../README.md) for installation instructions.

You'll configure:
- **Local application URL** — where your app runs locally
- **Dev instance URL** — your staging environment (optional)
- **Figma API key** — required for mockup analysis
- **Artifact storage path** — where screenshots/videos are saved
- **Story files location** — where your story/requirements files live

---

## First Steps

### 1. Configure (one-time)

Run the configure workflow to set up your environment:

```
[CF] Configure
```

This validates your Figma MCP connection and stores your settings.

### 2. Generate Tests

After marking a story "development complete", generate tests:

```
[GT] Generate Tests
```

Provide the story reference. The agent will:
- Extract Figma mockups and acceptance criteria
- Navigate to your app and inspect the DOM
- Ask if you want specific test scenarios
- Generate comprehensive Playwright test files

### 3. Run Tests

Execute the generated tests:

```
[RT] Run Tests
```

Tests run against your target URL. Screenshots and videos are captured with descriptive names.

### 4. Handle Failures

If tests fail, create bug stories:

```
[CB] Create Bug Stories
```

Bug stories are formatted in a dev-ready format for seamless handoff to your development workflow.

### 5. Verify Fixes

After the dev agent fixes issues, rerun only failed tests:

```
[RF] Rerun Failed
```

---

## Common Use Cases

### Standard QA Flow
Configure → Generate Tests → Run Tests → (if failures) Create Bug Stories → Fix → Rerun Failed

### Boundary Testing
Run `[GB] Generate Boundary Tests` to automatically create edge case tests for input fields.

### Artifact Review
Run `[LA] List Artifacts` to see all screenshots, videos, and reports for a story.

---

## What's Next?

- Check out the [Agents Reference](agents.md) to learn about the E2E Test Engineer
- Browse the [Workflows Reference](workflows.md) to see all available commands
- See [Examples](examples.md) for real-world usage

---

## Need Help?

If you run into issues:
1. Check the troubleshooting section in examples.md
2. Review your module configuration (`[CF] Configure`)
3. Verify Figma MCP and Playwright MCP are available
4. Review the setup-guide.md for MCP troubleshooting
