#!/bin/bash

# Path to the input file with user information
input_file="create-users.input"

# Read the input file line by line
while IFS=: read -r username password lastname firstname groups; do
  # Check if the user exists, if not, create them
  if ! id "$username" &>/dev/null; then
    echo "Creating user: $username"
    # Create the user and assign them to a group if necessary
    useradd -m -c "$firstname $lastname" "$username"

    # Set the user's password (ensure user exists before setting password)
    echo "$username:$password" | sudo chpasswd
    sudo passwd -e "$username"  # Force a password change on next login
  fi

  # Check if the groups field is "-", meaning no groups
  if [ "$groups" == "-" ]; then
    echo "User '$username' has no groups."
  else
    # Handle users with existing groups (create groups if they don't exist)
    IFS=',' read -ra group_array <<< "$groups"
    for group in "${group_array[@]}"; do
      # If the group doesn't exist, create it
      if ! getent group "$group" > /dev/null 2>&1; then
        echo "Creating group: $group"
        groupadd "$group"
      fi

      # Add the user to the group
      usermod -a -G "$group" "$username"
      echo "User '$username' added to group '$group'."
    done
  fi
done < "$input_file"

echo "Group creation and user assignment complete."
