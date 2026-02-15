#!/bin/bash

# Termux Setup and Installation Script
# This script helps install and configure common packages in Termux

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[*]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[+]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on Termux
check_termux() {
    if [ -z "$TERMUX_VERSION" ] && [ -z "$PREFIX" ]; then
        print_error "This script is designed to run on Termux only!"
        exit 1
    fi
    
    if [ ! -d "$HOME" ] || [ ! -w "$HOME" ]; then
        print_error "Home directory not accessible. Are you sure you're in Termux?"
        exit 1
    fi
}

# Update package list
update_packages() {
    print_status "Updating package list..."
    pkg update -y
    if [ $? -eq 0 ]; then
        print_success "Package list updated successfully"
    else
        print_error "Failed to update package list"
        exit 1
    fi
}

# Upgrade installed packages
upgrade_packages() {
    print_status "Upgrading installed packages..."
    pkg upgrade -y
    if [ $? -eq 0 ]; then
        print_success "Packages upgraded successfully"
    else
        print_error "Failed to upgrade packages"
        exit 1
    fi
}

# Install essential packages
install_essential_packages() {
    print_status "Installing essential packages..."
    
    local essential_pkgs=(
        "curl"
        "wget"
        "git"
        "vim"
        "nano"
        "python"
        "nodejs"
        "npm"
        "clang"
        "make"
        "cmake"
        "openssl"
        "libxml2"
        "libxslt"
        "libffi"
        "zlib"
        "ncurses"
        "readline"
        "sqlite"
        "autoconf"
        "automake"
        "gdbm"
        "pkg-config"
    )
    
    pkg install -y ${essential_pkgs[@]}
    
    if [ $? -eq 0 ]; then
        print_success "Essential packages installed successfully"
    else
        print_error "Failed to install essential packages"
        exit 1
    fi
}

# Install development tools
install_dev_tools() {
    print_status "Installing development tools..."
    
    local dev_pkgs=(
        "build-essential"
        "openssh"
        "rsync"
        "tmux"
        "fish"
        "zsh"
    )
    
    pkg install -y ${dev_pkgs[@]}
    
    if [ $? -eq 0 ]; then
        print_success "Development tools installed successfully"
    else
        print_warning "Some development tools failed to install, continuing..."
    fi
}

# Install Python packages
install_python_packages() {
    print_status "Installing useful Python packages..."
    
    pip install --upgrade pip
    pip install requests beautifulsoup4 numpy pandas matplotlib flask django pyyaml
    pip install jupyter notebook
    
    if [ $? -eq 0 ]; then
        print_success "Python packages installed successfully"
    else
        print_warning "Some Python packages failed to install"
    fi
}

# Install Node.js packages
install_node_packages() {
    print_status "Installing useful Node.js packages..."
    
    npm install -g npm
    npm install -g typescript ts-node nodemon pm2 serve
    npm install -g @angular/cli react-native-cli vue-cli
    npm install -g create-react-app
    
    if [ $? -eq 0 ]; then
        print_success "Node.js packages installed successfully"
    else
        print_warning "Some Node.js packages failed to install"
    fi
}

# Configure Termux
configure_termux() {
    print_status "Configuring Termux..."
    
    # Create necessary directories
    mkdir -p ~/bin
    mkdir -p ~/.termux
    
    # Set up termux keyboard
    cat > ~/.termux/termux.properties << EOF
### Additional keys
extra-keys = [ \
  ['ESC','/','-','HOME','UP','END'], \
  ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT'] \
]
EOF
    
    # Set up bashrc
    cat >> ~/.bashrc << 'EOF'

# Custom aliases
alias ll='ls -la'
alias la='ls -a'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Termux specific
alias tshare='termux-share'
alias tlocation='termux-location'
alias tbattery='termux-battery-status'
alias tcontact='termux-contact-list'
alias tcamera='termux-camera-photo'
alias tstorage='termux-storage-get'

# Python virtual environment helper
mkvenv() {
    python -m venv "$1"
    source "$1/bin/activate"
    pip install --upgrade pip
}
EOF
    
    print_success "Termux configured"
}

# Install additional useful packages based on user choice
install_additional_packages() {
    echo
    echo "Select additional packages to install:"
    echo "1) Media tools (ffmpeg, imagemagick)"
    echo "2) Network tools (nmap, netstat, htop)"
    echo "3) Security tools (nmap, hydra, sqlmap)"
    echo "4) All of the above"
    echo "5) Skip additional packages"
    read -p "Enter your choice (1-5): " choice
    
    case $choice in
        1)
            print_status "Installing media tools..."
            pkg install -y ffmpeg imagemagick
            ;;
        2)
            print_status "Installing network tools..."
            pkg install -y nmap net-tools htop
            ;;
        3)
            print_status "Installing security tools..."
            pkg install -y nmap hydra sqlmap metasploit
            ;;
        4)
            print_status "Installing all additional packages..."
            pkg install -y ffmpeg imagemagick nmap net-tools htop hydra sqlmap
            ;;
        5)
            print_status "Skipping additional packages..."
            ;;
        *)
            print_warning "Invalid choice, skipping additional packages..."
            ;;
    esac
}

# Main installation process
main() {
    echo -e "${GREEN}"
    echo "========================================="
    echo "     Termux Setup and Installation       "
    echo "                Script                   "
    echo "========================================="
    echo -e "${NC}"
    
    check_termux
    update_packages
    upgrade_packages
    install_essential_packages
    install_dev_tools
    install_python_packages
    install_node_packages
    configure_termux
    install_additional_packages
    
    echo
    print_success "Installation completed successfully!"
    echo
    print_status "To apply changes, restart Termux or run: source ~/.bashrc"
    echo
    print_status "Recommended next steps:"
    echo "  - Change your password: passwd"
    echo "  - Set up SSH key: ssh-keygen -t rsa -b 4096"
    echo "  - Start using your new environment!"
}

# Run main function
main "$@"