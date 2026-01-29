# Workflows Reference

pw-test includes 8 workflows organized in three tiers:

---

## Core Workflows (Essential)

### configure

**Trigger:** `[CF]`
**Purpose:** Set up Figma MCP connection, target URLs, API keys, and artifact paths.
**When to Use:** First time setup, or when configuration needs updating.
**Key Steps:** Load existing config, validate Figma MCP, set URLs, set artifact paths, save.
**Agent:** E2E Test Engineer

---

### generate-tests

**Trigger:** `[GT]`
**Purpose:** Create Playwright E2E tests from Figma mockups, acceptance criteria, and live DOM inspection.
**When to Use:** After a story is marked "development complete."
**Key Steps:** Load story, analyze Figma mockups, inspect DOM for selectors, ask user for specific scenarios, generate .spec.ts files.
**Agent:** E2E Test Engineer

---

### run-tests

**Trigger:** `[RT]`
**Purpose:** Execute Playwright tests and capture artifacts (screenshots, videos).
**When to Use:** After generating tests with `[GT]`.
**Key Steps:** Load test files, execute via Playwright MCP, capture artifacts with descriptive names, generate test report.
**Agent:** E2E Test Engineer

---

### create-bug-stories

**Trigger:** `[CB]`
**Purpose:** Generate dev-compatible bug stories from test failures.
**When to Use:** After test execution when failures are detected.
**Key Steps:** Load failures from report, analyze each failure, map artifacts, generate bug story files.
**Agent:** E2E Test Engineer

---

## Feature Workflows (Specialized)

### generate-boundary-tests

**Trigger:** `[GB]`
**Purpose:** Auto-generate edge case and boundary tests for input fields.
**When to Use:** To catch edge cases that developers might miss (min/max lengths, special characters, etc.).
**Key Steps:** Inspect DOM inputs, derive boundary values, generate test data, create boundary .spec.ts files.
**Agent:** E2E Test Engineer

---

### view-results

**Trigger:** `[VR]`
**Purpose:** Display detailed test execution report with artifact links.
**When to Use:** To review test results and reference specific artifacts.
**Key Steps:** Load report, display pass/fail summary, show failure details with artifacts.
**Agent:** E2E Test Engineer

---

### rerun-failed

**Trigger:** `[RF]`
**Purpose:** Re-execute only previously failed tests to verify fixes.
**When to Use:** After the dev agent has addressed bug stories.
**Key Steps:** Load previous report, identify failures, re-execute only those tests, compare results.
**Agent:** E2E Test Engineer

---

## Utility Workflows (Support)

### list-artifacts

**Trigger:** `[LA]`
**Purpose:** Show all stored artifacts for a story with paths.
**When to Use:** When you need to reference specific screenshots/videos in discussions.
**Key Steps:** Get story reference, scan artifact folder, display organized listing.
**Agent:** E2E Test Engineer
