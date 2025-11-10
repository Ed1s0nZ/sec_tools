#!/bin/bash
# Ubuntu工具安装脚本
# 用于安装cyberstrike-ai项目所需的所有安全测试工具

# 不使用 set -e，允许某些错误继续执行
# set -e

echo "=========================================="
echo "开始安装安全测试工具"
echo "=========================================="

# 更新系统包（忽略某些仓库错误）
echo "更新系统包..."

# 尝试修复Docker GPG密钥（如果存在Docker仓库）
if grep -q "download.docker.com" /etc/apt/sources.list.d/*.list 2>/dev/null; then
    echo "检测到Docker仓库，尝试修复GPG密钥..."
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg 2>/dev/null || {
        echo "⚠️  无法修复Docker GPG密钥，将跳过Docker仓库更新"
    }
fi

# 更新包列表，即使有错误也继续
echo "执行 apt update..."
sudo apt update 2>&1 | tee /tmp/apt_update.log || {
    echo "⚠️  警告: apt update 遇到一些错误，但继续执行..."
    echo "   如果Docker仓库有问题，可以忽略或稍后修复"
    # 检查是否是Docker仓库的问题
    if grep -q "NO_PUBKEY.*7EA0A9C3F273FCD8" /tmp/apt_update.log 2>/dev/null; then
        echo "   检测到Docker仓库GPG密钥问题，尝试修复..."
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg 2>/dev/null || true
    fi
}

# 安装基础依赖
echo "安装基础依赖..."
sudo apt install -y \
    build-essential \
    git \
    curl \
    wget \
    python3 \
    python3-pip \
    python3-dev \
    ruby \
    ruby-dev \
    golang-go \
    rustc \
    cargo \
    nodejs \
    npm \
    jq \
    unzip \
    zip \
    p7zip-full \
    libssl-dev \
    libffi-dev \
    libxml2-dev \
    libxslt1-dev \
    zlib1g-dev \
    libjpeg-dev \
    libpng-dev \
    libmagic1 \
    libpcap-dev \
    libnet1-dev \
    libnids-dev \
    libglib2.0-dev \
    libpcre3-dev \
    liblzma-dev \
    libbz2-dev \
    libsqlite3-dev \
    libreadline-dev \
    libncurses5-dev \
    libncursesw5-dev \
    xz-utils \
    tk-dev \
    libffi-dev \
    liblzma-dev \
    libgdbm-dev \
    libnss3-dev \
    libatk-bridge2.0-dev \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libasound2 \
    default-jdk \
    default-jre

# ==========================================
# 1. 通过apt安装的工具
# ==========================================
echo "通过apt安装工具..."

# 网络扫描工具
sudo apt install -y \
    nmap \
    masscan \
    arp-scan \
    nbtscan \
    tcpdump \
    wireshark-common

# Web扫描工具
sudo apt install -y \
    nikto \
    dirb \
    wpscan

# 密码破解工具
sudo apt install -y \
    john \
    hashcat \
    fcrackzip \
    pdfcrack

# 取证工具
sudo apt install -y \
    binwalk \
    foremost \
    steghide \
    exiftool \
    volatility \
    volatility3

# 系统工具
sudo apt install -y \
    gdb \
    objdump \
    xxd \
    strings \
    checksec

# 其他工具
sudo apt install -y \
    rpcclient \
    smbclient \
    enum4linux \
    responder \
    impacket-tools \
    hash-identifier

# ==========================================
# 2. 通过pip安装的Python工具
# ==========================================
echo "通过pip安装Python工具..."

# 升级pip
pip3 install --upgrade pip

# 安装Python工具
pip3 install \
    sqlmap \
    wfuzz \
    dirsearch \
    dnsenum \
    fierce \
    wafw00f \
    paramspider \
    waybackurls \
    gau \
    uro \
    qsreplace \
    arjun \
    dalfox \
    jwt-tool \
    hashpump \
    pwntools \
    angr \
    ropper \
    ROPgadget \
    one_gadget \
    libc-database \
    bloodhound-python \
    impacket \
    smbmap \
    netexec \
    nuclei \
    httpx \
    subfinder \
    katana \
    naabu \
    amass \
    jaeles \
    hakrawler \
    xsser \
    dotdotpwn \
    enum4linux-ng \
    autorecon \
    linpeas \
    winpeas \
    checkov \
    terrascan \
    trivy \
    scout-suite \
    cloudmapper \
    prowler \
    kube-hunter \
    kube-bench \
    docker-bench-security \
    pacu \
    falco \
    clair \
    spectral

# ==========================================
# 3. 通过go install安装的Go工具
# ==========================================
echo "通过go install安装Go工具..."

# 设置Go环境变量（如果需要）
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# 安装Go工具
go install -v github.com/ffuf/ffuf/v2@latest
go install -v github.com/OJ/gobuster/v3@latest
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install -v github.com/projectdiscovery/katana/cmd/katana@latest
go install -v github.com/projectdiscovery/naabu/v2/cmd/naabu@latest
go install -v github.com/OWASP/Amass/v4/...@latest
go install -v github.com/projectdiscovery/chaos-client/cmd/chaos@latest
go install -v github.com/projectdiscovery/notify/cmd/notify@latest
go install -v github.com/projectdiscovery/uncover/cmd/uncover@latest
go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest
go install -v github.com/projectdiscovery/tlsx/cmd/tlsx@latest
go install -v github.com/projectdiscovery/notify/cmd/notify@latest
go install -v github.com/projectdiscovery/chaos-client/cmd/chaos@latest
go install -v github.com/projectdiscovery/notify/cmd/notify@latest
go install -v github.com/projectdiscovery/uncover/cmd/uncover@latest
go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest
go install -v github.com/projectdiscovery/tlsx/cmd/tlsx@latest
go install -v github.com/projectdiscovery/notify/cmd/notify@latest
go install -v github.com/projectdiscovery/chaos-client/cmd/chaos@latest
go install -v github.com/projectdiscovery/notify/cmd/notify@latest
go install -v github.com/projectdiscovery/uncover/cmd/uncover@latest
go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest
go install -v github.com/projectdiscovery/tlsx/cmd/tlsx@latest

# ==========================================
# 4. 通过cargo安装的Rust工具
# ==========================================
echo "通过cargo安装Rust工具..."

cargo install rustscan
cargo install feroxbuster
cargo install anew

# ==========================================
# 5. 从GitHub安装的工具
# ==========================================
echo "从GitHub安装工具..."

# 创建工具目录
TOOLS_DIR="$HOME/tools"
mkdir -p "$TOOLS_DIR"
cd "$TOOLS_DIR"

# radare2
if [ ! -d "radare2" ]; then
    git clone https://github.com/radareorg/radare2.git
    cd radare2
    sys/install.sh
    cd ..
fi

# ghidra
if [ ! -d "ghidra" ]; then
    echo "Ghidra需要手动下载，请访问: https://ghidra-sre.org/"
fi

# pwninit
if [ ! -f "$HOME/.cargo/bin/pwninit" ]; then
    cargo install pwninit
fi

# stegsolve
if [ ! -f "$TOOLS_DIR/stegsolve.jar" ]; then
    wget -O "$TOOLS_DIR/stegsolve.jar" "https://github.com/Giotino/stegsolve/releases/download/v1.3/stegsolve.jar"
fi

# linpeas
if [ ! -f "$TOOLS_DIR/linpeas.sh" ]; then
    wget -O "$TOOLS_DIR/linpeas.sh" "https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh"
    chmod +x "$TOOLS_DIR/linpeas.sh"
fi

# winpeas
if [ ! -f "$TOOLS_DIR/winPEAS.exe" ]; then
    wget -O "$TOOLS_DIR/winPEAS.exe" "https://github.com/carlospolop/PEASS-ng/releases/latest/download/winPEAS.exe"
fi

# x8
if [ ! -d "x8" ]; then
    git clone https://github.com/Sh1Yo/x8.git
    cd x8
    cargo build --release
    sudo cp target/release/x8 /usr/local/bin/
    cd ..
fi

# graphqlmap
if [ ! -d "graphqlmap" ]; then
    git clone https://github.com/swisskyrepo/GraphQLmap.git graphqlmap
    cd graphqlmap
    pip3 install -r requirements.txt
    sudo ln -s "$(pwd)/graphqlmap.py" /usr/local/bin/graphqlmap
    cd ..
fi

# zap-cli
pip3 install zapcli

# ==========================================
# 6. 特殊工具安装
# ==========================================

# Metasploit Framework
if ! command -v msfconsole &> /dev/null; then
    echo "安装Metasploit Framework..."
    curl https://raw.githubusercontent.com/rapid7/metasploit-omnibus/master/config/templates/metasploit-framework-wrappers/msfupdate.erb | sudo bash
fi

# Burp Suite Community Edition
if [ ! -f "$TOOLS_DIR/burpsuite_community.jar" ]; then
    echo "Burp Suite需要手动下载，请访问: https://portswigger.net/burp/communitydownload"
fi

# CyberChef
if [ ! -d "CyberChef" ]; then
    git clone https://github.com/mattnotmax/CyberChef.git
    cd CyberChef
    npm install
    cd ..
fi

# ==========================================
# 7. 更新nuclei模板
# ==========================================
echo "更新nuclei模板..."
nuclei -update-templates

# ==========================================
# 8. 安装wordlists
# ==========================================
echo "安装wordlists..."
sudo apt install -y wordlists seclists

# 下载rockyou.txt（如果需要）
if [ ! -f "/usr/share/wordlists/rockyou.txt" ]; then
    sudo wget -O /usr/share/wordlists/rockyou.txt.gz "https://github.com/brannondorsey/naive-hashcat/releases/download/data/rockyou.txt"
    sudo gunzip /usr/share/wordlists/rockyou.txt.gz
fi

# ==========================================
# 9. 设置权限和链接
# ==========================================
echo "设置权限..."

# 确保工具在PATH中
if ! grep -q "$HOME/go/bin" ~/.bashrc; then
    echo 'export PATH=$PATH:$HOME/go/bin' >> ~/.bashrc
fi

if ! grep -q "$HOME/.cargo/bin" ~/.bashrc; then
    echo 'export PATH=$PATH:$HOME/.cargo/bin' >> ~/.bashrc
fi

if ! grep -q "$HOME/.local/bin" ~/.bashrc; then
    echo 'export PATH=$PATH:$HOME/.local/bin' >> ~/.bashrc
fi

# 重新加载bashrc
source ~/.bashrc

# ==========================================
# 10. 验证安装
# ==========================================
echo "验证安装..."

# 检查关键工具
tools=(
    "nmap"
    "sqlmap"
    "nikto"
    "dirb"
    "john"
    "hashcat"
    "gobuster"
    "ffuf"
    "nuclei"
    "httpx"
    "subfinder"
    "katana"
    "amass"
    "rustscan"
    "feroxbuster"
    "msfconsole"
    "gdb"
    "volatility"
)

echo "检查已安装的工具:"
for tool in "${tools[@]}"; do
    if command -v "$tool" &> /dev/null; then
        echo "  ✓ $tool"
    else
        echo "  ✗ $tool (未安装)"
    fi
done

echo ""
echo "=========================================="
echo "安装完成！"
echo "=========================================="
echo ""
echo "注意："
echo "1. 某些工具（如Ghidra、Burp Suite）需要手动下载"
echo "2. 某些工具可能需要root权限才能使用全部功能"
echo "3. 请确保已重新加载shell配置: source ~/.bashrc"
echo "4. 某些工具可能需要额外的配置或依赖"
echo ""

