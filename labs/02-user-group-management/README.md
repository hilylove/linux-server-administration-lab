# Lab 02 - User $ Group Management

## 1. Objective

The objective of this lab is to practice Linux user and group administration

Topics covered:
- User creation and deletion
- Group management
- User and group membership
- Sudo priviledges
- Password policies
- Account locking and expiration
- Employee lifecycle management
- Bash automation

## 2. Environment

- OS: Ubuntu Server 24.04 LTS
- Virtualization: VirtualBox
- CPU; 2 vCPU
- RAM: 4GB

## 3. User and Group Structure
| User | Department | Additional Group |
|------|------------|------------------|
| alice | Finance | sysadmin |
| admin01 | IT | sysadmin, sudo |
| bob | HR | None |
| charlie | HR | None |
| david | Finance | None |
| emma | Finance | None |
| frank | HR | Locked / nologin |

Note: alice was transferred from IT to Finance.

## 4. Tasks Completed

- Created Linux users
- Created department groups
- Assigned users to groups
- Configured sudo privileges
- Configured password expiration
- Locked and disabled accounts
- Simulated employee transfer
- Simulated employee termination

## 5. Automation

Scripts:
- scripts/create_users.sh
- scripts/verify_users.sh

## 6. Troubleshooting

Document any errors and their solutions here.

## 7. Lessons Learned

Document what you learned about:
- Linux UID and GID
- Primary and supplementary groups
- Sudo privileges
- Password management
- Account lifecycle management
- Bash automation


