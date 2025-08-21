#!/bin/bash

# Script to transfer ZebraPose project to server
# Run this script from your local machine

HOST="vknaptl1pcj6mw76.ssh.x-gpu.com"
PORT="54965"
USER="root"
PASSWORD="gGvjofCXOgwrl5fty6ttYI9opaHlwjdB"

echo "=== ZebraPose Project Transfer ==="

# Check if project archive exists
if [ ! -f "zebrapose_project.tar.gz" ]; then
    echo "Error: zebrapose_project.tar.gz not found"
    echo "Please make sure you're running this from the workspace directory"
    exit 1
fi

echo "Transferring project files to server..."

# Method 1: Using scp (if sshpass is available)
if command -v sshpass &> /dev/null; then
    echo "Using sshpass for authentication..."
    sshpass -p "$PASSWORD" scp -P $PORT zebrapose_project.tar.gz $USER@$HOST:/root/
    sshpass -p "$PASSWORD" scp -P $PORT server_setup.sh $USER@$HOST:/root/
    echo "Files transferred successfully!"
    
    echo "Running setup script on server..."
    sshpass -p "$PASSWORD" ssh -p $PORT $USER@$HOST "chmod +x /root/server_setup.sh && /root/server_setup.sh"
    
else
    echo "sshpass not available. Please transfer files manually:"
    echo ""
    echo "1. Transfer the project archive:"
    echo "   scp -P $PORT zebrapose_project.tar.gz $USER@$HOST:/root/"
    echo ""
    echo "2. Transfer the setup script:"
    echo "   scp -P $PORT server_setup.sh $USER@$HOST:/root/"
    echo ""
    echo "3. Connect to the server and run setup:"
    echo "   ssh -p $PORT $USER@$HOST"
    echo "   chmod +x /root/server_setup.sh"
    echo "   ./server_setup.sh"
fi

echo ""
echo "After setup is complete, you can:"
echo "1. SSH to the server: ssh -p $PORT $USER@$HOST"
echo "2. Navigate to project: cd /root/zebrapose"
echo "3. Activate environment: source zebrapose_env/bin/activate"
echo "4. Run training/testing as described in README.md"