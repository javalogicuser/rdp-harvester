# Contributing to RDP-Harvester

Thank you for your interest in contributing to RDP-Harvester! This document provides guidelines and instructions for contributing.

## Code of Conduct

### Our Standards

- **Be respectful and professional** in all interactions
- **Focus on constructive feedback** rather than criticism
- **Remember this is a security tool** - responsible disclosure is critical
- **Help others learn** - share knowledge and experience
- **Stay ethical** - only discuss authorized testing scenarios

### Our Responsibilities

Project maintainers are responsible for clarifying standards of acceptable behavior and will take appropriate action in response to unacceptable behavior.

## How to Contribute

### Reporting Bugs

Before creating a bug report:
1. **Check existing issues** to avoid duplicates
2. **Test on latest version** to confirm bug still exists
3. **Gather information** about your environment

**Create a bug report with:**
- Clear, descriptive title
- Steps to reproduce the behavior
- Expected vs actual behavior
- Environment details (OS, version, dependencies)
- Relevant logs (sanitized of sensitive data)
- Screenshots if applicable

### Suggesting Features

We welcome feature suggestions! Before submitting:
1. **Check existing issues** to see if already suggested
2. **Consider if it aligns** with project goals
3. **Think about implementation** complexity

**Create a feature request with:**
- Clear description of the feature
- Use case(s) and benefits
- Potential implementation approach
- Any security considerations

### Pull Requests

#### Process

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/your-feature-name`
3. **Make your changes**
4. **Test thoroughly** (see Testing Guidelines below)
5. **Commit with clear messages**: `git commit -am 'Add feature: description'`
6. **Push to your fork**: `git push origin feature/your-feature-name`
7. **Create a Pull Request** with clear description

#### PR Guidelines

**Good PR:**
- Focused on single feature/fix
- Clear description of changes
- Includes tests (if applicable)
- Updates documentation
- Follows code style
- No merge conflicts

**PR Description Should Include:**
- What changed and why
- Testing performed
- Breaking changes (if any)
- Screenshots (if UI changes)

## Development Setup

### Prerequisites

- Linux system (Kali, Ubuntu, Debian)
- Root access for testing
- Basic understanding of bash scripting
- Familiarity with networking concepts

### Setup Steps

```bash
# 1. Fork and clone
git clone https://github.com/YOUR_USERNAME/rdp-harvester.git
cd rdp-harvester

# 2. Install (creates /opt/rdp-harvest)
sudo ./install.sh

# 3. Make changes
nano bin/rdp-harvest.sh  # or other files

# 4. Test changes
sudo /opt/rdp-harvest/bin/rdp-harvest.sh

# 5. Check logs
tail -f /opt/rdp-harvest/logs/harvest_*.log
```

## Code Style Guidelines

### Bash Scripts

```bash
# Use consistent formatting
# Add comments for complex logic
# Include error handling

# Example:
function process_credentials() {
    local cred_file="$1"
    
    # Check file exists
    if [ ! -f "$cred_file" ]; then
        log_error "Credential file not found: $cred_file"
        return 1
    fi
    
    # Process credentials
    while read line; do
        # Parse and validate
        process_line "$line"
    done < "$cred_file"
    
    return 0
}
```

### Best Practices

- **Use functions** for reusable code
- **Add logging** with log_info, log_success, log_error
- **Handle errors gracefully** - check return codes
- **Validate input** - don't trust user input
- **Use meaningful variable names**
- **Add comments** for complex logic
- **Quote variables** to prevent word splitting

### Security Considerations

- **Never hardcode credentials**
- **Sanitize file paths** to prevent injection
- **Validate network input**
- **Use secure temp file creation**
- **Clean up sensitive data**

## Testing Guidelines

### Before Submitting PR

**Must test:**
- ✅ Fresh installation on clean system
- ✅ Core functionality (MITM, extraction, testing)
- ✅ Error handling (invalid config, missing files)
- ✅ Cleanup and uninstall

**Test checklist:**

```bash
# 1. Clean install
sudo ./install.sh

# 2. Verify commands installed
command -v rdp-harvest
command -v rdp-targets
command -v rdp-dashboard
command -v rdp-cleanup

# 3. Test configuration
nano /opt/rdp-harvest/config/targets.txt  # Add test targets
nano /opt/rdp-harvest/config/harvest.conf # Configure

# 4. Test basic functionality
sudo rdp-harvest  # Should start without errors
# Ctrl+C to stop

# 5. Check logs
tail /opt/rdp-harvest/logs/harvest_*.log  # No errors

# 6. Test cleanup
rdp-cleanup  # Should run without errors
```

### Test Environments

If possible, test on:
- **Kali Linux** (latest)
- **Ubuntu 22.04 LTS**
- **Debian 12**

### What to Test

**For bug fixes:**
- Verify the bug is fixed
- Ensure no regressions
- Test edge cases

**For new features:**
- Feature works as described
- Doesn't break existing functionality
- Error handling works
- Documentation updated

## Documentation

### When to Update Docs

Update documentation when:
- Adding new features
- Changing configuration options
- Modifying command syntax
- Fixing bugs that affect usage
- Adding new examples

### Documentation Files

- `README.md` - Overview, quick start
- `docs/USAGE.md` - Detailed usage guide
- `docs/CONFIGURATION.md` - Config reference
- `docs/EXPLOITATION.md` - Exploitation workflows
- `docs/TROUBLESHOOTING.md` - Common issues

### Documentation Style

- Clear and concise
- Include examples
- Use code blocks for commands
- Add screenshots for visual elements

## Commit Message Guidelines

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting)
- **refactor**: Code refactoring
- **test**: Adding or updating tests
- **chore**: Maintenance tasks

### Examples

```
feat(targets): Add CSV import functionality

Adds ability to import targets from CSV file with format:
hostname,ip,description

Closes #42

---

fix(extraction): Handle empty RDP clientInfo fields

Previously crashed when username field was empty.
Now gracefully skips invalid entries.

Fixes #38

---

docs(readme): Update installation instructions

- Add troubleshooting section
- Update prerequisites
- Add examples for Ubuntu
```

## Review Process

### What Reviewers Look For

- **Functionality**: Does it work as intended?
- **Code quality**: Is it readable and maintainable?
- **Security**: Any security implications?
- **Testing**: Is it well-tested?
- **Documentation**: Is it documented?
- **Style**: Does it follow project conventions?

### Review Timeline

- **Initial response**: Within 48 hours
- **Full review**: Within 7 days
- **Merge decision**: Depends on complexity

### After Review

- Address reviewer comments
- Update PR with changes
- Re-request review
- Once approved, maintainer will merge

## Questions?

- **General questions**: [GitHub Discussions](https://github.com/javalogicuser/rdp-harvester/discussions)
- **Bug reports**: [GitHub Issues](https://github.com/javalogicuser/rdp-harvester/issues)
- **Security issues**: See [SECURITY.md](SECURITY.md)

## Recognition

Contributors will be:
- Listed in README.md
- Credited in release notes
- Given proper attribution

Thank you for contributing to RDP-Harvester! 🎉
