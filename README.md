# Linux Bulk User Creation Script

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A simple,  Bash script to automate bulk user creation on Linux systems. It reads a CSV-like input file, creates users and groups as needed, sets initial passwords, and assigns group memberships.

## ⚠️ Security Note: Plaintext Passwords in `create-users.input`

**Important**: The passwords listed in the `create-users.input` file are **stored and processed in plaintext** (not hashed).

### Why this is done
- This script is designed for **initial user provisioning** in controlled, trusted environments (e.g., new server builds, lab setups, air-gapped systems, or automated deployment in secure CI/CD pipelines).
- The passwords in the input file are **temporary bootstrap credentials** intended to be used **only once**.
- Immediately after account creation, the script forces a password change on first login:
  ```bash
  sudo passwd -e "$username"  # Expires password → user must change it
  ```
## Features

- Create multiple users from a single file
- Automatically create groups if they don't exist
- Set initial passwords (hashed with `chpasswd`)
- Add users to one or more supplementary groups
- Update group membership even if user already exists
- No external dependencies
- Prompts user to change password after logging in with temporary password.

## Important Notes

- **Passwords are only set during user creation.**  
  If a user already exists, the script will **not** overwrite their password (prevents accidental lockouts).
- Existing users will still be added to any new groups listed.
- Run with `sudo` — requires root privileges.

## Usage
```bash
git clone https://github.com/BrandynLo/Linux-User-Group-Creation
```

```bash
chmod +x create_groups_for_users.sh
sudo ./create_groups_for_users.sh 
```
<img width="746" height="420" alt="image" src="https://github.com/user-attachments/assets/84bc1ccc-a626-4c53-b9ea-1fc66b36b6e4" />

# Check users
```bash
cat /etc/passwd
```
<img width="507" height="118" alt="image" src="https://github.com/user-attachments/assets/eb50a5cc-2b1f-4031-b26a-8a3e5569ed13" />


# Check password hashes (root only)
```bash
sudo cat /etc/shadow
```
<img width="868" height="116" alt="image" src="https://github.com/user-attachments/assets/faf117b9-2e1d-4441-8ad0-12922b178af3" />

# Test login
```bash
ssh user04@your-server-ip
```
<img width="707" height="956" alt="Screenshot 2025-11-10 134436" src="https://github.com/user-attachments/assets/f84a36ba-5511-4b03-a911-7bad74f6d8e4" />

# Optional Delete Users File
```bash
sudo chmod +x delete-users.sh
sudo ./delete-users.sh
```
<img width="727" height="354" alt="image" src="https://github.com/user-attachments/assets/48613a19-6740-403d-a35c-e636a9e241dd" />


