#!/bin/bash

# Path to the input file with user information
input_file="create-users.input"

# Read the input file line by line
while IFS=: read -r username password lastname firstname groups; do
  # Check if the user exists
  if id "$username" &>/dev/null; then
    echo "Deleting user: $username"
    # Remove the user and their home directory
    sudo userdel -r "$username"
  else
    echo "User $username does not exist, skipping."
  fi

  # Handle the groups
  IFS=',' read -ra group_array <<< "$groups"
  for group in "${group_array[@]}"; do
    if [ "$group" != "-" ]; then
      # Check if the group exists and if no other users are in the group
      if ! getent group "$group" > /dev/null 2>&1; then
        echo "Group $group does not exist, skipping."
      else
        # Check if there are any other users in the group
        if ! grep -q "$group" /etc/group | grep -qv "$username"; then
          echo "Deleting group: $group"
          sudo groupdel "$group"
        fi
      fi
    fi
  done
done < "$input_file"

echo "User and group deletion complete."
