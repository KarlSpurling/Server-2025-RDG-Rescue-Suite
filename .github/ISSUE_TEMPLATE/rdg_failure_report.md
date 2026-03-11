---

name: RD Gateway Failure Report

about: Report a Server 2025 connection failure or script error.

title: "\[BUG] - Brief description of the issue"

labels: bug, server-2025

assignees: ''



---



\## 💻 Environment

\- \*\*OS Version:\*\* Windows Server 2025 (Build: \_\_\_\_\_\_)

\- \*\*Client OS:\*\* (e.g., Win 11 23H2)

\- \*\*AD Functional Level:\*\* (e.g., 2016 / 2025)



\## 🔍 Diagnostic Output

Please run `Invoke-RDG2025Audit.ps1` and paste the table output below:



| Component | Status |

| :--- | :--- |

| KDC Proxy | |

| SSL Binding | |

| RAS/IAS Group | |



\## 📝 Error Details

\*\*What is the specific error code shown on the RDP Client?\*\* (e.g., 0x1b, 0x7, "Internal Error")



\*\*Handshake Watcher Output:\*\*

(Paste relevant lines from `Watch-RDGHandshake.ps1` here)



\## 📦 Debug Package

\- \[ ] I have run `Export-RDGDebugPackage.ps1` and attached the resulting ZIP file to this issue. (Sensitive data like passwords is NOT collected).



\## 💡 Additional Context

Add any other context about the network environment (Firewalls, MFA/Azure NPS, etc.)

