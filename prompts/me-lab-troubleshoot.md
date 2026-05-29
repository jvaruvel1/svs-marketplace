# ME Lab Troubleshooting Prompt

Systematic troubleshooting guide for Verizon ME lab issues.

## Prompt

```
Help troubleshoot this ME lab issue:

**Issue Details:**
- Symptom: [What's failing]
- Environment: [NCS platform, version, topology]
- When it started: [Timeline]
- Recent changes: [Any config/software changes]
- Error messages: [Paste errors]
- Logs: [Relevant logs]

**Provide systematic troubleshooting:**
1. **Initial Assessment**: What the symptoms indicate
2. **Verification Steps**: Quick checks to confirm the issue
3. **Data Collection**: What logs/outputs to gather
4. **Analysis Steps**: How to analyze the data (step-by-step)
5. **Likely Root Causes**: Ranked by probability
6. **Resolution Steps**: For each likely cause
7. **Verification**: How to confirm fix works
8. **Prevention**: How to avoid recurrence
9. **Documentation**: What to document for RCA

Format as troubleshooting guide with commands.
```

## Common ME Lab Scenarios

### Connectivity Issues
- Device unreachable
- SSH timeout
- Management interface down

### Configuration Problems
- Config commit failures
- Feature not working as expected
- Performance degradation

### Scale Test Failures
- Session limits
- Memory issues
- CPU spikes

## Usage Tips

1. Gather all relevant information first
2. Include complete error messages
3. Provide recent change history
4. Attach logs if available
5. Mention any workarounds tried
