# Crystalys - Security & Development Orchestrator

<p align="center">
  <img src="https://img.shields.io/badge/Security-Pentesting-red?style=for-the-badge" />
  <img src="https://img.shields.io/badge/AI-Powered-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Tools-150+-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Agents-54+-purple?style=for-the-badge" />
</p>

> Inspired by the powerful Dota 2 artifact, Crystalys combines multiple specialized agents with 150+ security tools to deliver critical strikes in penetration testing and secure development.

---

## About

**Crystalys** is a unified orchestration platform that integrates:

- **[HexStrike AI](https://github.com/0x4m4/hexstrike-ai)** - 150+ penetration testing tools with AI-driven decision engine
- **[Claude Code Unified Agents](https://github.com/stretchcloud/claude-code-unified-agents)** - 54 specialized development agents
- **Custom Security Orchestrator** - Automated bug bounty, CTF, and red team workflows

### Architecture

```
┌─────────────────────────────────────────┐
│         AI Orchestrator Platform        │
└──────────────┬──────────────────────────┘
               │
    ┌──────────┴─────────────┐
    ▼                        ▼
┌─────────────────┐    ┌──────────────────┐
│  HexStrike AI   │    │  Unified Agents  │
│  (Security)     │    │  (Development)   │
│                 │    │                  │
│  • 150+ Tools   │    │  • 54 Agents     │
│  • Pentesting   │    │  • Backend       │
│  • Bug Bounty   │    │  • Frontend      │
│  • CTF          │    │  • DevOps        │
│  • Red Team     │    │  • Cloud         │
└─────────────────┘    └──────────────────┘
```

---

## Quick Start

### Prerequisites

- Linux (Parrot OS, Kali, Ubuntu, Debian)
- Python 3.8+
- Git
- Claude Desktop or VS Code with Claude Code extension

### Installation

```bash
# Clone the repository
git clone git@github.com:k1dory/crystalys.git
cd crystalys

# Install Unified Agents
./scripts/install-unified-agents.sh

# Install security agent
mkdir -p ~/.claude/agents/security
cp agents/pentest-orchestrator.md ~/.claude/agents/security/

# Install and start HexStrike AI (if not already installed)
cd ~
git clone https://github.com/0x4m4/hexstrike-ai.git
cd hexstrike-ai
python3 -m venv hexstrike-env
source hexstrike-env/bin/activate
pip3 install -r requirements.txt
python3 hexstrike_server.py &
```

### Configure MCP

Add to your Claude Code configuration (`~/.config/claude-desktop/config.json`):

```json
{
  "mcpServers": {
    "hexstrike-ai": {
      "command": "/home/user/hexstrike-ai/hexstrike-env/bin/python",
      "args": ["/home/user/hexstrike-ai/hexstrike_mcp.py"],
      "env": {}
    }
  }
}
```

---

## Usage

### Security Testing

```bash
# Bug Bounty reconnaissance
@pentest-orchestrator I have authorization to test example.com.
Perform comprehensive reconnaissance and vulnerability scanning.

# API security assessment
@pentest-orchestrator Authorized to test https://api.example.com
Focus on authentication and authorization vulnerabilities.

# CTF challenge
@pentest-orchestrator Help solve this CTF web challenge at http://ctf.example.com
```

### Secure Development

```bash
# Full-stack development with security
@orchestrator Build a secure e-commerce platform:
- @backend-architect: Create REST API with JWT auth
- @frontend-specialist: React UI with XSS protection
- @pentest-orchestrator: Security testing of all components
- @test-architect: Automated security regression tests
```

### Available Agents

#### Security (Crystalys Custom)
- `@pentest-orchestrator` - Expert penetration testing with HexStrike tools

#### Development (Unified Agents)
- `@backend-architect` - Backend systems & APIs
- `@frontend-specialist` - React, Vue, Angular
- `@devops-engineer` - CI/CD, containers, Kubernetes
- `@cloud-architect` - AWS, GCP, Azure
- `@python-pro` - Python development
- `@rust-pro` - Rust development
- And 48 more specialized agents

#### Meta
- `@orchestrator` - Multi-agent coordination for complex workflows

---

## Components

### 1. HexStrike AI Security Tools

**Network & Recon:**
- nmap, masscan, rustscan, autorecon
- amass, subfinder, theharvester
- dnsenum, fierce, dnsrecon

**Web Application:**
- gobuster, ffuf, feroxbuster, dirsearch
- nuclei, nikto, wpscan, sqlmap
- burpsuite, zaproxy, dalfox

**API Testing:**
- arjun, paramspider, x8
- jwt-analyzer, graphql-scanner

**Cloud Security:**
- prowler, scout-suite, trivy
- kube-hunter, kube-bench

**Binary Analysis:**
- ghidra, radare2, angr
- gdb, pwntools, ropgadget

And 130+ more tools

### 2. Unified Agents Categories

- **Development** (14 agents) - Languages, frameworks
- **Infrastructure** (7 agents) - DevOps, cloud
- **Quality** (6 agents) - Testing, security
- **Data & AI** (6 agents) - ML, ETL
- **Business** (8 agents) - Management, analytics
- **Creative** (3 agents) - Design, content
- **Meta** (5 agents) - Orchestration
- **Specialized** (10 agents) - Fintech, healthcare, gaming

---

## Use Cases

### Bug Bounty Automation
```
1. Automated reconnaissance with @pentest-orchestrator
2. Vulnerability scanning with nuclei, sqlmap
3. Custom exploit development with @python-pro
4. Report generation
```

### Secure SDLC
```
1. Development with domain experts (@backend-architect, @frontend-specialist)
2. Automated security testing with @pentest-orchestrator
3. CI/CD integration with @devops-engineer
4. Regression testing with @test-architect
```

### CTF Competitions
```
1. Web challenges - @pentest-orchestrator
2. Binary exploitation - @pentest-orchestrator + ghidra/angr
3. Crypto challenges - @python-pro
4. Forensics - HexStrike forensic tools
```

### Red Team Operations
```
1. Network discovery with rustscan, nmap
2. Active Directory enumeration with smbmap, bloodhound
3. Lateral movement strategies
4. Post-exploitation with meterpreter
```

---

## Security & Ethics

**CRITICAL**: This tool is for **authorized security testing only**

**Authorized Use:**
- Bug bounty programs (HackerOne, Bugcrowd, etc.)
- Penetration testing with signed contracts
- CTF competitions
- Personal lab environments
- Security research on owned infrastructure

**Prohibited:**
- Unauthorized access to systems
- Testing without explicit permission
- Denial of service attacks
- Data exfiltration without authorization

Always verify authorization before testing.

---

## Contributing

Contributions are welcome. Please:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

---

## Credits

This project integrates and builds upon:

- **[HexStrike AI](https://github.com/0x4m4/hexstrike-ai)** by [@0x4m4](https://github.com/0x4m4)
  - AI-powered penetration testing framework
  - 150+ integrated security tools
  - Intelligent decision engine

- **[Claude Code Unified Agents](https://github.com/stretchcloud/claude-code-unified-agents)** by [@stretchcloud](https://github.com/stretchcloud)
  - 54 production-ready specialized agents
  - Multi-domain expertise
  - Master orchestrator system

Special thanks to:
- Anthropic for Claude
- The security research community
- Open-source security tool developers

---

## License

MIT License - See individual component licenses:
- HexStrike AI: [MIT](https://github.com/0x4m4/hexstrike-ai/blob/master/LICENSE)
- Claude Code Unified Agents: [MIT](https://github.com/stretchcloud/claude-code-unified-agents/blob/main/LICENSE)

---

## Links

- **GitHub**: [github.com/k1dory/crystalys](https://github.com/k1dory/crystalys)
- **HexStrike AI**: [github.com/0x4m4/hexstrike-ai](https://github.com/0x4m4/hexstrike-ai)
- **Unified Agents**: [github.com/stretchcloud/claude-code-unified-agents](https://github.com/stretchcloud/claude-code-unified-agents)
- **Issues**: [Report bugs or request features](https://github.com/k1dory/crystalys/issues)

---

<p align="center">
  <sub>Built by <a href="https://github.com/k1dory">k1dory</a></sub>
</p>

<p align="center">
  <sub>Inspired by Dota 2's Crystalys - delivering critical strikes in security testing</sub>
</p>
