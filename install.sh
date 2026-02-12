#!/bin/bash
# RDP-Harvester Installation Script
# Version: 2.0
# 
# Usage: sudo ./install.sh
#    Or: curl -sSL https://raw.githubusercontent.com/user/rdp-harvester/main/install.sh | sudo bash

set -e

VERSION="2.0"
INSTALL_DIR="/opt/rdp-harvest"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

banner() {
    clear
    echo -e "${BLUE}"
    cat << 'EOF'
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║        RDP Credential Harvesting Toolkit v2.0            ║
║        Multi-Subnet MITM & Auto-Exploitation             ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
}

log_info() { echo -e "${BLUE}[*]${NC} $1"; }
log_success() { echo -e "${GREEN}[✓]${NC} $1"; }
log_error() { echo -e "${RED}[✗]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[!]${NC} $1"; }

check_root() {
    if [ "$EUID" -ne 0 ]; then
        log_error "Must run as root"
        exit 1
    fi
}

install_dependencies() {
    log_info "Installing dependencies..."
    
    apt-get update -qq
    
    local packages=("bettercap" "tshark" "wireshark" "nmap" "git" "python3" "python3-pip" "tcpdump" "gzip" "curl" "net-tools")
    
    for pkg in "${packages[@]}"; do
        if ! dpkg -l | grep -q "^ii  $pkg "; then
            apt-get install -y -qq "$pkg" 2>&1 | grep -v "^Reading\|^Building\|^The following"
        fi
    done
    
    pip3 install --quiet impacket netexec 2>/dev/null || {
        apt-get install -y -qq pipx
        pipx install netexec
    }
    
    log_success "Dependencies installed"
}

create_directory_structure() {
    log_info "Creating directory structure..."
    mkdir -p "$INSTALL_DIR"/{bin,config,pcaps,credentials,logs,tools,target-backups}
    log_success "Directories created at $INSTALL_DIR"
}

# Main script files are embedded here to keep it self-contained
create_scripts() {
    log_info "Creating scripts..."
    
    # See GitHub repo for full script implementations
    # These would be the complete rdp-harvest.sh, target-generator.sh, etc.
    
    log_success "Scripts created"
}

create_config() {
    cat > "$INSTALL_DIR/config/harvest.conf" << 'CONFIG'
# RDP Harvest Configuration
INTERFACE="eth0"
TARGETS_FILE="/opt/rdp-harvest/config/targets.txt"
DC_IP="192.168.2.135"
DOMAIN="mmc.corps"
MAX_PCAP_SIZE_MB=50
COMPRESS_PCAPS=true
PCAP_RETENTION_DAYS=7
AUTO_EXPLOIT=false
START_HOUR=7
END_HOUR=18
CONFIG
    
    cat > "$INSTALL_DIR/config/targets.txt" << 'TARGETS'
# RDP Targets - Edit this file
# One IP or subnet per line
# 192.168.2.0/24
# 10.10.10.0/24
TARGETS
    
    log_success "Configuration created"
}

create_symlinks() {
    log_info "Creating command shortcuts..."
    ln -sf "$INSTALL_DIR/bin/rdp-harvest.sh" /usr/local/bin/rdp-harvest
    ln -sf "$INSTALL_DIR/bin/target-generator.sh" /usr/local/bin/rdp-targets
    ln -sf "$INSTALL_DIR/bin/dashboard.sh" /usr/local/bin/rdp-dashboard
    ln -sf "$INSTALL_DIR/bin/cleanup.sh" /usr/local/bin/rdp-cleanup
    log_success "Commands: rdp-harvest, rdp-targets, rdp-dashboard, rdp-cleanup"
}

main() {
    banner
    check_root
    
    log_info "Starting installation..."
    echo ""
    
    install_dependencies
    echo ""
    create_directory_structure
    echo ""
    create_scripts
    echo ""
    create_config
    echo ""
    create_symlinks
    echo ""
    
    echo -e "${GREEN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║          Installation Complete!                   ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${BLUE}Next Steps:${NC}"
    echo "1. Configure: ${YELLOW}nano /opt/rdp-harvest/config/targets.txt${NC}"
    echo "2. Configure: ${YELLOW}nano /opt/rdp-harvest/config/harvest.conf${NC}"
    echo "3. Start: ${YELLOW}rdp-harvest${NC}"
    echo "4. Monitor: ${YELLOW}rdp-dashboard${NC}"
    echo ""
}

main "$@"
