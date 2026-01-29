# Examples & Use Cases

This section provides practical examples for using PW-Test: Playwright Test Suite.

---

## Example Workflows

### Example 1: First-Time Setup

```
> [CF] Configure
> Local URL: http://localhost:3000
> Dev URL: https://dev.myapp.com
> Figma API key: ****
> Artifacts: pw-test-artifacts

Configuration saved. Figma MCP connection validated.
Next: [GT] Generate Tests
```

### Example 2: Generate and Run Tests for a Story

```
> [GT] Generate Tests
> Story: story-login-form

Analyzing Figma mockups for login form...
Inspecting DOM at http://localhost:3000/login...
Found 5 input elements with selectors.

Any specific test scenarios? (or press enter to continue)
> Test that error messages disappear after correction

Generating 14 test scenarios:
- 6 from acceptance criteria
- 3 from Figma visual requirements
- 4 boundary tests for input fields
- 1 user-requested scenario

Next: [RT] Run Tests
```

### Example 3: The Fix Loop

```
> [RT] Run Tests

Running 14 tests...
Passed: 12  Failed: 2

Failures:
1. login-form-error-message.spec.ts — Error message not clearing
   Evidence: screenshot-login-error-not-cleared.png
2. login-form-boundary.spec.ts — Password truncated at 64 chars
   Evidence: screenshot-password-truncation.png

Next: [CB] Create Bug Stories

> [CB] Create Bug Stories

Created 2 bug stories:
1. bug-login-error-message-not-clearing.md
2. bug-password-truncation-64-chars.md

Take these to your dev workflow for fixes, then [RF] Rerun Failed.

> [RF] Rerun Failed

Re-running 2 failed tests...
Previously failed: 2  Now passing: 2  Still failing: 0

All previously failed tests now pass!
```

---

## Common Scenarios

### Scenario: Testing Multiple Stories
Run generate-tests and run-tests for each story independently. Artifacts are organized by story ID.

### Scenario: Boundary Testing Only
Skip generate-tests and go directly to `[GB] Generate Boundary Tests` to focus on input edge cases for a specific page.

### Scenario: Reviewing Artifacts for a Team Discussion
Run `[LA] List Artifacts` to get paths to specific screenshots and videos for referencing in team conversations.

---

## Tips & Tricks

- **Run configure first** — PW-Test needs Figma MCP and target URLs before anything else
- **Let the agent inspect the DOM** — real selectors beat guessed ones
- **Use the human checkpoint** — when generate-tests asks for specific scenarios, add the edge cases you're worried about
- **Descriptive artifact names** — artifacts are named by what they show, making them easy to reference
- **Bug stories match dev format** — hand them directly to the dev workflow without reformatting

---

## Troubleshooting

### Common Issues

**Figma MCP connection failed**
- Verify your API key is correct
- Re-run `[CF] Configure` to update
- Check that the Figma MCP server is available

**Playwright MCP not responding**
- Ensure the Playwright MCP server is running
- Check that the target URL is accessible
- Verify no firewall is blocking the connection

**No selectors found during DOM inspection**
- Ensure the target page is fully loaded at the target URL
- Check that elements have data-testid attributes (recommended)
- The agent will fall back to IDs, roles, and other stable selectors

**Bug stories not matching dev format**
- Review the bug story output files
- Compare against your expected story format
- Report format mismatches as issues

---

## Getting More Help

- Review the README.md in the pw-test folder
- Check module configuration in config.yaml
- Verify all commands are properly installed in .claude/commands/
