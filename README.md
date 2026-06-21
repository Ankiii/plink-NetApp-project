# NetApp Plink Orchestrator (`plink-NetApp-project`)

A lightweight, multithreaded, agentless batch automation framework for NetApp clusters. Built specifically for highly restricted, airgapped legacy Windows environments.

## 📖 The Origin Story

I built this project out of pure necessity. I joined an organization running legacy NetApp clusters, managed exclusively from older, heavily restricted Windows 8 PCs. The entire environment was strictly airgapped. 

While we had Active IQ Unified Manager (AIQUM) deployed, the airgapped nature of the environment meant our mailboxes were cut off from it—rendering automated alerting useless. I needed a reliable, fast way to pull comprehensive health reports across the entire fleet at once so I could compile my daily CSV reports. 

Modern tools like Python, Ansible, or even advanced PowerShell modules weren't an option due to execution policies, missing dependencies, and the legacy OS environment. I needed something that just *worked* natively. This project is the result: a multithreaded orchestrator using nothing but classic Windows Command Prompt (`cmd.exe`) and PuTTY's command-line interface (`plink.exe`).

## 🧠 Architecture & Logic

This tool is designed to bypass common automation bottlenecks in enterprise storage environments:

* **100% Native & Portable:** Relies strictly on `cmd.exe` and basic Batch scripting. No execution policy workarounds, no runtime installations required.
* **True Parallel Execution:** The orchestrator does not use a sequential `FOR` loop. Instead, it utilizes `start cmd /c` to spawn independent, simultaneous threads for every single cluster. 
    * *Why?* Because clusters have distinct personalities. Some are heavily utilized and take minutes to dump a `sysstat`; others finish in seconds. If a node is powered down or unreachable, a single-threaded script will hang. This multithreaded approach ensures a dead node never impacts the rest of the fleet.
* **Timestamp Alignment:** Because all jobs are fired in parallel from a master script, the generated log files share near-identical timestamps, ensuring your reporting data is tightly correlated.
* **Auto SSH-Key Acceptance:** Uses a piped echo (`echo y | plink.exe`) to gracefully handle first-time SSH connections and host key caching without stalling the script waiting for user input.

## 📂 Repository Structure

### 1. The Modern Orchestrator (Recommended)
The root directory contains the polished, consolidated version of the project.
* **`NetApp-Orchestrator.bat`**: The master interactive menu. Run this to define your log directory, enter your Read-Only (RO) credentials once, and dispatch jobs to all clusters simultaneously.
* **`commands/`**: Contains the pure text payloads (Data ONTAP commands) pushed to the clusters.
    * `commoncommands.txt` (Full Health Check)
    * `systemstatistics.txt` (Sysstat dumps)
    * `Asup_cmd.txt` (Trigger ASUPs)
* **`commands/servers/storageservers.txt`**: Your inventory. Add one cluster FQDN or IP per line. The orchestrator scales dynamically based on this file.

### 2. The Legacy Folder (The "Old Way")
I have included my original architecture in the `/legacy_individual_batches/` folder. For those who prefer granular, file-by-file control over their jobs rather than a single dynamic script.
* Contains individual `clus1.bat` through `clus25.bat` files for targeted execution.
* Contains the original `allservers.bat` wrapper used to fire them off.
* Contains the `ping_monitoring` sub-module for pre-flight network checks.

## 🚀 How to Use (Modern Orchestrator)

1. Clone or download this repository to your local Windows machine.
2. Ensure `plink.exe` is either in the same directory as the script or added to your Windows System `PATH`.
3. Edit `commands/servers/storageservers.txt` and add your NetApp cluster management IPs or FQDNs.
4. Double-click `NetApp-Orchestrator.bat`.
5. Follow the interactive prompts to provide your RO credentials and select your job type.
6. Watch as the script spawns background threads for each cluster, automatically closing them as the data is successfully written to your log directory.

## 🔒 Security Note
Ensure the user account you are utilizing for these batch jobs is configured with strict **Read-Only (RO)** privileges on the NetApp clusters, similar to an AIQUM service account.