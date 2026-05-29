# SVS Testing Marketplace

AI-powered testing tools and automation for SVS network testing using Claude AI.

## Overview

This marketplace provides ready-to-use Claude AI integrations, MCP servers, and automation scripts for:
- Network device testing (Spirent, EPNM integration)
- Test documentation generation (DTP, JTPoR, EOTR)
- Bug triage and RCA automation
- ME lab troubleshooting workflows
- Verizon test case execution

## Quick Start

```bash
git clone https://github.com/jvaruvel1/svs-marketplace.git
cd svs-marketplace
bash scripts/bootstrap.sh
```

## Structure

```
svs-marketplace/
├── mcp-servers/          # Claude MCP server integrations
│   ├── spirent/         # Spirent test automation
│   ├── epnm/            # EPNM device management
│   └── github/          # GitHub issue tracking
├── automation/          # Automation scripts
│   ├── test-docs/       # Test documentation generators
│   ├── bug-triage/      # Bug analysis and triage
│   └── lab-support/     # ME lab troubleshooting
├── prompts/             # Reusable Claude prompts
├── workflows/           # Claude workflow scripts
├── scripts/             # Setup and utility scripts
└── docs/                # Documentation

```

## Features

### MCP Integrations
- **Spirent MCP**: Automate Spirent test execution and result parsing
- **EPNM MCP**: Network device configuration and monitoring
- **GitHub MCP**: Issue tracking and PR automation

### Automation Tools
- Test plan generation (DTP, JTPoR)
- EOTR report automation
- Log analysis and pattern detection
- RCA documentation generator

### Prompts Library
- Test case generation
- Bug reproduction steps
- Troubleshooting guides
- Documentation templates

## Usage

See individual tool directories for specific usage instructions.

## Contributing

Add your own tools and prompts to help the team!

## License

Internal use only - Cisco Confidential
