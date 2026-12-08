# Lab 01 - System Information & Linux Basics

## 1. Objective

Perform a basic system inventory of an Ubuntu Linux Server.

## 2. Environment

- Host OS: macOS Intel
- Hypervisor: Oracle VirtualBox
- Guest OS: Ubuntu Server 24.04 LTS
- CPU: 2 vCPUs
- RAM: 4 GB
- Storage: 30 GB

## 3. Tasks Performed

- Inspected OS and Kernel information.
- Checked CPU architecture and resources.
- Analyzed memory usage.
- Inspected disk and filesystem usage.
- Reviewed network configuration.
- Checked running system services.
- Generated a system inventory report.

## 4. Commands Used

```bash
hostnamectl
uname -a
lscpu
free -h
df -h
df -i
lsblk
ip addr
ip route
systemctl list-units --type=service --state=running
```

## 5. Key Findings

### Operating System
- OS: Ubuntu Server 24.04 LTS
- Kernel version: 7.0.0-44-generic
- Hostname: linux-lab-server

### CPU
- CPU architecture: x86_64
- Number of CPUs: 2
- CPU model: 158

### Memory
- Total RAM: 1.6GB
- Available RAM: 1.2GB
- Swap: 2.0GB

### Disk
- Root filesystem size: 12GB
- Root filesystem usage: 47%
- Available disk space: 5.7GB

### Network
- Network interface: enp0s3
- IP address: 10.0.2.15/24
- Default gateway: 10.0.2.2
- DNS resolution: Working

### Services
- SSH service status: Active
- Number of running services: 1

### Overall Observations
- The Ubuntu Server VM was successfully installed.
- SSH remote access was successfully configured.
- System resources are sufficient for basic Linux administration labs.

## 6. What I Learned

- How to inspect Linux system information.
- How to analyze CPU and memory resources.
- How to inspect storage and filesystems.
- How to review network configuration.
- How to check running services.


## 7. Deliverables

- System inventory report.
- Command reference.
- Lab documentation.

