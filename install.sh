#!/bin/bash

# PW-Test Standalone Installation Script
# This script installs the PW-Test module to your project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║          PW-Test Standalone Installation                   ║${NC}"
echo -e "${BLUE}║     Playwright E2E Test Generation for Claude Code         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if target directory is provided
if [ -z "$1" ]; then
    echo -e "${YELLOW}Usage: ./install.sh /path/to/your/project${NC}"
    echo ""
    echo "This will install pw-test to the specified project directory."
    exit 1
fi

TARGET_DIR="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Verify target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}Error: Target directory does not exist: $TARGET_DIR${NC}"
    exit 1
fi

echo -e "${BLUE}Installing to: ${TARGET_DIR}${NC}"
echo ""

# Step 1: Copy pw-test module
echo -e "${YELLOW}[1/4] Copying pw-test module...${NC}"
mkdir -p "$TARGET_DIR/pw-test"
cp -r "$SCRIPT_DIR/core" "$TARGET_DIR/pw-test/"
cp -r "$SCRIPT_DIR/workflows" "$TARGET_DIR/pw-test/"
cp -r "$SCRIPT_DIR/agents" "$TARGET_DIR/pw-test/"
cp -r "$SCRIPT_DIR/docs" "$TARGET_DIR/pw-test/"
cp -r "$SCRIPT_DIR/templates" "$TARGET_DIR/pw-test/" 2>/dev/null || true
cp "$SCRIPT_DIR/config.yaml" "$TARGET_DIR/pw-test/"
cp "$SCRIPT_DIR/README.md" "$TARGET_DIR/pw-test/"
echo -e "${GREEN}✓ Module copied${NC}"

# Step 2: Copy commands
echo -e "${YELLOW}[2/4] Installing commands...${NC}"
mkdir -p "$TARGET_DIR/.claude/commands"
cp "$SCRIPT_DIR/commands/"*.md "$TARGET_DIR/.claude/commands/"
echo -e "${GREEN}✓ Commands installed (8 commands)${NC}"

# Step 3: Create artifacts directory
echo -e "${YELLOW}[3/4] Creating artifacts directory...${NC}"
mkdir -p "$TARGET_DIR/pw-test-artifacts"
mkdir -p "$TARGET_DIR/pw-test-artifacts/tests"
mkdir -p "$TARGET_DIR/pw-test-artifacts/screenshots"
mkdir -p "$TARGET_DIR/pw-test-artifacts/videos"
echo -e "${GREEN}✓ Artifacts directory created${NC}"

# Step 4: Display next steps
echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║           Installation Complete!                           ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Next Steps:${NC}"
echo ""
echo "1. Configure MCP servers in your Claude Code settings:"
echo ""
echo -e "${YELLOW}   Add to ~/.claude/settings.json or .claude/settings.json:${NC}"
echo ""
echo '   {
     "mcpServers": {
       "figma": {
         "command": "npx",
         "args": ["-y", "@anthropic/mcp-figma"],
         "env": {
           "FIGMA_API_KEY": "YOUR_FIGMA_API_KEY"
         }
       },
       "playwright": {
         "command": "npx",
         "args": ["-y", "@anthropic/mcp-playwright"]
       }
     }
   }'
echo ""
echo "2. Install Playwright browsers:"
echo -e "${YELLOW}   npx playwright install${NC}"
echo ""
echo "3. Get your Figma API key:"
echo "   - Go to https://www.figma.com/settings"
echo "   - Generate a new Personal Access Token"
echo ""
echo "4. Configure pw-test by running:"
echo -e "${YELLOW}   /pw-test-configure${NC}"
echo ""
echo "5. Start generating tests:"
echo -e "${YELLOW}   /pw-test-generate-tests${NC}"
echo ""
echo -e "${BLUE}Documentation: ${TARGET_DIR}/pw-test/README.md${NC}"
echo ""
