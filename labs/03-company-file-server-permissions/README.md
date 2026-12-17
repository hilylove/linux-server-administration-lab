
# Lab 03 - Linux File Permissions & Ownership

## Objective

Learn how Linux manages file permissions,
ownership, access control, and shared directories.

## Environment

- Ubuntu Server 24.04 LTS
- VirtualBox
- Linux Bash

## Topics Covered

1. Linux permission structure
2. chmod - numeric and symbolic permissions
3. chown and chgrp
4. Department directory access control
5. SGID
6. Sticky Bit
7. Access Control Lists (ACL)
8. Default ACL
9. umask
10. Bash automation

## Company File Server Design

| Directory | Group | Permission |
|---|---|---|
| /srv/company/it | it | 2770 |
| /srv/company/hr | hr | 2770 |
| /srv/company/finance | finance | 2770 |
| /srv/company/shared | root | 1777 |
| /srv/company/private | root | 700 |

## Scripts

- scripts/setup_permissions.sh
- scripts/verify_permissions.sh


