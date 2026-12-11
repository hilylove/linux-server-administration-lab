
#!/bin/bash

# Linux User Management
# Lab 02

set -e

# Must run as root
if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script with sudo."
    exit 1
fi

# Create groups if they do not exist
for group in it hr finance sysadmin; do
    if ! getent group "$group" > /dev/null; then
        groupadd "$group"
        echo "Created group: $group"
    else
        echo "Group already exists: $group"
    fi
done

# Create users and assign departments
create_user() {
    local username="$1"
    local department="$2"

    if id "$username" &>/dev/null; then
        echo "User already exists: $username"
    else
        useradd -m -s /bin/bash "$username"
        echo "Created user: $username"
    fi

    usermod -aG "$department" "$username"
    echo "Assigned $username to $department"
}

create_user alice it
create_user admin01 it
create_user bob hr
create_user charlie hr
create_user david finance
create_user emma finance

# Assign admin privileges
usermod -aG sysadmin alice
usermod -aG sysadmin admin01
usermod -aG sudo admin01

echo ""
echo "User management completed!"

