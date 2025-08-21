# ZebraPose Server Deployment Guide

## Quick Start

The project has been prepared for deployment to your server. Follow these steps:

### Server Details
- **Host**: vknaptl1pcj6mw76.ssh.x-gpu.com
- **Port**: 54965
- **User**: root
- **Password**: gGvjofCXOgwrl5fty6ttYI9opaHlwjdB

### Files Created
1. `zebrapose_project.tar.gz` - Compressed project archive (77MB)
2. `server_setup.sh` - Automated server setup script
3. `transfer_to_server.sh` - File transfer helper script

## Deployment Options

### Option 1: Automated Transfer (if sshpass is available)
```bash
./transfer_to_server.sh
```

### Option 2: Manual Transfer
1. **Transfer project files:**
   ```bash
   scp -P 54965 zebrapose_project.tar.gz root@vknaptl1pcj6mw76.ssh.x-gpu.com:/root/
   scp -P 54965 server_setup.sh root@vknaptl1pcj6mw76.ssh.x-gpu.com:/root/
   ```

2. **Connect to server:**
   ```bash
   ssh -p 54965 root@vknaptl1pcj6mw76.ssh.x-gpu.com
   ```

3. **Run setup on server:**
   ```bash
   chmod +x /root/server_setup.sh
   ./server_setup.sh
   ```

## What the Setup Script Does

1. **System Updates**: Updates all system packages
2. **Dependencies**: Installs Python 3.6, CUDA toolkit, OpenCV, and build tools
3. **Project Setup**: Extracts project files to `/root/zebrapose`
4. **Python Environment**: Creates virtual environment with PyTorch 1.10 and CUDA 11.1 support
5. **Git Submodules**: Initializes bop_toolkit submodule
6. **Directory Structure**: Creates data, models, and results directories

## After Deployment

1. **Activate environment:**
   ```bash
   cd /root/zebrapose
   source zebrapose_env/bin/activate
   ```

2. **Download required data:**
   - BOP datasets from [BOP benchmark](https://bop.felk.cvut.cz/datasets/)
   - Ground truth folders from [owncloud](https://cloud.dfki.de/owncloud/index.php/s/zT7z7c3e666mJTW)
   - Pretrained models from the links in README.md

3. **Configure paths:**
   - Edit config files in `config/config_BOP/` directory
   - Update dataset paths to match your server setup

4. **Test installation:**
   ```bash
   python -c "import torch; print('CUDA available:', torch.cuda.is_available())"
   ```

## Training Example
```bash
python train.py --cfg config/config_BOP/lmo/exp_lmo_BOP.txt --obj_name ape
```

## Testing Example
```bash
python test.py --cfg config/config_BOP/lmo/exp_lmo_BOP.txt --obj_name ape --ckpt_file path/to/checkpoint --eval_output_path results/
```

## Troubleshooting

- **CUDA Issues**: Make sure NVIDIA drivers are installed and CUDA 11.1 is available
- **Permission Issues**: Ensure you're running as root or use sudo
- **Memory Issues**: The server should have sufficient GPU memory for training
- **Path Issues**: Update all paths in config files to match server directory structure

## Directory Structure After Setup
```
/root/zebrapose/
├── zebrapose/              # Main code directory
├── bop_toolkit/           # BOP evaluation toolkit
├── Binary_Code_GT_Generator/
├── data/                  # Place BOP datasets here
├── models/               # Place pretrained models here
├── results/              # Training/testing outputs
└── zebrapose_env/        # Python virtual environment
```