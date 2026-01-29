# PW-Test Complete Walkthrough

A step-by-step guide from installation to generating your first bug story.

---

## Part 1: Installation (One-Time Setup)

### Step 1.1: Copy the Module

You received a folder called `pw-test-standalone`. Copy it to your project:

```bash
cd /path/to/your/project
cp -r /path/to/pw-test-standalone ./pw-test
```

Your project now looks like:
```
your-project/
├── pw-test/           ← You just added this
├── src/
├── package.json
└── ...
```

### Step 1.2: Install the Commands

```bash
mkdir -p .claude/commands
cp pw-test/commands/*.md .claude/commands/
```

Verify with:
```bash
ls .claude/commands/
```

You should see:
```
pw-test-configure.md
pw-test-create-bug-stories.md
pw-test-generate-boundary-tests.md
pw-test-generate-tests.md
pw-test-list-artifacts.md
pw-test-rerun-failed.md
pw-test-run-tests.md
pw-test-view-results.md
```

### Step 1.3: Get Your Figma API Key

1. Open https://www.figma.com/settings
2. Scroll to **Personal access tokens**
3. Click **Generate new token**
4. Name it "Claude Code" or similar
5. **Copy the token immediately** (it starts with `figd_`)
6. Save it somewhere - you'll need it in the next step

### Step 1.4: Configure MCP Servers

Open your Claude settings file in a text editor:

**macOS/Linux:**
```bash
nano ~/.claude/settings.json
```

**Windows:**
```
notepad %USERPROFILE%\.claude\settings.json
```

If the file doesn't exist, create it. Add this content (replace YOUR_FIGMA_KEY with your actual key):

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-figma"],
      "env": {
        "FIGMA_API_KEY": "figd_your_actual_key_here"
      }
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@anthropic/mcp-playwright"]
    }
  }
}
```

Save the file.

### Step 1.5: Install Playwright Browsers

```bash
npx playwright install
```

This downloads Chromium, Firefox, and WebKit. Takes 2-5 minutes.

### Step 1.6: Restart Claude Code

**Critical:** Close Claude Code completely and reopen it. The MCP servers won't load until you restart.

---

## Part 2: First-Time Configuration

### Step 2.1: Open Your Project in Claude Code

Open Claude Code in your project directory (the one with the `pw-test` folder).

### Step 2.2: Run Configure

Type this command:

```
/pw-test-configure
```

Claude will walk you through configuration:

```
┌─────────────────────────────────────────────────────────────┐
│ PW-Test Configuration                                        │
├─────────────────────────────────────────────────────────────┤
│ Current PW-Test Configuration:                               │
│                                                              │
│ | Setting           | Current Value            |            │
│ |-------------------|--------------------------|            │
│ | Local App URL     | http://localhost:3000    |            │
│ | Dev Instance URL  | (empty)                  |            │
│ | Figma API Key     | ****                     |            │
│ | Artifacts Folder  | {project-root}/pw-test-artifacts |    │
│ | Stories Folder    | {project-root}/stories   |            │
│                                                              │
│ Would you like to update any settings? [Y]es to update,     │
│ [S]kip to keep current settings                              │
└─────────────────────────────────────────────────────────────┘
```

**Answer the prompts:**

1. **Local App URL:** Enter where your app runs locally
   ```
   > http://localhost:3000
   ```

2. **Dev Instance URL:** Enter your staging/dev URL (or leave blank)
   ```
   > https://dev.mycompany.com
   ```

3. **Figma API Key:** Should auto-detect from MCP. If not, paste it.

4. **Artifacts Folder:** Where to save screenshots/videos
   ```
   > pw-test-artifacts
   ```

5. **Stories Folder:** Where your story/requirements files are
   ```
   > stories
   ```

Claude will verify MCP connections:

```
✓ Figma MCP connection validated
✓ Playwright MCP detected

Configuration saved!

Next steps:
- [GT] Generate Tests — create Playwright tests from a completed story
```

---

## Part 3: Generate Tests for a Story

### Step 3.1: Prepare Your Story

Make sure you have a story file with:
- Acceptance criteria
- Figma mockup link (optional but recommended)

Example story file (`stories/story-login-form.md`):

```markdown
# Story: Login Form

