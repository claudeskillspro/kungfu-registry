# Contributing to OpenSkills Registry

Thank you for contributing to the OpenSkills skill registry! This guide explains how to submit skills and become a trusted contributor.

## Submitting a Skill

### Requirements

Your skill must include:

1. **SKILL.md** - A Claude Skills compatible manifest with YAML frontmatter
2. **skill.wasm** (optional) - Compiled WebAssembly module for sandboxed execution
3. **scripts/** (optional) - Python/Bash scripts for native execution

### SKILL.md Format

```yaml
---
name: my-skill-name
description: A brief description of what this skill does. Use when you need to...

# Optional: OpenSkills runtime configuration
runtime:
  type: wasm           # or "script"
  module: skill.wasm   # WASM file name
  timeout_ms: 30000    # Execution timeout
  max_memory_mb: 128   # Memory limit

# Optional: Capability requirements
capabilities:
  network: none        # none, outbound, or full
  http: false          # HTTP host functions
  env_vars: []         # Allowed environment variables

# Optional: Input/output schema
input_schema:
  type: object
  properties:
    message:
      type: string
      description: The input message
  required:
    - message

output_schema:
  type: object
  properties:
    result:
      type: string
---

# My Skill Name

Detailed instructions and documentation for the skill...

## Usage Examples

Show how to use this skill effectively.

## API Reference

Document the input/output format.
```

### Naming Rules

- Use lowercase letters, numbers, and hyphens only
- Maximum 64 characters
- Must start with a letter
- Cannot use reserved prefixes: `anthropic-`, `claude-`, `openai-`, `test-`, `_`

### Directory Structure

```
skills/my-skill-name/
├── SKILL.md          # Required: manifest and documentation
├── skill.wasm        # Optional: compiled WASM module
├── scripts/          # Optional: native scripts
│   └── main.py
└── resources/        # Optional: data files
    └── template.json
```

## Pull Request Process

1. **Fork and clone** this repository
2. **Create your skill** in `skills/{your-skill-name}/`
3. **Validate locally**:
   ```bash
   openskills validate skills/your-skill-name/
   ```
4. **Submit a pull request** with:
   - Clear title: `Add skill: your-skill-name`
   - Description of what the skill does
   - Example usage

### Automated Checks

Pull requests automatically run:
- SKILL.md format validation
- Name conflict detection
- WASM module validation (if present)
- Security scanning

### Review Process

1. Automated checks must pass
2. A maintainer reviews for:
   - Code quality and safety
   - Documentation completeness
   - Proper capability declarations
3. Once approved, your skill is merged as **unverified**
4. After community testing, maintainers may mark it **verified**

## Becoming a Trusted Contributor

Trusted contributors can have their repositories whitelisted for automatic syncing.

### Requirements

- Multiple verified skills in the registry
- Active maintenance of submitted skills
- Responsive to issues and security reports

### Request Process

1. Open an issue titled "Whitelist Request: {org/repo}"
2. Provide:
   - Repository URL
   - List of skills to sync
   - Maintenance commitment

## Verification Criteria

Skills are verified when they meet:

- [ ] Valid SKILL.md with complete documentation
- [ ] Proper capability declarations (no over-requesting)
- [ ] No security vulnerabilities
- [ ] Tested functionality
- [ ] Clear usage examples
- [ ] Responsive maintainer

## Code of Conduct

- Submit only your own work or properly licensed code
- Declare all capabilities honestly
- Respond to security issues promptly
- Be respectful in discussions

## Questions?

- Open an issue for questions about contributing
- Check existing skills for examples
- Read the [OpenSkills documentation](https://github.com/openskills/openskills)
