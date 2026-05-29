# Getting Started with SVS Marketplace

## Installation

```bash
git clone https://github.com/jvaruvel1/svs-marketplace.git
cd svs-marketplace
bash scripts/bootstrap.sh
```

## Quick Start Guide

### 1. Using Prompts

Navigate to `prompts/` directory for ready-to-use Claude prompts:

- **test-plan-generator.md**: Generate DTP, JTPoR documents
- **bug-triage.md**: Triage and analyze bugs quickly
- **me-lab-troubleshoot.md**: Systematic ME lab troubleshooting

**How to use:**
1. Open a prompt file
2. Copy the template
3. Fill in your specific details
4. Paste into Claude
5. Review and customize the output

### 2. Setting Up MCP Servers

MCP (Model Context Protocol) servers connect Claude to external tools.

**Available integrations:**
- Spirent test automation
- EPNM device management
- GitHub issue tracking

See `mcp-servers/README.md` for setup instructions.

### 3. Running Automation Scripts

Located in `automation/` directory:

```bash
# Generate test documentation
./automation/test-docs/generate-dtp.sh "Feature Name" "NCS Version"

# More scripts coming soon!
```

### 4. Creating Your Own Tools

#### Adding a new prompt:
1. Create a markdown file in `prompts/`
2. Include prompt template and usage examples
3. Commit and push

#### Adding an automation script:
1. Create script in appropriate `automation/` subdirectory
2. Make it executable: `chmod +x script.sh`
3. Add usage documentation
4. Commit and push

#### Adding an MCP server:
1. Create directory in `mcp-servers/`
2. Implement MCP protocol
3. Add README with setup instructions
4. Document in main `mcp-servers/README.md`

## Project Structure

```
svs-marketplace/
├── README.md                    # Main documentation
├── mcp-servers/                 # Claude MCP integrations
│   ├── spirent/                # Spirent automation
│   ├── epnm/                   # EPNM management
│   └── github/                 # GitHub integration
├── automation/                  # Automation scripts
│   ├── test-docs/              # Test doc generators
│   ├── bug-triage/             # Bug analysis tools
│   └── lab-support/            # ME lab tools
├── prompts/                     # Reusable Claude prompts
├── workflows/                   # Claude workflow scripts
├── scripts/                     # Setup utilities
└── docs/                        # Documentation
```

## Next Steps

1. **Explore existing prompts**: Start with the prompts in `prompts/`
2. **Try a simple automation**: Run test documentation generation
3. **Set up one MCP server**: Start with GitHub MCP
4. **Share your tools**: Add your own prompts and scripts
5. **Train the team**: Share useful prompts with colleagues

## Support

For issues or questions:
- Check documentation in `docs/`
- Review examples in `prompts/`
- Contact: jvaruvel@cisco.com

## Contributing

Contributions welcome! Add your:
- Testing prompts
- Automation scripts
- MCP integrations
- Documentation improvements

Just commit and push to share with the team.
