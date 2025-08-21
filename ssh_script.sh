#!/bin/bash

# SSH connection script
HOST="vknaptl1pcj6mw76.ssh.x-gpu.com"
PORT="54965"
USER="root"
PASSWORD="gGvjofCXOgwrl5fty6ttYI9opaHlwjdB"

# Function to execute commands on remote server
execute_remote_command() {
    local command="$1"
    ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p $PORT $USER@$HOST "$command"
}

echo "Testing SSH connection..."
execute_remote_command "echo 'SSH connection successful' && hostname && pwd && ls -la"