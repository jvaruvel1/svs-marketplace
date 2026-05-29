#!/bin/bash

set -e

echo "======================================"
echo "SVS Marketplace Bootstrap"
echo "======================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running from correct directory
if [ ! -f "scripts/bootstrap.sh" ]; then
    echo "Error: Please run this script from the svs-marketplace root directory"
    exit 1
fi

echo -e "${BLUE}Checking prerequisites...${NC}"

# Check for required tools
command -v node >/dev/null 2>&1 || { echo -e "${YELLOW}Warning: Node.js not found. MCP servers will require Node.js.${NC}"; }
command -v python3 >/dev/null 2>&1 || { echo -e "${YELLOW}Warning: Python3 not found. Some automation scripts will require Python.${NC}"; }
command -v gh >/dev/null 2>&1 || { echo -e "${YELLOW}Warning: GitHub CLI not found. GitHub MCP will require it.${NC}"; }

echo ""
echo -e "${BLUE}Setting up directory structure...${NC}"
mkdir -p mcp-servers/{spirent,epnm,github}
mkdir -p automation/{test-docs,bug-triage,lab-support}
mkdir -p prompts workflows scripts docs
echo -e "${GREEN}✓ Directory structure created${NC}"

echo ""
echo -e "${BLUE}Creating sample files...${NC}"

# Create sample prompt
if [ ! -f "prompts/test-plan-generator.md" ]; then
    cat > prompts/test-plan-generator.md << 'EOF'
# Test Plan Generator Prompt

Use this prompt to generate comprehensive test plans for network testing.

## Prompt

```
Generate a detailed test plan for [FEATURE/PROJECT] with the following:

**Context:**
- Feature: [Describe feature]
- Platform: [NCS platform version]
- Customer: [Verizon/Other]
- Timeline: [Test timeline]

**Requirements:**
1. Test Objectives
2. Test Scope (In-scope and Out-of-scope)
3. Test Approach and Strategy
4. Test Environment Setup
5. Test Cases (Functional, Scale, Performance, Negative)
6. Entry and Exit Criteria
7. Risk Assessment
8. Dependencies
9. Test Deliverables

Format as DTP (Detailed Test Plan) document.
```

## Usage

1. Copy the prompt
2. Replace placeholders with actual values
3. Run in Claude
4. Review and customize output
EOF
    echo -e "${GREEN}✓ Created sample prompt: prompts/test-plan-generator.md${NC}"
fi

# Create sample automation script
if [ ! -f "automation/test-docs/generate-dtp.sh" ]; then
    cat > automation/test-docs/generate-dtp.sh << 'EOF'
#!/bin/bash

# DTP Generator using Claude
# Usage: ./generate-dtp.sh "Feature Name" "NCS Version"

FEATURE=$1
VERSION=$2

if [ -z "$FEATURE" ] || [ -z "$VERSION" ]; then
    echo "Usage: ./generate-dtp.sh 'Feature Name' 'NCS Version'"
    exit 1
fi

echo "Generating DTP for: $FEATURE on $VERSION"
echo "Use Claude with the prompt from ../../prompts/test-plan-generator.md"
EOF
    chmod +x automation/test-docs/generate-dtp.sh
    echo -e "${GREEN}✓ Created automation script: automation/test-docs/generate-dtp.sh${NC}"
fi

# Create MCP server README
if [ ! -f "mcp-servers/README.md" ]; then
    cat > mcp-servers/README.md << 'EOF'
# MCP Servers

Model Context Protocol servers for Claude integration.

## Available Servers

### Spirent MCP
Integrate Spirent test automation with Claude.

**Setup:** See `spirent/README.md`

### EPNM MCP
Connect Claude to Cisco EPNM for device management.

**Setup:** See `epnm/README.md`

### GitHub MCP
Automate GitHub operations (issues, PRs, projects).

**Setup:** See `github/README.md`

## Installation

Each MCP server has its own setup instructions. Generally:

1. Navigate to the server directory
2. Install dependencies: `npm install` or `pip install -r requirements.txt`
3. Configure credentials
4. Add to Claude config: `~/.claude/config.json`

## Adding to Claude

Add to your Claude config:

```json
{
  "mcpServers": {
    "spirent": {
      "command": "node",
      "args": ["/path/to/svs-marketplace/mcp-servers/spirent/index.js"]
    }
  }
}
```
EOF
    echo -e "${GREEN}✓ Created MCP servers README${NC}"
fi

echo ""
echo -e "${GREEN}======================================"
echo "Bootstrap Complete!"
echo "======================================${NC}"
echo ""
echo "Next steps:"
echo "1. Explore the directory structure"
echo "2. Review sample prompts in prompts/"
echo "3. Set up MCP servers in mcp-servers/"
echo "4. Add your own automation scripts"
echo ""
echo "Documentation: docs/"
echo "Repository: https://github.com/jvaruvel1/svs-marketplace"
echo ""
