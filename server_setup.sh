#!/bin/bash

# ZebraPose Server Setup Script
# Run this script on the remote server after transferring the project

set -e

echo "=== ZebraPose Server Setup ==="

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root or use sudo"
    exit 1
fi

# Update system packages
echo "Updating system packages..."
apt update && apt upgrade -y

# Install system dependencies
echo "Installing system dependencies..."
apt install -y \
    python3.6 \
    python3.6-dev \
    python3.6-venv \
    python3-pip \
    git \
    wget \
    curl \
    build-essential \
    cmake \
    libopencv-dev \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    nvidia-cuda-toolkit

# Create project directory
PROJECT_DIR="/root/zebrapose"
echo "Creating project directory: $PROJECT_DIR"
mkdir -p $PROJECT_DIR
cd $PROJECT_DIR

# Extract project files (assuming zebrapose_project.tar.gz is in /root)
if [ -f "/root/zebrapose_project.tar.gz" ]; then
    echo "Extracting project files..."
    tar -xzf /root/zebrapose_project.tar.gz -C $PROJECT_DIR
else
    echo "Project archive not found at /root/zebrapose_project.tar.gz"
    echo "Please transfer the zebrapose_project.tar.gz file to /root/ first"
    exit 1
fi

# Create Python virtual environment
echo "Creating Python virtual environment..."
python3.6 -m venv zebrapose_env
source zebrapose_env/bin/activate

# Upgrade pip
pip install --upgrade pip

# Install Python dependencies
echo "Installing Python dependencies..."
pip install torch==1.10.0 torchvision==0.11.0 torchaudio==0.10.0 -f https://download.pytorch.org/whl/cu111/torch_stable.html
pip install opencv-python
pip install numpy
pip install matplotlib
pip install scipy
pip install scikit-image
pip install pillow
pip install tqdm
pip install tensorboard
pip install pyyaml
pip install easydict

# Install additional dependencies that might be needed
pip install open3d
pip install trimesh

# Check CUDA availability
echo "Checking CUDA availability..."
python3.6 -c "import torch; print(f'CUDA available: {torch.cuda.is_available()}'); print(f'CUDA version: {torch.version.cuda}'); print(f'Number of GPUs: {torch.cuda.device_count()}')"

# Initialize git submodules (for bop_toolkit)
echo "Initializing git submodules..."
cd $PROJECT_DIR
git submodule update --init --recursive

# Create directories for data and models
mkdir -p data
mkdir -p models
mkdir -p results

# Set up environment variables
echo "Setting up environment variables..."
echo "export PYTHONPATH=\$PYTHONPATH:$PROJECT_DIR" >> ~/.bashrc
echo "export ZEBRAPOSE_ROOT=$PROJECT_DIR" >> ~/.bashrc

echo "=== Setup Complete ==="
echo "Project location: $PROJECT_DIR"
echo "To activate the environment: source $PROJECT_DIR/zebrapose_env/bin/activate"
echo "Don't forget to:"
echo "1. Download BOP datasets to $PROJECT_DIR/data/"
echo "2. Download pretrained models"
echo "3. Configure paths in config files"