## Acceptance Criteria
- User can enter email and password
- Shows error for invalid credentials
- Redirects to dashboard on success
- "Forgot password" link is visible

## Figma
https://www.figma.com/file/abc123/Login-Page
```

### Step 3.2: Run Generate Tests

```
/pw-test-generate-tests
```

Claude will ask which story:

```
Which story would you like to generate tests for?
(Provide path or story ID)

> story-login-form
```

### Step 3.3: Watch the Magic

Claude will:

1. **Load the story:**
   ```
   Loading story: stories/story-login-form.md
   Found 4 acceptance criteria
   Found Figma link: https://www.figma.com/file/abc123/Login-Page
   ```

2. **Analyze Figma mockup:**
   ```
   Analyzing Figma mockups for login form...

   Figma Analysis Complete:
   - Screens Found: 3 (default, error state, loading)
   - UI Elements: 8 (email input, password input, submit button, etc.)
   - Expected States: error, success, loading
   ```

3. **Inspect your live app:**
   ```
   Which URL should I inspect?
   [L]ocal (http://localhost:3000) / [D]ev / [C]ustom

   > L

   Navigating to http://localhost:3000/login...
   Inspecting DOM...

   DOM Inspection Complete:
   | Element         | Selector                    | Type   |
   |-----------------|----------------------------|--------|
   | Email Input     | [data-testid="email"]      | input  |
   | Password Input  | [data-testid="password"]   | input  |
   | Submit Button   | [data-testid="login-btn"]  | button |
   | Forgot Password | a[href="/forgot-password"] | link   |
   ```

4. **Ask for custom scenarios:**
   ```
   Any specific test scenarios you'd like me to include?
   (Enter scenarios or press Enter to continue)

   > Test that password field masks characters
   ```

5. **Generate tests:**
   ```
   Generating 12 test scenarios:
   - 4 from acceptance criteria
   - 3 from Figma visual requirements
   - 4 boundary tests for input fields
   - 1 user-requested scenario

   ✓ Tests Generated Successfully!

   Test File: pw-test-artifacts/tests/story-login-form.spec.ts

   Next steps:
   - [RT] Run Tests — execute against your dev instance
   ```

---

## Part 4: Run the Tests

### Step 4.1: Execute Tests

```
/pw-test-run-tests
```

Claude asks which environment:

```
Which environment should tests run against?
[L] Local (http://localhost:3000)
[D] Dev (https://dev.mycompany.com)
[C] Custom URL

> L
```

### Step 4.2: Watch Tests Execute

```
Test Execution Configuration:
- Tests: 1 file, 12 test cases
- Target: http://localhost:3000
- Artifacts: pw-test-artifacts/story-login-form/

Proceed with test execution? [Y]es / [N]o

> Y

Running tests...
```

A browser window opens. You'll see it:
- Navigate to your app
- Fill in forms
- Click buttons
- Take screenshots

### Step 4.3: Review Results

```
Test Failures Detected

Results: 10 passed, 2 failed

Failed Tests:
1. login-form-error-message.spec.ts
   ✗ Error message should disappear after correcting input
   Evidence: screenshot-error-message-not-clearing.png

2. login-form-boundary.spec.ts
   ✗ Password field should accept 128 characters
   Evidence: screenshot-password-truncation.png

Next steps:
- [CB] Create Bug Stories - generate dev-compatible bug stories from failures
- [VR] View Results - see detailed test report
- [LA] List Artifacts - see all captured screenshots and videos
```

---

## Part 5: Create Bug Stories

### Step 5.1: Generate Bug Reports

```
/pw-test-create-bug-stories
```

Claude asks which results:

```
Which test results should I create bug stories from?
[L] Latest test run
[S] Specific story ID
[P] Provide test report path

> L
```

### Step 5.2: Bug Stories Generated

```
Found 2 test failures:
1. Error message not clearing after input correction
2. Password field truncating at 64 characters

Analyzing failures...

Bug Stories Created: 2

1. bug-story-login-form-001.md
   - Priority: Medium
   - Evidence: 2 artifacts

2. bug-story-login-form-002.md
   - Priority: High
   - Evidence: 1 artifact

Files saved to: stories/

Next steps:
- Take these bug stories to your dev workflow for fixes
- After fixes are implemented, run [RF] Rerun Failed to verify
```

### Step 5.3: Review the Bug Story

The generated bug story looks like this:

```markdown
# Bug: Error message does not clear after input correction

**Priority:** Medium
**Category:** UI Validation
**Related Story:** story-login-form
**Related AC:** AC-2 (Shows error for invalid credentials)

## Summary

When user enters invalid email, error message appears correctly.
However, after correcting the email format, the error message
remains visible instead of clearing.

## Steps to Reproduce

1. Navigate to http://localhost:3000/login
2. Enter "invalid-email" in the email field
3. Click Submit button
4. Observe error message appears
5. Correct email to "valid@email.com"
6. Observe error message still visible (BUG)

## Expected Behavior

Error message should disappear when user corrects the invalid input.

## Actual Behavior

Error message remains visible even after input is corrected.

## Evidence

- Screenshot: [error-message-not-clearing.png](pw-test-artifacts/story-login-form/screenshots/error-message-not-clearing.png)
- Video: [login-error-flow.webm](pw-test-artifacts/story-login-form/videos/login-error-flow.webm)

## Technical Details

**Test:** login-form-error-message.spec.ts:test-error-clearing
**Failure Message:**
```
Expected: element [data-testid="error-msg"] to not be visible
Received: element is visible
```

## Tasks

- [ ] Investigate root cause
- [ ] Implement fix
- [ ] Verify fix with PW-Test rerun

---
_Generated by PW-Test_
```

---

## Part 6: After Fixes

### Step 6.1: Developer Fixes the Bug

The developer reads the bug story, sees exactly what's wrong, and fixes the code.

### Step 6.2: Rerun Failed Tests

```
/pw-test-rerun-failed
```

```
Found 2 previously failed tests:
1. Error message should disappear after correcting input
2. Password field should accept 128 characters

Which environment should tests run against?
[L] Local / [D] Dev / [C] Custom

> L

Re-running 2 tests...

Rerun Results:

| Test                    | Previous | Now    | Status |
|-------------------------|----------|--------|--------|
| Error message clearing  | FAILED   | PASSED | ✓ Fixed |
| Password 128 chars      | FAILED   | PASSED | ✓ Fixed |

All previously failed tests now pass!
```

---

## Summary: The Complete Flow

```
┌─────────────────────────────────────────────────────────────┐
│  INSTALLATION (one-time)                                     │
│  1. Copy pw-test folder to project                          │
│  2. Copy commands to .claude/commands/                       │
│  3. Get Figma API key                                        │
│  4. Configure MCP servers in settings.json                   │
│  5. npx playwright install                                   │
│  6. Restart Claude Code                                      │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  FIRST RUN                                                   │
│  /pw-test-configure                                          │
│  → Set URLs, verify MCP connections                          │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  FOR EACH STORY                                              │
│                                                              │
│  /pw-test-generate-tests                                     │
│  → Analyzes Figma + story → Creates test file               │
│                                                              │
│  /pw-test-run-tests                                          │
│  → Runs tests → Captures screenshots/videos                  │
│                                                              │
│  If failures:                                                │
│    /pw-test-create-bug-stories                               │
│    → Creates detailed bug reports with evidence              │
│                                                              │
│  After fixes:                                                │
│    /pw-test-rerun-failed                                     │
│    → Verifies fixes work                                     │
│                                                              │
│  All green? → Story is ready for review!                     │
└─────────────────────────────────────────────────────────────┘
```

---

## Quick Reference

| Command | When to Use |
|---------|-------------|
| `/pw-test-configure` | First time setup |
| `/pw-test-generate-tests` | After dev completes a story |
| `/pw-test-run-tests` | To execute tests |
| `/pw-test-create-bug-stories` | When tests fail |
| `/pw-test-rerun-failed` | After bugs are fixed |
| `/pw-test-view-results` | To see test report |
| `/pw-test-list-artifacts` | To find screenshots/videos |

---

*Questions? Check `pw-test/docs/` for detailed documentation.*
