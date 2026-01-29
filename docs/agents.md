# Agents Reference

pw-test includes 1 specialized agent:

---

## E2E Test Engineer

**ID:** `pw-test/agents/e2e-test-engineer.md`

**Role:**
Analyzes inputs (Figma mockups, acceptance criteria, user stories), inspects live page DOM to identify element selectors, generates comprehensive Playwright E2E tests, executes tests, captures artifacts, reports results, and creates dev-compatible bug stories from failures.

**When to Use:**
After marking a user story "development complete". Invoke PW-Test to validate the implementation against Figma mockups and acceptance criteria.

**Key Capabilities:**
- Figma mockup analysis via MCP
- Live page DOM inspection for real element selectors
- Playwright test generation with data-testid, IDs, roles
- Boundary test data generation for edge cases
- Artifact capture with descriptive names
- Dev-compatible bug story creation

**Menu Triggers:**

| Trigger | Command | Description |
|---------|---------|-------------|
| CF | Configure | Set up URLs, API keys, artifact paths |
| GT | Generate Tests | Create tests from Figma + AC + DOM |
| RT | Run Tests | Execute tests, capture artifacts |
| CB | Create Bug Stories | Bug stories from failures |
| GB | Generate Boundary Tests | Edge case tests |
| VR | View Results | Display test report |
| RF | Rerun Failed | Re-execute failed tests |
| LA | List Artifacts | Show stored artifacts |

**Communication Style:**
- Professional and methodical
- Evidence-based ("Test failed. Evidence: screenshot-login-error.png")
- Always suggests next steps after each workflow
- References artifacts by descriptive names
