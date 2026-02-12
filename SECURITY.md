# Security Policy

## Supported Versions

We release security updates for the following versions:

| Version | Supported          | End of Support |
| ------- | ------------------ | -------------- |
| 2.x     | :white_check_mark: | Active         |
| 1.x     | :x:                | 2025-03-01     |
| < 1.0   | :x:                | Unsupported    |

## Reporting a Vulnerability

**DO NOT** open a public GitHub issue for security vulnerabilities.

### How to Report

We use GitHub's private security advisory feature:

1. Go to the [Security Advisories page](https://github.com/javalogicuser/rdp-harvester/security/advisories)
2. Click "Report a vulnerability"
3. Fill out the form with:
   - **Description**: Clear description of the vulnerability
   - **Steps to Reproduce**: Detailed reproduction steps
   - **Impact**: What can an attacker do? What's at risk?
   - **Suggested Fix**: If you have ideas (optional)
   - **Proof of Concept**: Code or commands (if applicable)

### Alternative Contact

If you cannot use GitHub Security Advisories:
- **Email**: security@yourdomain.com
- **PGP Key**: [Link to PGP key]

### What to Include

```
Subject: [SECURITY] Brief description

Vulnerability Details:
- Type: (e.g., Command Injection, Path Traversal)
- Component: (e.g., rdp-harvest.sh, target-generator.sh)
- Version: (e.g., 2.0, commit hash)

Steps to Reproduce:
1. ...
2. ...
3. ...

Expected vs Actual Behavior:
- Expected: ...
- Actual: ...

Impact:
- Who is affected?
- What can an attacker do?
- What data is at risk?

Suggested Fix (optional):
- ...

Proof of Concept (optional):
```bash
# Example commands
```
```

## Response Timeline

| Stage | Timeline |
|-------|----------|
| **Initial Acknowledgment** | Within 48 hours |
| **Initial Assessment** | Within 7 days |
| **Status Update** | Weekly until resolved |
| **Fix Development** | Depends on severity |
| **Public Disclosure** | After patch release |

### Severity Levels

**Critical** (Fix within 7 days)
- Remote code execution
- Authentication bypass
- Privilege escalation to root/admin
- Data exfiltration of captured credentials

**High** (Fix within 30 days)
- Local privilege escalation
- Information disclosure (sensitive data)
- Denial of service (remote)

**Medium** (Fix within 60 days)
- Local denial of service
- Information disclosure (non-sensitive)
- Configuration issues

**Low** (Fix when possible)
- Minor information leaks
- Non-security bugs

## Coordinated Disclosure

We follow responsible disclosure practices:

### Our Commitment

- We'll acknowledge your report within 48 hours
- We'll keep you updated on progress
- We'll credit you in the security advisory (if desired)
- We'll coordinate disclosure timing with you
- We won't take legal action against good-faith researchers

### We Ask That You

- Give us reasonable time to fix the issue
- Don't publicly disclose before we've released a patch
- Don't exploit the vulnerability maliciously
- Don't access or modify user data
- Make a good faith effort to avoid privacy violations

### Disclosure Timeline

1. **Day 0**: Vulnerability reported
2. **Day 1-7**: We assess and develop fix
3. **Day 7-30**: We release patch (varies by severity)
4. **Day 30+**: Coordinated public disclosure
   - Security advisory published
   - CVE assigned (if applicable)
   - Credit given to researcher

## Security Best Practices

### For Users

**General:**
- ✅ Only use on authorized engagements
- ✅ Keep RDP-Harvester updated
- ✅ Use strong passwords for target systems
- ✅ Secure captured data appropriately
- ✅ Delete data when engagement complete

**Configuration:**
- ✅ Use `AUTO_EXPLOIT=false` for first run
- ✅ Set appropriate `PCAP_RETENTION_DAYS`
- ✅ Enable `COMPRESS_PCAPS=true`
- ✅ Restrict file permissions on /opt/rdp-harvest

**Data Protection:**
```bash
# Secure the installation directory
sudo chmod 700 /opt/rdp-harvest
sudo chown root:root /opt/rdp-harvest

# Encrypt sensitive data
sudo apt install encfs
encfs ~/.encrypted /opt/rdp-harvest/credentials

# Secure delete when done
sudo apt install secure-delete
srm -r /opt/rdp-harvest/credentials/*
```

### For Developers

**Code Security:**
- Validate all user input
- Use parameterized commands
- Avoid shell injection vulnerabilities
- Don't store credentials in code
- Use secure temp file creation

**Example - Secure vs Insecure:**

```bash
# ❌ INSECURE - Command injection risk
grep "$USER_INPUT" file.txt

# ✅ SECURE - Properly quoted
grep -- "$USER_INPUT" file.txt

# ❌ INSECURE - Path traversal risk
cat "/path/to/$USER_FILE"

# ✅ SECURE - Validated path
if [[ "$USER_FILE" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    cat "/path/to/$USER_FILE"
fi
```

## Known Security Considerations

### By Design

These are not vulnerabilities but expected behavior:

**MITM Attack (ARP Spoofing):**
- RDP-Harvester performs active MITM attacks
- This is the intended functionality
- May be detected by IDS/IPS systems
- Use only on authorized networks

**Credential Storage:**
- Credentials stored in plaintext files
- Located in `/opt/rdp-harvest/credentials/`
- Protected by file permissions
- User responsible for securing/deleting

**Network Traffic:**
- PCAPs contain sensitive data
- May include authentication details
- Stored temporarily on disk
- Auto-deleted based on retention policy

### Mitigation

**Protect Your System:**
```bash
# 1. Encrypt disk
sudo cryptsetup luksFormat /dev/sdX

# 2. Secure SSH
sudo nano /etc/ssh/sshd_config
# PermitRootLogin no
# PasswordAuthentication no

# 3. Firewall rules
sudo ufw allow from TRUSTED_IP to any port 22
sudo ufw enable

# 4. File integrity monitoring
sudo apt install aide
sudo aideinit
```

## Security Audit

Last security audit: 2025-02-12

### Tools Used
- ShellCheck (bash linting)
- Bandit (Python security)
- Manual code review

### Findings
- None critical
- See [AUDIT.md] for details

## Security Updates

Subscribe to security advisories:
- Watch this repository
- Enable "Security Alerts" in GitHub
- Join mailing list: security@yourdomain.com

## Hall of Fame

Security researchers who have helped improve RDP-Harvester:

<!-- Will be updated as researchers report issues -->

*Want to be listed? Report a valid security issue!*

## Contact

- **Security Team**: security@yourdomain.com
- **GitHub Security**: https://github.com/javalogicuser/rdp-harvester/security/advisories
- **PGP Key**: [Link to key]

---

Thank you for helping keep RDP-Harvester secure! 🔒
