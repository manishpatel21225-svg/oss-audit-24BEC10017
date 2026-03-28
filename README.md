# Open Source Audit: Linux Kernel

**Student Name:** Manish Patel  
**Roll Number:** 24BEC10017  
**Course:** Open Source Software (Linux Administration)  
**Chosen Software:** Linux Kernel  

---

## Project Overview

This project conducts a comprehensive philosophical and technical audit of the Linux Kernel. The Linux Kernel is the core of the Linux operating system, powering everything from smartphones to supercomputers.

### What This Project Includes

- **Philosophical Analysis:** Origin story of Linux, GPL v2 license analysis, ethical reflections on open source
- **Technical Exploration:** Hands-on installation and exploration of Linux on WSL2, kernel directory analysis, log analysis
- **Five Shell Scripts:** Practical Linux scripts demonstrating system analysis, package inspection, directory auditing, log analysis, and manifesto generation
- **Ecosystem Mapping:** Understanding Linux dependencies, community structure, and impact

---

## Kernel Information

| Item | Details |
|------|---------|
| **Kernel Version** | 6.6.87.2-microsotf-standard-WSL2 |
| **License** | GNU General Public License v2 (GPLv2) |
| **Platform** | Ubuntu on WSL2 |
| **Architecture** | x86_64 |

---

## Shell Scripts

| Script | Description | Key Concepts |
|--------|-------------|--------------|
| `system_report.sh` | Displays kernel version, system info, uptime, memory, and GPLv2 license | Variables, command substitution, echo |
| `kernel_inspector.sh` | Checks kernel headers, loaded modules, and provides philosophical notes | if-then-else, grep, lsmod |
| `kernel_audit.sh` | Audits kernel directories (/boot, /proc, /sys, /lib/modules) | For loop, arrays, du, ls -ld, awk |
| `kernel_log_analyzer.sh` | Analyzes kernel logs for errors/warnings | While read loop, command-line arguments, counters |
| `kernel_manifesto.sh` | Generates personalized open-source manifesto | Read input, string concatenation, file writing |

---

## How to Run

### Prerequisites
- Linux system (tested on Ubuntu 22.04 LTS via WSL2)
- Bash shell
- Sudo privileges for scripts 3 and 4

### Make Scripts Executable

```bash
chmod +x scripts/*.sh
