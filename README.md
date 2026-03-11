\# Server 2025 RD Gateway Rescue Suite



A comprehensive PowerShell 5.1 toolkit designed to diagnose, debug, and repair Remote Desktop Gateway connectivity issues specific to \*\*Windows Server 2025\*\*.



\## 🛠 Features

\* \*\*KDC Proxy Fix\*\*: Automatically injects `kerberos.dll` to fix the 0x1B handshake error.

\* \*\*Handshake Watcher\*\*: Real-time monitoring of Gateway and Domain Controller events.

\* \*\*Safety First\*\*: Every remediation script automatically creates a timestamped `.reg` backup.

\* \*\*Debug Mode\*\*: One-click toggle for verbose Gateway and Kerberos logging.



\## 📂 Project Structure

\* `Start-RDGRescue.ps1`: The main menu wrapper.

\* `/Diagnostics`: Audit, Live Watcher, and Log Packager.

\* `/Remediation`: Atomic repair scripts for KDC, NPS, and Logging.

\* `/Backups`: Storage for automatic registry snapshots.







\## 🚀 Getting Started

1\. Download the repository to your RD Gateway server.

2\. Open PowerShell as \*\*Administrator\*\*.

3\. Unblock the scripts:

&nbsp;  ```powershell

&nbsp;  Get-ChildItem -Recurse | Unblock-File

4\. Run the suite:



PowerShell

.\\Start-RDGRescue.ps1

🛡 Safety \& Rollback

Before any registry changes are made, a backup is stored in the \\Backups folder. Use Option 8 in the main menu to restore your configuration to a previous state at any time.



📋 License

This project is licensed under the MIT License - see the LICENSE file for details.



---



\### 📦 Final Steps

1\.  \*\*Create the folders\*\* manually or let `Start-RDGRescue.ps1` create them for you.

2\.  \*\*Paste\*\* the remediation scripts into the `/Remediation` folder.

3\.  \*\*Ensure\*\* you have the MIT License file in the root.

