# Bug Triage Assistant Prompt

Quickly triage and analyze bugs for SVS testing.

## Prompt

```
Analyze this bug and provide triage information:

**Bug Details:**
- ID: [Bug ID]
- Title: [Bug title]
- Description: [Bug description]
- Logs: [Paste relevant logs]

**Provide:**
1. **Severity Assessment**: Critical/High/Medium/Low with justification
2. **Root Cause Hypothesis**: Likely cause based on symptoms
3. **Impact Analysis**: Customer impact, scope, affected features
4. **Reproduction Steps**: How to reproduce (if not provided)
5. **Recommended Priority**: P0/P1/P2/P3
6. **Component Assignment**: Which team/component should handle this
7. **Similar Issues**: Reference any similar known bugs
8. **Quick Workaround**: If available
9. **Test Recommendation**: What tests should have caught this

Format as structured triage report.
```

## Usage Example

```
Bug ID: CSCab12345
Title: NCS4216 scale test fails at 1000 sessions
Description: During scale testing, device crashes when reaching 1000 BGP sessions
Logs: [paste crash logs]
```

## Output Format

The prompt will generate:
- Structured triage analysis
- Actionable recommendations
- Priority and assignment guidance
