#!/bin/bash
##
## License: GPL
## It can reinstall Debian, Ubuntu, Kali, AlpineLinux, CentOS, AlmaLinux, RockyLinux, Fedora and Windows OS via network automatically without any other external measures and manual operations.
## Linux root password is generated unless explicitly provided.
## Written By MoeClub.org
## Blog: https://moeclub.org
## Modified By 秋水逸冰
## Blog: https://teddysun.com/
## Modified By VPS收割者
## Blog: https://www.idcoffer.com/
## Modified By airium
## Blog: https://github.com/airium
## Modified By 王煎饼
## Github: https://github.com/bin456789/
## Modified By nat.ee
## Forum: https://hostloc.com/space-uid-49984.html
## Modified By Bohan Yang
## Twitter: https://twitter.com/brentybh
## Modified By Leitbogioro
## Blog: https://www.zhihu.com/column/originaltechnic

# color
underLine='\033[4m'
aoiBlue='\033[36m'
blue='\033[34m'
yellow='\033[33m'
green='\033[32m'
red='\033[31m'
plain='\033[0m'

export tmpVER=''
export tmpDIST=''
export tmpURL=''
export tmpWORD=''
export tmpMirror=''
export tmpDHCP=''
export targetRelese=''
export targetLang='en'
export TimeZone=''
export setIpStack=''
export ipAddr=''
export ipMask=''
export ipGate=''
export ipDNS='8.8.8.8 1.1.1.1'
export ip6Addr=''
export ip6Mask=''
export ip6Gate=''
export ip6DNS='2001:4860:4860::8888 2606:4700:4700::1111'
export IncDisk=''
export interface=''
export interfaceSelect=''
export setInterfaceName='0'
export autoPlugAdapter='1'
export IsCN=''
export Relese=''
export sshPORT=''
export ddMode='0'
export setNet='0'
export setNetbootXyz='0'
export setRDP='0'
export tmpSetIPv6=''
export setIPv6='1'
export setRaid=''
export setDisk=''
checkDisksOnly=0
export swapSpace='0'
export partitionTable='mbr'
export fileSystem=''
export setMemCheck='1'
export setCloudKernel=''
export enableBBR='0'
export isMirror='0'
export FindDists='0'
export setFileType=''
export loaderMode='0'
export setMotd=''
export setDns=''
export LANG="en_US.UTF-8"
export LANGUAGE="en_US:en"
export IncFirmware='0'
export SpikCheckDIST='0'
export UNKNOWHW='0'
export UNVER='6.4'
export GRUBDIR=''
export GRUBFILE=''
export GRUBVER=''
export VER=''
export setCMD=""
export setConsole=''
export setFail2ban=''
export setAutoConfig='1'
export FirmwareImage=''
export AddNum='1'
export DebianModifiedProcession=''

case "${1:-}" in
    --version) printf '%s\n' 'InstallNET compatibility preview 2026.12.12'; exit 0 ;;
    --help|-h)
        cat <<'INSTALLNET_HELP'
InstallNET compatibility preview 2026.12.12
Usage: bash InstallNET.sh -debian [13] [options]
Targets: -debian -ubuntu -kali -alpine -centos -rocky -alma -fedora -windows
Images: -dd/--image URL, -filetype gz|xz|raw
Storage: -setdisk DEVICE|all, -raid 0|1|5|6|10, -partition mbr|gpt
Read-only storage preview: --check-disks
Accounts: -pwd PASSWORD, -port PORT, -hostname HOSTNAME
Other: -mirror URL, --network MODE, --loader, --allbymyself, -netbootxyz
Native RAID replaces the contents of the selected member disks.
INSTALLNET_HELP
        exit 0
        ;;
esac

while [[ $# -ge 1 ]]; do
	case $1 in
	-architecture)
		shift
		tmpVER="$1"
		shift
		;;
	-debian | -Debian)
		shift
		Relese='Debian'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-ubuntu | -Ubuntu)
		shift
		ddMode='1'
		targetRelese='Ubuntu'
		finalDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			finalDIST="$1"
			shift
		fi
		;;
	-kali | -Kali)
		shift
		Relese='Kali'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-centos | -CentOS | -cent | -Cent)
		shift
		Relese='CentOS'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-rocky | -rockylinux | -RockyLinux)
		shift
		Relese='RockyLinux'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-alma | -almalinux | -AlmaLinux)
		shift
		Relese='AlmaLinux'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-fedora | -Fedora)
		shift
		Relese='Fedora'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-alpine | -alpinelinux | -AlpineLinux | -alpineLinux)
		shift
		Relese='AlpineLinux'
		tmpDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			tmpDIST="$1"
			shift
		fi
		;;
	-win | -windows)
		shift
		ddMode='1'
		targetRelese='Windows'
		finalDIST=''
		if [[ $# -gt 0 && "$1" != -* ]]; then
			finalDIST="$1"
			shift
		fi
		;;
	-lang | -language)
		shift
		targetLang="$1"
		shift
		;;
	-dd | --image)
		shift
		ddMode='1'
		tmpURL="$1"
		shift
		;;
	--networkstack)
		shift
		setIpStack="$1"
		shift
		;;
	--ip-addr)
		shift
		ipAddr="$1"
		shift
		;;
	--ip-mask)
		shift
		ipMask="$1"
		shift
		;;
	--ip-gate)
		shift
		ipGate="$1"
		shift
		;;
	--ip-dns)
		shift
		ipDNS="$1"
		ipDNSChanged='1'
		shift
		;;
	--ip6-addr)
		shift
		ip6Addr="$1"
		shift
		;;
	--ip6-mask)
		shift
		ip6Mask="$1"
		shift
		;;
	--ip6-gate)
		shift
		ip6Gate="$1"
		shift
		;;
	--ip6-dns)
		shift
		ip6DNS="$1"
		ip6DNSChanged='1'
		shift
		;;
	--network)
		shift
		case "${1,,}" in
		dhcp|auto|automatic|true|yes|1) tmpDHCP=dhcp ;;
		static|manual|none|false|no|0) tmpDHCP=static ;;
		*) printf '%s\n' '--network requires dhcp or static.' >&2; exit 1 ;;
		esac
		shift
		;;
	--adapter)
		shift
		interfaceSelect="$1"
		shift
		;;
	--netdevice-unite)
		shift
		setInterfaceName='1'
		;;
	--autoplugadapter)
		shift
		autoPlugAdapter="$1"
		shift
		;;
	--check-disks)
		checkDisksOnly=1
		shift
		;;
	--loader)
		shift
		loaderMode='1'
		;;
	--motd)
		shift
		setMotd='1'
		;;
	--fail2ban)
		shift
		setFail2ban="$1"
		shift
		;;
	--setdns)
		shift
		setDns='1'
		;;
	-mirror)
		shift
		isMirror='1'
		tmpMirror="$1"
		shift
		;;
	-rdp)
		shift
		setRDP='1'
		WinRemote="$1"
		shift
		;;
	-raid)
		if [[ -z "$2" || "$2" == -* ]]; then
			printf '%s\n' '-raid requires a RAID level.' >&2
			exit 1
		fi
		shift
		setRaid="$1"
		shift
		;;
	-setdisk)
		if [[ -z "$2" || "$2" == -* ]]; then
			printf '%s\n' '-setdisk requires a whole-disk name or all.' >&2
			exit 1
		fi
		shift
		setDisk="$1"
		shift
		;;
	-swap | -virtualmemory | -virtualram)
		shift
		setSwap="$1"
		shift
		;;
	-partition)
		shift
		partitionTable="$1"
		shift
		;;
	-filesystem)
		shift
		setFileSystem="$1"
		shift
		;;
	-timezone)
		shift
		TimeZone="$1"
		shift
		;;
	-cmd)
		shift
		setCMD="$1"
		shift
		;;
	-console)
		shift
		setConsole="$1"
		shift
		;;
	-firmware)
		shift
		IncFirmware="1"
		shift
		;;
	--cloudkernel)
		shift
		setCloudKernel="$1"
		shift
		;;
	--cloudimage)
		shift
		useCloudImage="1"
		;;
	-filetype)
		shift
		setFileType="$1"
		shift
		;;
	-port)
		shift
		sshPORT="$1"
		shift
		;;
	-pwd | -password)
		shift
		tmpWORD="$1"
		shift
		;;
	-hostname)
		shift
		tmpHostName="$1"
		shift
		;;
	--setipv6)
		shift
		tmpSetIPv6="$1"
		shift
		;;
	--bbr)
		shift
		enableBBR="1"
		;;
	--allbymyself)
		shift
		setAutoConfig='0'
		;;
	--nomemcheck)
		shift
		setMemCheck='0'
		;;
	-netbootxyz)
		shift
		setNetbootXyz='1'
		shift
		;;
	*)
		if [[ "$1" != 'error' ]]; then echo -ne "\nInvaild option: '$1'\n\n"; fi
		echo -ne " Usage:\n\tbash $(basename $0)\t-debian          [${underLine}${yellow}dists-name${plain}]\n\t\t\t\t-ubuntu          [${underLine}dists-name${plain}]\n\t\t\t\t-kali            [${underLine}dists-name${plain}]\n\t\t\t\t-alpine          [${underLine}dists-name${plain}]\n\t\t\t\t-centos          [${underLine}dists-name${plain}]\n\t\t\t\t-rockylinux      [${underLine}dists-name${plain}]\n\t\t\t\t-almalinux       [${underLine}dists-name${plain}]\n\t\t\t\t-fedora          [${underLine}dists-name${plain}]\n\t\t\t\t-windows         [${underLine}dists-name${plain}]\n\t\t\t\t-architecture    [32/i386|64/${underLine}${yellow}amd64${plain}|arm/${underLine}${yellow}arm64${plain}]\n\t\t\t\t--ip-addr/--ip-gate/--ip-mask\n\t\t\t\t-apt/-yum/-mirror\n\t\t\t\t-dd/--image      [image-url]\n\t\t\t\t-pwd             [linux-password]\n\t\t\t\t-port            [linux-ssh-port]\n"
		exit 1
		;;
	esac
done

# Check Root
[[ "$EUID" -ne '0' || $(id -u) != '0' ]] && echo -ne "\n[${red}Error${plain}] This script must be executed as root!\n\nTry to type:\n${yellow}sudo -s\n${plain}\nAfter entering the password, switch to root dir to execute this script:\n${yellow}cd ~${plain}\n\n" && exit 1

# Ping delay to YouTube($2), Instagram($3), Wikipedia($4) and BBC($5), support both IPv4 and IPv6 access, $1 is $IPStackType
function checkCN() {
	local tmpIsCN=""
	for TestUrl in "$2" "$3" "$4" "$5"; do
		# "rtt" result of ping command of Alpine Linux is "round-trip" and it can't handle "sed -n" well.
		IPv4PingDelay=$(ping -4 -c 2 -w 2 "$TestUrl" | grep "rtt\|round-trip" | cut -d'/' -f5 | awk -F'.' '{print $NF}' | sed -E '/^[0-9]\+\(\.[0-9]\+\)\?$/p')
		IPv6PingDelay=$(ping -6 -c 2 -w 2 "$TestUrl" | grep "rtt\|round-trip" | cut -d'/' -f5 | awk -F'.' '{print $NF}' | sed -E '/^[0-9]\+\(\.[0-9]\+\)\?$/p')
		if [[ "$1" == "BiStack" ]]; then
			[[ "$IPv4PingDelay" != "" || "$IPv6PingDelay" != "" ]] && tmpIsCN+="" || tmpIsCN+="cn"
		elif [[ "$1" == "IPv4Stack" ]]; then
			[[ "$IPv4PingDelay" != "" ]] && tmpIsCN+="" || tmpIsCN+="cn"
		elif [[ "$1" == "IPv6Stack" ]]; then
			[[ "$IPv6PingDelay" != "" ]] && tmpIsCN+="" || tmpIsCN+="cn"
		fi
	done
	# If testing servers are all unaccessible, the server may be in mainland of China.
	[[ $(echo $tmpIsCN | grep -o "cn" | wc -l) == "4" ]] && {
		IsCN="cn"
		[[ "$ipDNSChanged" != "1" ]] && ipDNS="119.29.29.29 223.6.6.6"
		[[ "$ip6DNSChanged" != "1" ]] && ip6DNS="2402:4e00:: 2400:3200::1"
	}
}

# "$1" is "$ipDNS" or "$ip6DNS"
# The delimiter of several dns settings in automatic response file of Debian is " "(space), for RedHat, it's ","(comma).
# Reference: https://lists.debian.org/debian-user/2009/10/msg00149.html
#            https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/installation_guide/sect-kickstart-syntax
function checkDNS() {
	if [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
		tmpDNS=$(echo $1 | sed 's/ /,/g')
		echo "$tmpDNS"
	else
		echo "$1"
	fi
}

function dependence() {
	Full='0'
	for BIN_DEP in $(echo "$1" | sed 's/,/\n/g'); do
		if [[ -n "$BIN_DEP" ]]; then
			Found='0'
			for BIN_PATH in $(echo "$PATH" | sed 's/:/\n/g'); do
				ls $BIN_PATH/$BIN_DEP >/dev/null 2>&1
				if [ $? == '0' ]; then
					Found='1'
					break
				fi
			done
			if [ "$Found" == '1' ]; then
				echo -en "[${green}ok${plain}]\t"
			else
				Full='1'
				echo -en "[${red}Not Install${plain}]"
			fi
			echo -en "\t$BIN_DEP\n"
		fi
	done
	if [ "$Full" == '1' ]; then
		echo -ne "\n[${red}Error${plain}] Please use '${yellow}apt-get${plain}' or '${yellow}yum / dnf${plain}' install it. \n\n"
		exit 1
	fi
}

function selectMirror() {
	[ $# -ge 3 ] || exit 1
	Relese="${1,,}"
	DIST="${2,,}"
	VER="${3,,}"
	New=$(echo "$4" | sed 's/\ //g')
	[ -n "$Relese" ] && [ -n "$DIST" ] && [ -n "$VER" ] || exit 1
	if [ "$Relese" == "debian" ] || [ "$Relese" == "ubuntu" ] || [ "$Relese" == "kali" ]; then
		[ "$DIST" == "focal" ] && legacy="legacy-" || legacy=""
		TEMP="SUB_MIRROR/dists/${DIST}/main/installer-${VER}/current/${legacy}images/netboot/${Relese}-installer/${VER}/initrd.gz"
		[[ "$Relese" == "kali" ]] && TEMP="SUB_MIRROR/dists/${DIST}/main/installer-${VER}/current/images/netboot/debian-installer/${VER}/initrd.gz"
	elif [ "$Relese" == "centos" ] || [ "$Relese" == "rockylinux" ] || [ "$Relese" == "almalinux" ]; then
		if [ "$Relese" == "centos" ] && [[ "$RedHatSeries" -le "7" ]]; then
			TEMP="SUB_MIRROR/${DIST}/os/${VER}/images/pxeboot/initrd.img"
		else
			TEMP="SUB_MIRROR/${DIST}/BaseOS/${VER}/os/images/pxeboot/initrd.img"
		fi
	elif [ "$Relese" == "fedora" ]; then
		TEMP="SUB_MIRROR/releases/${DIST}/Server/${VER}/os/images/pxeboot/initrd.img"
	elif [ "$Relese" == "alpinelinux" ]; then
		TEMP="SUB_MIRROR/${DIST}/releases/${VER}/netboot/${InitrdName}"
	fi
	[ -n "$TEMP" ] || exit 1
	mirrorStatus=0
	declare -A MirrorBackup
	if [[ "$IsCN" == "cn" ]]; then
		MirrorBackup=(["debian0"]="" ["debian1"]="https://mirror.sjtu.edu.cn/debian" ["debian2"]="http://mirror.nju.edu.cn/debian" ["debian3"]="https://mirrors.tuna.tsinghua.edu.cn/debian" ["debian4"]="https://mirrors.aliyun.com/debian-archive/debian" ["ubuntu0"]="" ["ubuntu1"]="https://mirrors.ustc.edu.cn/ubuntu" ["ubuntu2"]="http://mirrors.xjtu.edu.cn/ubuntu" ["kali0"]="" ["kali1"]="https://mirrors.tuna.tsinghua.edu.cn/kali" ["kali2"]="http://mirrors.zju.edu.cn/kali" ["alpinelinux0"]="" ["alpinelinux1"]="http://mirror.nju.edu.cn/alpine" ["alpinelinux2"]="http://mirrors.tuna.tsinghua.edu.cn/alpine" ["centos0"]="" ["centos1"]="https://mirrors.ustc.edu.cn/centos-stream" ["centos2"]="https://mirrors.bfsu.edu.cn/centos-stream" ["centos3"]="https://mirrors.tuna.tsinghua.edu.cn/centos" ["centos4"]="http://mirror.nju.edu.cn/centos-altarch" ["centos5"]="https://mirrors.tuna.tsinghua.edu.cn/centos-vault" ["fedora0"]="" ["fedora1"]="https://mirrors.tuna.tsinghua.edu.cn/fedora" ["fedora2"]="https://mirrors.bfsu.edu.cn/fedora" ["rockylinux0"]="" ["rockylinux1"]="http://mirror.nju.edu.cn/rocky" ["rockylinux2"]="http://mirrors.sdu.edu.cn/rocky" ["almalinux0"]="" ["almalinux1"]="https://mirror.sjtu.edu.cn/almalinux" ["almalinux2"]="http://mirrors.neusoft.edu.cn/almalinux")
	else
		MirrorBackup=(["debian0"]="" ["debian1"]="https://deb.debian.org/debian" ["debian2"]="http://mirrors.ocf.berkeley.edu/debian" ["debian3"]="http://ftp.yz.yamagata-u.ac.jp/pub/linux/debian" ["debian4"]="http://archive.debian.org/debian" ["ubuntu0"]="" ["ubuntu1"]="http://archive.ubuntu.com/ubuntu" ["ubuntu2"]="http://ports.ubuntu.com" ["kali0"]="" ["kali1"]="https://mirrors.ocf.berkeley.edu/kali" ["kali2"]="http://ftp.yz.yamagata-u.ac.jp/pub/linux/kali" ["alpinelinux0"]="" ["alpinelinux1"]="https://dl-cdn.alpinelinux.org/alpine" ["alpinelinux2"]="https://mirrors.edge.kernel.org/alpine" ["centos0"]="" ["centos1"]="https://mirror.stream.centos.org" ["centos2"]="http://mirrors.ocf.berkeley.edu/centos-stream" ["centos3"]="http://mirror.centos.org/centos" ["centos4"]="http://mirror.centos.org/altarch" ["centos5"]="http://vault.centos.org" ["fedora0"]="" ["fedora1"]="https://mirrors.rit.edu/fedora/fedora/linux" ["fedora2"]="http://ftp.iij.ad.jp/pub/linux/Fedora/fedora/linux" ["rockylinux0"]="" ["rockylinux1"]="https://download.rockylinux.org/pub/rocky" ["rockylinux2"]="http://mirrors.iu13.net/rocky" ["almalinux0"]="" ["almalinux1"]="https://repo.almalinux.org/almalinux" ["almalinux2"]="http://ftp.iij.ad.jp/pub/linux/almalinux")
	fi
	echo "$New" | grep -q '^http://\|^https://\|^ftp://' && MirrorBackup[${Relese}0]="${New%*/}"
	local mirrorIndex
	for mirrorIndex in {0..5}; do
		Current="${MirrorBackup[${Relese}${mirrorIndex}]:-}"
		[ -n "$Current" ] || continue
		MirrorURL=$(echo "$TEMP" | sed "s#SUB_MIRROR#${Current}#g")
		wget --spider --tries=1 --timeout=6 -o /dev/null "$MirrorURL" || continue
        case "$Relese" in
            debian|ubuntu|kali) KernelURL="${MirrorURL%/*}/linux" ;;
            alpinelinux) KernelURL="${MirrorURL%/*}/$VmLinuzName" ;;
            *) KernelURL="${MirrorURL%/*}/vmlinuz" ;;
        esac
        wget --spider --tries=1 --timeout=6 -o /dev/null "$KernelURL" || continue
        if [[ "$Relese" == 'alpinelinux' ]]; then
            wget --spider --tries=1 --timeout=6 -o /dev/null "${MirrorURL%/*}/$ModLoopName" || continue
        fi
        mirrorStatus=1
        break
	done
	[ $mirrorStatus -eq 1 ] && echo "$Current" || exit 1
}

function getIPv4Address() {
	# Differences from scope link, scope host and scope global of IPv4, reference: https://qiita.com/testnin2/items/7490ff01a4fe1c7ad61f
	allI4Addrs=$(ip -4 addr show | grep -wA 1024 "$interface4" | grep -w "$interface4" | grep -wv "lo\|host" | grep -w "inet" | grep -w "scope global*\|link*" | awk -F " " '{for (i=2;i<=NF;i++)printf("%s ", $i);print ""}' | awk '{print$1}')
	[[ -z "$allI4Addrs" ]] && allI4Addrs=$(ip -4 addr show | grep -wA 1024 "$interface4" | grep -wv "lo\|host" | grep -w "inet" | grep -w "scope global*\|link*" | awk -F " " '{for (i=2;i<=NF;i++)printf("%s ", $i);print ""}' | awk '{print$1}')
	iAddr=$(echo "$allI4Addrs" | head -n 1)
	iAddrNum=$(printf '%s\n' "$allI4Addrs" | awk 'NF {n++} END {print n+0}')
	if [[ "$Network4Config" == isDHCP && "$iAddrNum" -gt 1 ]]; then
		iAddrNum=1
	fi
	collectAllIpv4Addresses "$iAddrNum"
	ipAddr=$(echo ${iAddr} | cut -d'/' -f1)
	ipPrefix=$(echo ${iAddr} | cut -d'/' -f2)
	ipMask=$(netmask "$ipPrefix")
	# Get real IPv4 subnet of current System
	ip4RouteScopeLink=$(ip -4 route show scope link | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -w "$interface4" | grep -w "$ipAddr" | grep -m1 -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | head -n 1)
	actualIp4Prefix=$(ip -4 route show scope link | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -w "$interface4" | grep -w "$ip4RouteScopeLink" | head -n 1 | awk '{print $1}' | awk -F '/' '{print $2}')
	[[ -z "$actualIp4Prefix" ]] && actualIp4Prefix="$ipPrefix"
	actualIp4Subnet=$(netmask "$actualIp4Prefix")
	# In most situation, at least 99.9% probability, the first hop of the network should be the same as the available gateway.
	# But in 0.1%, they are actually different.
	# Because one of the first hop of a tested machine is 5.45.72.1, I told Debian installer this router as a gateway
	# But installer said the correct gateway should be 5.45.76.1, in a typical network, for example, your home,
	# the default gateway is the same as the first route hop of the machine, it may be 192.168.0.1.
	# If possible, we should configure out the real available gateway of the network.
	FirstRoute=$(ip -4 route show default | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -w "via" | grep -w "dev $interface4*" | head -n 1 | awk -F " " '{for (i=3;i<=NF;i++)printf("%s ", $i);print ""}' | awk '{print$1}')
	# We should find it in ARP, the first hop IP and gateway IP is managed by the same device, use device mac address to configure it out.
	RouterMac=$(arp -n | grep "$FirstRoute" | awk '{print$3}')
	FrFirst=$(echo "$FirstRoute" | cut -d'.' -f 1,2)
	FrThird=$(echo "$FirstRoute" | cut -d'.' -f 3)
	# Print all matched available gateway.
	ipGates=$(ip -4 route show | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -v "via" | grep -w "dev $interface4*" | grep -w "proto*" | grep -w "scope global\|link src $ipAddr*" | awk '{print$1}')
	# Figure out the line of this list.
	ipGateLine=$(echo "$ipGates" | wc -l)
	# The line determines the cycling times.
	for ((i = 1; i <= "$ipGateLine"; i++)); do
		# Current one gateway of the ip gateways. the formart is as of 10.0.0.0/22
		tmpIpGate=$(echo "$ipGates" | sed -n ''$i'p')
		# Intercept a standard IPv4 address.
		tmpIgAddr=$(echo $tmpIpGate | cut -d'/' -f1)
		# Intercept the prefix of the gateway.
		tmpIgPrefix=$(echo $tmpIpGate | cut -d'/' -f2)
		# Calculate the first ip in all network segment, it should be the the same range with gateway in this network.
		minIpGate=$(ipv4Calc "$tmpIgAddr" "$tmpIgPrefix" | grep "FirstIP:" | awk '{print$2}')
		# Intercept the A and B class of the current ip address of gateway.
		tmpIpGateFirst=$(echo "$minIpGate" | cut -d'.' -f 1,2)
		tmpIpGateThird=$(echo "$minIpGate" | cut -d'.' -f 3)
		# If the class A and B class of the current local ip address is as same as current gateway, this gateway may a valid one.
		[[ "$FrFirst" == "$tmpIpGateFirst" ]] && {
			if [[ "$FrThird" == "$tmpIpGateThird" ]]; then
				ipGate="$FirstRoute"
				break
			elif [[ "$FrThird" != "$tmpIpGateThird" ]]; then
				# The A, B and C class address of min ip gate.
				tmpMigFirst=$(echo $minIpGate | cut -d'.' -f 1,2,3)
				# Search it in ARP, it's belonged to the same network device which has been distinguished by mac address of first hop of the IP.
				ipGate=$(arp -n | grep "$tmpMigFirst" | grep "$RouterMac" | awk '{print$1}')
				break
			fi
		}
	done
	# If there is no one of other gateway in this current network, use if access the public internet, the first hop route of this machine as the gateway.
	[[ "$ipGates" == "" || "$ipGate" == "" ]] && ipGate="$FirstRoute"
	transferIPv4AddressFormat "$ipAddr" "$ipGate"
}

# $1 is "$ipAddr", $2 is "$ipGate".
function transferIPv4AddressFormat() {
	# Some cloud providers like Godaddy, Arkecx, Hetzner(include DHCP) etc, the subnet mask of IPv4 static network configuration of their original template OS is incorrect.
	# The following is the sample:
	#
	# auto eth0
	#   iface eth0 inet static
	#     address 190.168.23.175
	#     netmask 255.255.255.240
	#     dns-nameservers 8.8.8.8 8.8.4.4
	#     up ip -4 route add default via 169.254.0.1 dev eth0 onlink
	#
	# The netmask tells the total number of IP in the network is only 15(240 - 255),
	# but we obsessed that there are more than 15 IPv4 addresses between 169.254.0.1 and 190.168.23.175 clearly.
	# So if netmask is 255.255.255.240(prefix is 28), the computer only find IP between 190.168.23.160 and 190.168.23.175,
	# the gateway 169.254.0.1 is obviously not be included in this range.
	# So we need to expand the range of the netmask(reduce the value number of the prefix) to make sure the IPv4 gateway can be contained.
	# If this mistake has not be repaired, Debian installer will return error "untouchable gateway".
	# DHCP IPv4 network(even IPv4 netmask is "32") may not be effected by this situation.
	# The following consulted calculations are calculated by Vultr IPv4 subnet calculator, reference: https://www.vultr.com/resources/subnet-calculator/
	ipv4SubnetCertificate "$1" "$2"
	ipPrefix="$tmpIpMask"
	ipMask=$(netmask "$tmpIpMask")
	[[ "$tmpDHCP" == dhcp ]] && return 0
	# Some servers' provided by Hetzner are so confused because the IPv4 configurations of them are static but they are not fitted with standard, here is a sample:
	#
	# auto ens3
	# iface ens3 inet static
	#     address: 89.163.208.5
	#     netmask: 255.255.255.0
	#     broadcast +
	#     up ip -f inet route add 169.254.0.1 dev ens3
	#     up ip -f inet route add default via 169.254.0.1 dev ens3
	#
	# The A class of address and gateway are entirely different, although we should make sure the value of the suggested subnet mask is "128.0.0.1"(prefix "1")
	# to expand IPv4 range as large as possible, but in above situation, the largest IPv4 range is from 0.0.0.0 to 127.255.255.255, the IPv4 gate "169.254.0.1"
	# can't be included, so the reserve approach is to get the result of "ip -4 route show scope link"(89.163.208.0/24) to ensure the correct subnet and gateway,
	# then we can fix these weird settings from incorrect network router.
	# IPv4 network from Hetzner support dhcp even though it's configurated by static in "/etc/network/interfaces".
	# ip4RangeFirst=`ipv4Calc "$1" "$actualIp4Prefix" | grep "FirstIP:" | awk '{print$2}' | cut -d'.' -f1`
	# ip4RangeLast=`ipv4Calc "$1" "$actualIp4Prefix" | grep "LastIP:" | awk '{print$2}' | cut -d'.' -f1`
	ip4AddrFirst=$(echo $1 | cut -d'.' -f1)
	ip4AddrSecond=$(echo $1 | cut -d'.' -f2)
	ip4GateFirst=$(echo $2 | cut -d'.' -f1)
	ip4GateSecond=$(echo $2 | cut -d'.' -f2)
	# Common ranges of IPv4 intranet:
	# Reference: https://hczhang.cn/network/reserved-ip-addresses.html
	[[ "$ip4AddrFirst""$ip4AddrSecond" != "$ip4GateFirst""$ip4GateSecond" ]] && {
		checkIfIpv4AndIpv6IsLocalOrPublic "$2" ""
		[[ "$ipv4LocalOrPublicStatus" == '1' ]] || [[ "$ip4AddrFirst" != "$ip4GateFirst" ]] || [[ "$ip4AddrSecond" != "$ip4GateSecond" ]] && {
			# [[ -z "$ip4RouteScopeLink" ]] && ipGate=`ipv4Calc "$1" "$ipPrefix" | grep "FirstIP:" | awk '{print$2}'` || ipGate=`ipv4Calc "$ip4RouteScopeLink" "$ipPrefix" | grep "FirstIP:" | awk '{print$2}'`
			if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]] || [[ "$linux_relese" == 'alpinelinux' ]]; then
				ipPrefix="$actualIp4Prefix"
				ipMask="$actualIp4Subnet"
				Network4Config="isStatic"
				# Redirecting all actual names of network adapters to "eth0", "eth1"... by force aims to make a convenience to adding gateway(route) in soft hacking process.
				setInterfaceName='1'
			fi
			# Temporary installation of Debian 12 and Kali can't handle IPv4 public address and IPv4 private gateway well, so we prefer to invoke irregular IPv6 parameters to configure network in "busybox" and write static configs for IPv4 in later stage of the installation.
			[[ "$IPStackType" == "BiStack" ]] && {
				[[ "$linux_relese" == 'debian' || "$linux_relese" == 'kali' ]] && {
					BiStackPreferIpv6Status='1'
				}
			}
			# Installation environment of Debian 11 and former releases can't handle either irregular(gateway is not within the range of which is calculated by IP/mask) IPv4 or IPv6 parameters, so we need to execute a "ip route add" trick to make sure the networking of pure IPv4 stack servers works normally in "busybox".
			[[ "$IPStackType" == "IPv4Stack" || "$linux_relese" == 'alpinelinux' ]] && BurnIrregularIpv4Status='1'
		}
	}
	[[ "$interfacesNum" -ge "2" ]] && {
		# If there are two and more network adapters on the system like "eth0" and "eth1" and the first adapter "eth0" plays a role of connecting to the public network by dhcp method,
		# AlpineLinux will prefer to use the last order of the adapter like "eth1" to configure the network instead of "eth0" if assign "ip=dhcp" parameter to the netboot kernel,
		# so we need to switch the network configuration method to static to make sure the expect valid network adapter "eth0" can be activated.
		[[ "$linux_relese" == 'alpinelinux' ]] && Network4Config="isStatic"
	}
}

function netmask() {
	n="${1:-32}"
	b=""
	m=""
	for ((i = 0; i < 32; i++)); do
		[ $i -lt $n ] 2>/dev/null && b="${b}1" || b="${b}0"
	done
	for ((i = 0; i < 4; i++)); do
		s=$(echo "$b" | cut -c$(($(($i * 8)) + 1))-$(($(($i + 1)) * 8)))
		[ "$m" == "" ] && m="$((2#${s}))" || m="${m}.$((2#${s}))"
	done
	echo "$m"
}

# $1 is IPv4 address, $2 is IPv4 subnet.
function ipv4Calc() {
	tmpIp4="$1"
	tmpIp4Mask=$(netmask "$2")

	IFS=. read -r i1 i2 i3 i4 <<<"$tmpIp4"
	IFS=. read -r m1 m2 m3 m4 <<<"$tmpIp4Mask"

	tmpNetwork="$((i1 & m1)).$((i2 & m2)).$((i3 & m3)).$((i4 & m4))"
	tmpBroadcast="$((i1 & m1 | 255 - m1)).$((i2 & m2 | 255 - m2)).$((i3 & m3 | 255 - m3)).$((i4 & m4 | 255 - m4))"
	tmpFirstIP="$((i1 & m1)).$((i2 & m2)).$((i3 & m3)).$(((i4 & m4) + 1))"
	tmpFiLast="$(echo "$tmpFirstIP" | cut -d'.' -f 4)"
	FirstIP="$tmpFirstIP"
	tmpLastIP="$((i1 & m1 | 255 - m1)).$((i2 & m2 | 255 - m2)).$((i3 & m3 | 255 - m3)).$(((i4 & m4 | 255 - m4) - 1))"
	tmpLiLast="$(echo "$tmpLastIP" | cut -d'.' -f 4)"
	LastIP="$tmpLastIP"
	[[ "$tmpFiLast" > "$tmpLiLast" ]] && {
		FirstIP="$tmpLastIP"
		LastIP="$tmpFirstIP"
	}
	[[ "$2" > "31" ]] && {
		FirstIP="$tmpNetwork"
		LastIP="$tmpNetwork"
	}
	echo -e "Network:   $tmpNetwork\nBroadcast: $tmpBroadcast\nFirstIP:   $FirstIP\nLastIP:    $LastIP\n"
}

# Unsuitable settings of subnet will cause not only "Death Red" of Debian installer which is called "unreachable gateway"
# but also contributes to some additional negative results as of if it's wider than the actual,
# this host will lose communications with some other servers which are serving in public internet because these will be treated as intranet hosts.
# To the opposite, if the subnet of one server is narrower than the actual, this host will lose communications with some local hosts because these will be treated as public servers.
# As an environment of a VPS, a narrower subnet causes less bad subsequentials than a wider prefer because VPS is usually be used by individual.
# If it's in a cluster such as home, office or company which is a place of that usually needs to transmit data with other hosts within LAN(local area network),
# the better opinion is to setting a wider value if you don't know them well.
# To figure out the most suitable subnet of a class segment of one IP or just a specific IP address,
# you can visit: https://bgp.tools/ which allows you to inquire announced allocations of IP addresses that were assigned by Internet Organizations.
#
# $1 is "$ipAddr", $2 is "$ipGate"
function ipv4SubnetCertificate() {
	# If the IP and gateway are not in the same IPv4 A class, the prefix of netmask should be "1", transfer to whole IPv4 address is 128.0.0.1
	# The range of 190.168.23.175/1 is 128.0.0.0 - 255.255.255.255, the gateway 169.254.0.1 can be included.
	[[ $(echo $1 | cut -d'.' -f 1) != $(echo $2 | cut -d'.' -f 1) ]] && tmpIpMask="1"
	# If the IP and gateway are in the same IPv4 A class, not in the same IPv4 B class, the prefix of netmask should less equal than "8", transfer to whole IPv4 address is 255.0.0.0
	# The range of 190.168.23.175/8 is 190.0.0.0 - 190.255.255.255, the gateway 169... can't be included.
	[[ $(echo $1 | cut -d'.' -f 1) == $(echo $2 | cut -d'.' -f 1) ]] && tmpIpMask="8"
	# If the IP and gateway are in the same IPv4 A B class, not in the same IPv4 C class, the prefix of netmask should less equal than "16", transfer to whole IPv4 address is 255.255.0.0
	# The range of 190.168.23.175/16 is 190.168.0.0 - 190.168.255.255, the gateway 169... can't be included.
	[[ $(echo $1 | cut -d'.' -f 1,2) == $(echo $2 | cut -d'.' -f 1,2) ]] && tmpIpMask="16"
	# If the IP and gateway are in the same IPv4 A B C class, not in the same IPv4 D class, the prefix of netmask should less equal than "24", transfer to whole IPv4 address is 255.255.255.0
	# The range of 190.168.23.175/24 is 190.168.23.0 - 190.168.23.255, the gateway 169... can't be included.
	[[ $(echo $1 | cut -d'.' -f 1,2,3) == $(echo $2 | cut -d'.' -f 1,2,3) ]] && tmpIpMask="24"
	# So in summary of the IPv4 sample in above, we should assign subnet mask "128.0.0.1"(prefix "1") for it.
}

function storageError() {
	printf '\n[%bError%b] %s\n' "$red" "$plain" "$*" >&2
	return 1
}

# Choose from exact kernel whole-disk names. An implicit choice with multiple
# disks requires / and any separate /boot or /boot/efi to resolve to one disk.
function getDisk() {
	local requested="$1" raid="$2" release="$3"
	local inventory mounts parents entry disk size systemDisk='' rootSeen=0 ambiguous=0 found
	local diskRecord='^NAME="([^"]+)" TYPE="([^"]+)" SIZE="([0-9]+)" RO="([01])" FSTYPE="([^"]*)"$'
	local mountRecord='^NAME="([^"]+)" MOUNTPOINT="(/|/boot|/boot/efi)"$'
	local parentRecord='^NAME="([^"]+)" TYPE="disk"$'
	local -a disks=() capacities=()
	IncDisk='' AllDisks='' disksNum=0 diskCapacity=0 largestDiskCapacity=0
	inventory=$(LC_ALL=C lsblk -bdnpP -o NAME,TYPE,SIZE,RO,FSTYPE) || {
		storageError 'Unable to inventory disks with lsblk.'; return 1;
	}
	while IFS= read -r entry; do
		[[ -z "$entry" ]] && continue
		[[ "$entry" =~ $diskRecord ]] || { storageError 'Unexpected lsblk disk inventory.'; return 1; }
		disk=${BASH_REMATCH[1]} size=${BASH_REMATCH[3]}
		[[ ${BASH_REMATCH[2]} == disk && ${BASH_REMATCH[4]} == 0 && $size != 0 ]] || continue
		case ${BASH_REMATCH[5]} in iso9660|udf) continue ;; esac
		[[ "$disk" =~ ^/dev/[a-zA-Z0-9_-]+$ && ! "$disk" =~ ^/dev/(fd|sr|ram|loop)[0-9]+$ ]] || continue
		disks+=("$disk") capacities+=("$size")
		if ((size > largestDiskCapacity)); then largestDiskCapacity=$size; fi
	done <<< "$inventory"

	disksNum=${#disks[@]}
	AllDisks="${disks[*]}"
	if ((disksNum == 0)); then
		storageError 'No writable whole disks found.'; return 1
	fi
	if [[ -n "$requested" && "$requested" != all ]]; then
		IncDisk="/dev/${requested#/dev/}"
	elif ((disksNum == 1)); then
		IncDisk=${disks[0]}
	else
		mounts=$(LC_ALL=C lsblk -lnpP -o NAME,MOUNTPOINT) || {
			storageError 'Unable to read mounted disk topology with lsblk.'; return 1;
		}
		while IFS= read -r entry; do
			[[ "$entry" =~ $mountRecord ]] || continue
			disk=${BASH_REMATCH[1]}
			if [[ ${BASH_REMATCH[2]} == / ]]; then rootSeen=1; fi
			parents=$(LC_ALL=C lsblk -snpP -o NAME,TYPE -- "$disk") || { ambiguous=1; continue; }
			found=0
			while IFS= read -r entry; do
				[[ "$entry" =~ $parentRecord ]] || continue
				found=1
				disk=${BASH_REMATCH[1]}
				if [[ " $AllDisks " != *" $disk "* || ( -n "$systemDisk" && "$disk" != "$systemDisk" ) ]]; then
					ambiguous=1
				else
					systemDisk=$disk
				fi
			done <<< "$parents"
			if ((found == 0)); then ambiguous=1; fi
		done <<< "$mounts"
		if ((rootSeen && ! ambiguous)) && [[ -n "$systemDisk" ]]; then
			IncDisk=$systemDisk
		elif [[ -n "$raid" || ( "$requested" == all && "$release" != debian && "$release" != kali ) ]]; then
			# All disks are already in scope. Pick the first only as the boot disk.
			IncDisk=${disks[0]}
		else
			storageError "Cannot identify a unique system disk ($AllDisks). Use -setdisk <whole-disk-name>."; return 1
		fi
	fi

	local i
	for i in "${!disks[@]}"; do
		if [[ "${disks[i]}" == "$IncDisk" ]]; then
			diskCapacity=${capacities[i]}
			return 0
		fi
	done
	storageError "Invalid -setdisk '$requested': choose a writable whole disk ($AllDisks)."
}

# Check if there are several cloud init configs in CD drive.
function detectCloudinit() {
	internalCloudinitStatus="0"
	[[ $(blkid -tTYPE=iso9660 -odevice) ]] && {
		umount /mnt 2>/dev/null
		for cloudinitCdDrive in $(blkid -tTYPE=iso9660 -odevice); do
			mount $cloudinitCdDrive /mnt 2>/dev/null
			[[ $(find /mnt -name "meta_data*" -print -or -name "user_data*" -print -or -name "meta-data*" -print -or -name "user-data*" -print) ]] && {
				internalCloudinitStatus="1"
				umount /mnt 2>/dev/null
				break
			}
			umount /mnt 2>/dev/null
		done
	}
}

function diskType() {
	echo $(udevadm info --query all "$1" 2>/dev/null | grep 'ID_PART_TABLE_TYPE' | cut -d'=' -f2)
}

# Validate intent once before host setup and again after automatic DD fallback.
function validateStorageIntent() {
	local release=${1:-$linux_relese}
	release=${release,,}
	if [[ -n "$setRaid" ]]; then
		case "$setRaid" in
			0|1|5|6|10) ;;
			*) storageError "Unsupported -raid '$setRaid'. Use 0, 1, 5, 6 or 10."; return 1 ;;
		esac
		if [[ -n "$setDisk" && "$setDisk" != all ]]; then
			storageError '-raid selects all eligible disks. A single -setdisk conflicts with RAID.'; return 1
		fi
		if [[ "$ddMode" == 1 || "$useCloudImage" == 1 || "$setNetbootXyz" == 1 || "$setAutoConfig" != 1 ]]; then
			storageError '-raid requires an automatic native Debian, Kali or Red Hat family installation.'; return 1
		fi
		case "$release" in
			debian|kali|centos|rockylinux|almalinux|fedora) ;;
			*) storageError "-raid is unsupported for $release."; return 1 ;;
		esac
	elif [[ "$setDisk" == all ]]; then
		if [[ "$ddMode" == 1 || "$useCloudImage" == 1 || "$setNetbootXyz" == 1 || "$setAutoConfig" != 1 ]]; then
			storageError '-setdisk all requires an automatic native installer.'; return 1
		fi
		case "$release" in
			debian|kali|centos|rockylinux|almalinux|fedora) ;;
			*) storageError "-setdisk all is unsupported for $release."; return 1 ;;
		esac
	elif [[ -n "$setDisk" && "$setNetbootXyz" == 1 ]]; then
		storageError '-setdisk is unsupported with netboot.xyz.'; return 1
	fi
	return 0
}

function setKickstartDisks() {
	local selected=${1//\/dev\//}
	selected=${selected// /,}
	ksIncDisk=${IncDisk#/dev/}
	ignoreDisk="ignoredisk --only-use=$selected"
	clearPart="clearpart --drives=$selected --all --initlabel --disklabel=$diskLabel"
}

function setNormalRecipe() {
	local swapRecipe='' bootRecipe='' fileSystem=ext4
	swapSpace=${setSwap:-0}
	if [[ ! "$swapSpace" =~ ^[0-9]+$ ]]; then swapSpace=0; fi
	case "$linux_relese" in
	debian|kali|ubuntu)
		# partman-auto 'regular' partitions only its first resolved disk.
		if [[ "$setDisk" == all && "$disksNum" -gt 1 ]]; then
			printf 'Debian/Kali regular -setdisk all installs only to %s. Other disks are left alone.\n' "$IncDisk" >&2
		fi
		if [[ "$lowMemMode" == 1 && "$swapSpace" -lt 512 ]]; then swapSpace=512; fi
		if [[ "$swapSpace" -gt 0 ]]; then
			swapSpace=$(awk -v size="$swapSpace" 'BEGIN { printf "%d", size * 1.05078125 }')
			swapRecipe="$swapSpace 200 $swapSpace linux-swap method{ swap } format{ } ."
		fi
		if [[ "$setFileSystem" == xfs ]]; then fileSystem=xfs; fi
		defaultFileSystem="d-i partman/default_filesystem string $fileSystem"
		if [[ "$EfiSupport" == enabled ]]; then
			bootRecipe='538 538 1076 free $iflabel{ gpt } $reusemethod{ } method{ efi } format{ } .'
		elif [[ "$diskLabel" == gpt ]]; then
			bootRecipe='1 1 1 free $iflabel{ gpt } method{ biosgrub } .'
		fi
		FormatDisk="d-i partman-auto/disk string $IncDisk
d-i partman-auto/method string regular
d-i partman-basicfilesystems/no_swap boolean false
d-i partman-auto/choose_recipe select normal
d-i partman-auto/expert_recipe string normal :: $bootRecipe $swapRecipe 1076 150 -1 $fileSystem method{ format } format{ } use_filesystem{ } filesystem{ $fileSystem } mountpoint{ / } ."
		;;
	centos|rockylinux|almalinux|fedora)
		if [[ "$setDisk" == all ]]; then
			setKickstartDisks "$AllDisks"
			FormatDisk='autopart'
		else
			setKickstartDisks "$IncDisk"
			if [[ "$swapSpace" -lt 512 ]]; then swapSpace=512; fi
			FormatDisk="part / --fstype=xfs --ondisk=$ksIncDisk --grow --size=1024
part swap --ondisk=$ksIncDisk --size=$swapSpace
part /boot --fstype=xfs --ondisk=$ksIncDisk --size=1024"
			if [[ "$EfiSupport" == enabled ]]; then
				FormatDisk+=$'\n'"part /boot/efi --fstype=efi --ondisk=$ksIncDisk --size=512"
			elif [[ "$diskLabel" == gpt ]]; then
				FormatDisk+=$'\n'"part biosboot --fstype=biosboot --ondisk=$ksIncDisk --size=1"
			fi
		fi
		;;
	esac
	return 0
}

# RAID opts in to all eligible disks. /boot is RAID1, / uses the requested
# level, and RAID has no swap. A plain ESP is used for UEFI boot. Multiple
# ESPs (partman) do not imply replication or automatic disk-failure failover.
function setRaidRecipe() {
	local level=$1 minimum disk base bootIndex=1 rootIndex=2 bootParts='' rootParts='' firmwarePart=''
	local index=0 bootMembers='' rootMembers=''
	local -a selectedDisks
	case "$level" in
		0|1) minimum=2 ;;
		5) minimum=3 ;;
		6|10) minimum=4 ;;
		*) storageError "Unsupported RAID level '$level'."; return 1 ;;
	esac
	if ((disksNum < minimum)); then
		storageError "RAID $level needs at least $minimum writable whole disks. Found $disksNum."; return 1
	fi
	read -r -a selectedDisks <<< "$AllDisks"
	case "$linux_relese" in
	debian|kali)
		# partman applies the same expert recipe to every listed disk. Keep
		# member numbers in sync with the firmware partition at the front.
		if [[ "$EfiSupport" == enabled ]]; then
			firmwarePart='538 538 538 free $primary{ } $iflabel{ gpt } $reusemethod{ } method{ efi } format{ } .'
		elif [[ "$diskLabel" == gpt ]]; then
			firmwarePart='1 1 1 free $primary{ } $iflabel{ gpt } method{ biosgrub } .'
		fi
		if [[ -n "$firmwarePart" ]]; then bootIndex=2; rootIndex=3; fi
		for disk in "${selectedDisks[@]}"; do
			base=$disk
			if [[ "$base" == *[0-9] ]]; then base+=p; fi
			bootParts+=${bootParts:+#}$base$bootIndex
			rootParts+=${rootParts:+#}$base$rootIndex
		done
		defaultFileSystem='d-i partman/default_filesystem string ext4'
		FormatDisk="d-i partman-auto/disk string $AllDisks
d-i partman-auto/method string raid
d-i partman-auto/choose_recipe select multiraid
d-i partman-auto/expert_recipe string multiraid :: $firmwarePart 1076 1076 1076 raid \$primary{ } method{ raid } . 1076 10000 -1 raid \$primary{ } method{ raid } .
d-i partman-auto-raid/recipe string 1 $disksNum 0 ext4 /boot $bootParts . $level $disksNum 0 ext4 / $rootParts .
d-i partman-md/confirm boolean true
d-i partman-md/confirm_nooverwrite boolean true
d-i partman-basicfilesystems/no_swap boolean false"
		if [[ "$EfiSupport" != enabled ]]; then StorageBootDisks=$AllDisks; fi
		;;
	centos|rockylinux|almalinux|fedora)
		setKickstartDisks "$AllDisks"
		FormatDisk=''
		if [[ "$EfiSupport" == enabled ]]; then
			FormatDisk="part /boot/efi --fstype=efi --ondisk=$ksIncDisk --size=512"$'\n'
		elif [[ "$diskLabel" == gpt ]]; then
			FormatDisk="part biosboot --fstype=biosboot --ondisk=$ksIncDisk --size=1"$'\n'
		fi
		for disk in "${selectedDisks[@]}"; do
			index=$((index + 1))
			FormatDisk+="part raid.1$index --ondisk=${disk#/dev/} --size=1024"$'\n'
			FormatDisk+="part raid.2$index --ondisk=${disk#/dev/} --size=1024 --grow"$'\n'
			bootMembers+=" raid.1$index"
			rootMembers+=" raid.2$index"
		done
		FormatDisk+="raid /boot --fstype=xfs --device=boot --level=1$bootMembers
raid / --fstype=xfs --device=root --level=$level$rootMembers"
		;;
	*) storageError "-raid is unsupported for $linux_relese."; return 1 ;;
	esac
	return 0
}

function prepareStorage() {
	local selected capacity
	validateStorageIntent || return 1
	if [[ "$setNetbootXyz" == 1 ]]; then return 0; fi
	getDisk "$setDisk" "$setRaid" "$linux_relese" || return 1
	selected=$IncDisk capacity=$diskCapacity diskLabel=msdos
	StorageBootDisks=$IncDisk
	if [[ -n "$setRaid" || ( "$setDisk" == all && "$linux_relese" != debian && "$linux_relese" != kali ) ]]; then
		selected=$AllDisks capacity=$largestDiskCapacity
	fi
	if [[ "$EfiSupport" == enabled || "$partitionTable" == gpt || "$capacity" -ge 2199023255552 ]]; then diskLabel=gpt; fi
	if [[ -n "$setRaid" ]]; then
		setRaidRecipe "$setRaid" || return 1
	else
		setNormalRecipe || return 1
	fi
	case "$linux_relese" in
	debian|kali|ubuntu)
		# Keep the same exact path list in the early check and preseed.
		PartmanEarlyCommand='available=$(list-devices disk) || exit 1; for disk in '"$selected"'; do printf "%s\n" "$available" | grep -F -x -q "$disk" || { echo "Selected disk unavailable: $disk" >&2; exit 1; }; done;'
		FormatDisk+=$'\n'"d-i partman-partitioning/choose_label select $diskLabel
d-i partman-partitioning/default_label string $diskLabel"
		if [[ "$EfiSupport" == enabled ]]; then
			FormatDisk+=$'\n''d-i partman-efi/non_efi_system boolean true'
		fi
		;;
	esac
	return 0
}

# $1 is timezone checkfile direction, $2 $3 $4 $5 and $6/$7/$8 are different IP geography location data providers to avoid if any of them has a downtime.
function getUserTimeZone() {
	if [[ ! "$TimeZone" =~ ^[a-zA-Z] ]]; then
		loginUser=$(who am i | awk '{print $1}' | sed 's/(//g' | sed 's/)//g')
		[[ -z "$loginUser" ]] && loginUser="root"
		# "azureuser" can't be shown compeletely in output of "netstat" and it's the default username in official template of Azure.
		[[ "${#loginUser}" -ge "7" ]] && loginUser=$(echo ${loginUser:0:7})
		# Alpine Linux doesn't support "who am i".
		# In some situations, there are several users with different IPs to connect to server by ssh service,
		# So we need to filter a list of "Send-Q" and IPs from netstat and sort from largest to smallest by "Sent-Q" to ensure which IP is the current user,
		# because the "Sent-Q" can record the data packs which IP is active for current ssh user.
		# The same as for IPv6s.
		GuestIP=$(netstat -naputeoW | grep -i 'established' | grep -i 'sshd: '$loginUser'' | grep -iw '^tcp\|udp' | awk '{print $3,$5}' | sort -t ' ' -k 1 -rn | awk '{print $2}' | head -n 1 | cut -d':' -f'1')
		[[ -z "$GuestIP" ]] && GuestIP=$(netstat -naputeoW | grep -i 'established' | grep -i "sshd-session" | grep -i "on" | grep -iw '^tcp\|udp' | awk '{print $3,$5}' | sort -t ' ' -k 1 -rn | awk '{print $2}' | head -n 1 | cut -d':' -f'1')
		if [[ ! -z "$GuestIP" ]]; then
			checkIfIpv4AndIpv6IsLocalOrPublic "$GuestIP" ""
			# If some users are connecting to ssh service via private IPs, the actual location of this server may be the same as the public IP of this server like:
			# I created a virtual machine by VMware on my laptop and access it with as "192.168.0.217", to determine timezone of current user according to this IP is meaningless.
			[[ "$ipv4LocalOrPublicStatus" == '1' ]] && {
				GuestIP=$(timeout 0.3s dig -4 TXT +short o-o.myaddr.l.google.com @ns3.google.com | sed 's/\"//g')
				[[ "$GuestIP" == "" ]] && GuestIP=$(timeout 0.3s dig -4 TXT CH +short whoami.cloudflare @1.0.0.3 | sed 's/\"//g')
			}
		else
			GuestIP=$(netstat -naputeoW | grep -i 'established' | grep -i 'sshd: '$loginUser'' | grep -iw '^tcp6\|udp6' | awk '{print $3,$5}' | sort -t ' ' -k 1 -rn | awk '{print $2}' | head -n 1 | awk -F':' '{for (i=1;i<=NF-1;i++)printf("%s:", $i);print ""}' | sed 's/.$//')
			[[ -z "$GuestIP" ]] && GuestIP=$(netstat -naputeoW | grep -i 'established' | grep -i "sshd-session" | grep -i "on" | grep -iw '^tcp6\|udp6' | awk '{print $3,$5}' | sort -t ' ' -k 1 -rn | awk '{print $2}' | head -n 1 | awk -F':' '{for (i=1;i<=NF-1;i++)printf("%s:", $i);print ""}' | sed 's/.$//')
			checkIfIpv4AndIpv6IsLocalOrPublic "" "$GuestIP"
			[[ "$ipv6LocalOrPublicStatus" == '1' ]] && {
				GuestIP=$(timeout 0.3s dig -6 TXT +short o-o.myaddr.l.google.com @ns3.google.com | sed 's/\"//g')
				[[ "$GuestIP" == "" ]] && GuestIP=$(timeout 0.3s dig -6 TXT CH +short whoami.cloudflare @2606:4700:4700::1003 | sed 's/\"//g')
			}
		fi
		for Count in "$2$GuestIP" "$3$GuestIP" "$4$GuestIP" "$5$GuestIP/json/" "$6" "$7" "$8"; do
			[[ "$TimeZone" == "Asia/Shanghai" ]] && break
			if [[ "$Count" =~ ^[a-zA-Z0-9]+$ ]]; then
				tmpApi=$(echo -n "$Count" | base64 -d)
				Count="https://api.ipgeolocation.io/timezone?apiKey=$tmpApi&ip=$GuestIP"
			fi
			TimeZone=$(curl -s "$Count" -A firefox 2>/dev/null | jq '.timezone, .time_zone' 2>/dev/null | grep -v "null" | tr -d '"')
			checkTz=$(echo $TimeZone | cut -d'/' -f 1)
			[[ -n "$checkTz" && "$checkTz" =~ ^[a-zA-Z] ]] && break
		done
		[[ -z "$TimeZone" ]] && TimeZone="Asia/Tokyo"
	else
		echo $(timedatectl list-timezones) >>"$1"
		[[ $(grep -c "$TimeZone" "$1") == "0" || ! "/usr/share/zoneinfo/$1" ]] && TimeZone="Asia/Tokyo"
		rm -rf "$1"
	fi
}

function checkEfi() {
	# The kernel exposes this directory on UEFI boots even without efivarfs.
	EfiSupport="disabled"
	if [[ -d "$1" ]]; then
		EfiSupport="enabled"
	fi
}

function installnetFullGrubConfig() {
	[[ -f "$1" && -s "$1" ]] || return 1
	# Modern RHEL's EFI file only forwards to the central GRUB configuration.
	grep -Eq '^[[:space:]]*(menuentry|blscfg)([[:space:]]|$)' "$1" && return 0
	grep -Eq '^[[:space:]]*configfile[[:space:]]' "$1" && return 1
	grep -Eq '^[[:space:]]*insmod[[:space:]]' "$1"
}

# Prefer the distribution's EFI symlink or a full RHEL 7/8 vendor config.
function checkGrub() {
	local candidate config="" dir prefix link
	local -a vendorConfigs=()
	GRUBDIR="" GRUBFILE="" GRUBTYPE=""
	if [[ "$EfiSupport" == "enabled" ]]; then
		link="${3%/}/grub2-efi.cfg"
		if [[ -L "$link" ]] && installnetFullGrubConfig "$link"; then
			config="$link"
		else
			for candidate in "${6%/}"/*/"$4" "${6%/}"/*/"$5"; do
				installnetFullGrubConfig "$candidate" && vendorConfigs+=("$candidate")
			done
			if (( ${#vendorConfigs[@]} > 1 )); then
				printf '%s\n' 'Multiple full EFI GRUB configurations found. Verify the active configuration or use --loader.' >&2
				return 1
			fi
			config="${vendorConfigs[0]}"
		fi
	fi
	if [[ -z "$config" ]]; then
		for dir in "$1" "$2" "$3"; do
			for candidate in "${dir%/}/$4" "${dir%/}/$5"; do
				if installnetFullGrubConfig "$candidate"; then
					config="$candidate"
					break 2
				fi
			done
		done
	fi
	[[ -n "$config" ]] || return 1
	config=$(readlink -f -- "$config") && [[ -f "$config" ]] || return 1
	for prefix in grub2 grub; do
		if command -v "$prefix-script-check" >/dev/null && command -v "$prefix-probe" >/dev/null && command -v "$prefix-mkrelpath" >/dev/null; then
			GRUBDIR="${config%/*}" GRUBFILE="${config##*/}" GrubCommandPrefix="$prefix"
			[[ "$prefix" == grub2 ]] && GRUBTYPE="isGrub2" || GRUBTYPE="isGrub1"
			return 0
		fi
	done
	printf '%s\n' 'GRUB syntax checker, probe or path resolver is missing. Install the matching GRUB utilities or use --loader.' >&2
	return 1
}

function installnetCopyBootPayload() {
	local kind="$1" dest="$2" source="$3" ramdisk="${4:-}" signature
	[[ -f "$source" && ! -L "$source" && -s "$source" ]] || return 1
	if [[ "$kind" == iso ]]; then
		cp -- "$source" "$dest/netboot.xyz.iso" || return 1
		signature=$(od -An -tx1 -j 32769 -N 5 "$dest/netboot.xyz.iso") || return 1
		[[ "$signature" == ' 43 44 30 30 31' ]]
		return
	fi
	[[ -f "$ramdisk" && ! -L "$ramdisk" && -s "$ramdisk" ]] || return 1
	cp -- "$source" "$dest/vmlinuz" && cp -- "$ramdisk" "$dest/initrd.img" || return 1
	# Validate the copied bytes. A nonempty error page or partial pipeline is insufficient.
	case "$VER" in
	arm64|aarch64)
		signature=$(od -An -tx1 -j 56 -N 4 "$dest/vmlinuz") || return 1
		if [[ "$signature" != ' 41 52 4d 64' ]]; then
			# Some ARM netboot images provide a gzip-compressed Linux Image.
			gzip -t -- "$dest/vmlinuz" || return 1
			signature=$(gzip -dc -- "$dest/vmlinuz" | od -An -tx1 -j 56 -N 4) || return 1
			[[ "$signature" == ' 41 52 4d 64' ]] || return 1
		fi
		;;
	*)
		signature=$(od -An -tx1 -j 510 -N 8 "$dest/vmlinuz") || return 1
		[[ "$signature" == ' 55 aa '*\ 48\ 64\ 72\ 53 ]] || return 1
		;;
	esac
	gzip -t -- "$dest/initrd.img" && (set -o pipefail; gzip -dc -- "$dest/initrd.img" | cpio -it >/dev/null 2>&1)
}

function installnetExportLoader() (
	umask 077
	local homeDir output
	homeDir=$(cd -P -- "$HOME" && pwd -P) || return 1
	case "$homeDir" in /boot|/boot/*) return 1 ;; esac
	output="$homeDir/loader"
	if ! mkdir -- "$output" 2>/dev/null; then
		[[ -e "$output" || -L "$output" ]] || return 1
		output=$(mktemp -d "$homeDir/loader.XXXXXX") || return 1
	fi
	if ! installnetCopyBootPayload "$1" "$output" "$2" "${3:-}"; then
		rm -f -- "$output/vmlinuz" "$output/initrd.img" "$output/netboot.xyz.iso"
		rmdir -- "$output"
		return 1
	fi
	printf 'Loader files: %s\n' "$output"
)

function installnetGrubRoot() {
	local probe="$GrubCommandPrefix-probe" target="$1" filesystem partmap abstraction uuid module
	filesystem=$("$probe" --target=fs "$target") || return 1
	partmap=$("$probe" --target=partmap "$target") || return 1
	abstraction=$("$probe" --target=abstraction "$target") || return 1
	uuid=$("$probe" --target=fs_uuid "$target") || return 1
	[[ "$filesystem" =~ ^[a-zA-Z0-9_]+$ && "$uuid" =~ ^[a-zA-Z0-9_-]+$ ]] || return 1
	for module in $partmap; do
		case "$module" in netbsd|openbsd) module=bsd ;; esac
		[[ "$module" =~ ^[a-zA-Z0-9_]+$ ]] || return 1
		printf '  insmod part_%s\n' "$module"
	done
	for module in $abstraction; do
		[[ "$module" =~ ^[a-zA-Z0-9_]+$ ]] || return 1
		printf '  insmod %s\n' "$module"
	done
	if [[ " $abstraction " == *' cryptodisk '* || "$abstraction" == *$'\ncryptodisk'* ]]; then
		local cryptUUIDs cryptUUID
		cryptUUIDs=$("$probe" --target=cryptodisk_uuid "$target") && [[ -n "$cryptUUIDs" ]] || return 1
		for cryptUUID in $cryptUUIDs; do
			[[ "$cryptUUID" =~ ^[a-zA-Z0-9_-]+$ ]] || return 1
			printf '  cryptomount -u %s\n' "$cryptUUID"
		done
	fi
	printf '  insmod %s\n  search --no-floppy --fs-uuid --set=root %s\n' "$filesystem" "$uuid"
}

function installnetGrubOptions() {
	local bootOptions
	[[ "$setInterfaceName" == 1 ]] && Add_OPTION="$Add_OPTION net.ifnames=0 biosdevname=0"
	[[ "$setIPv6" == 0 ]] && Add_OPTION="$Add_OPTION ipv6.disable=1"
	case "$linux_relese" in
	debian|ubuntu|kali)
		bootOptions="auto=true $Add_OPTION hostname=$HostName domain=$linux_relese quiet"
		;;
	alpinelinux)
		local ipOption=ip=dhcp
		if [[ "$IPStackType" == IPv6Stack ]]; then
			[[ "$Network6Config" == isStatic ]] && ipOption="ip=$fakeIpv4:::$fakeIpMask::$interface6:::"
		else
			[[ "$Network4Config" == isStatic ]] && ipOption="ip=$IPv4::$GATE:$MASK::$interface4::$ipDNS:"
			[[ "$BurnIrregularIpv4Status" == 1 ]] && ipOption="ip=$IPv4:::$ipMask::$interface4::$ipDNS:"
		fi
		bootOptions="alpine_repo=$LinuxMirror/$DIST/main/ modloop=$ModLoopUrl $ipOption $Add_OPTION"
		;;
	centos|rockylinux|almalinux|fedora)
		ipv6ForRedhatGrub
		bootOptions="$Add_OPTION inst.nomemcheck quiet $ipv6StaticConfForKsGrub"
		[[ "$setAutoConfig" == 0 ]] || bootOptions="inst.ks=file://ks.cfg $bootOptions"
		;;
	*) return 1 ;;
	esac
	[[ -n "$ttyConsole" ]] && bootOptions="$bootOptions $ttyConsole"
	[[ -n "$setConsole" ]] && bootOptions="$bootOptions --- console=$setConsole"
	printf '%s' "$bootOptions"
}

function installnetPrepareGrub() (
	umask 077
	[[ "$loaderMode" == 0 && -n "$GRUBDIR" && -n "$GRUBFILE" ]] || return 1
	local kind="$1" source="$2" ramdisk="${3:-}" cfg="$GRUBDIR/$GRUBFILE"
	local payload entryId title kernelCmd initrdCmd kernelPath imagePath bootOptions option optionLine="" memdisk
	local backup envFile envBackup probePath="$GrubCommandPrefix-mkrelpath" editEnv="$GrubCommandPrefix-editenv"
	local -a options=()
	# Serialize this script's preparations on the same GRUB directory.
	exec {grubLock}<"$GRUBDIR" && flock -x "$grubLock" || return 1
	payload=$(mktemp -d /boot/installnet.XXXXXX) || return 1
	grubDraft="" envDraft="" keepPayload=0
	trap '[[ -z "$grubDraft" ]] || rm -f -- "$grubDraft"; [[ -z "$envDraft" ]] || rm -f -- "$envDraft"; if [[ "$keepPayload" == 0 ]]; then rm -f -- "$payload/vmlinuz" "$payload/initrd.img" "$payload/memdisk" "$payload/netboot.xyz.iso"; rmdir -- "$payload"; fi' EXIT
	trap 'exit 1' HUP INT TERM
	installnetCopyBootPayload "$kind" "$payload" "$source" "$ramdisk" || return 1
	entryId="${payload##*/}"
	if [[ "$kind" == iso ]]; then
		title='Bootable ISO Image: netboot.xyz'
		memdisk="$ramdisk"
		[[ -f "$memdisk" && -s "$memdisk" ]] && cp -- "$memdisk" "$payload/memdisk" || return 1
		kernelCmd=linux16 initrdCmd=initrd16 optionLine=' iso raw'
		kernelPath=$("$probePath" "$payload/memdisk") && imagePath=$("$probePath" "$payload/netboot.xyz.iso") || return 1
	else
		title="Install $Relese $DIST $VER"
		# Keep the host's UEFI/BIOS kernel command variant. RHEL BLS configurations may lack inline entries.
		kernelCmd=$(awk '$1 ~ /^linux(efi|16)?$/ && $2 ~ /^\// {print $1; exit}' "$cfg")
		if [[ -z "$kernelCmd" ]]; then
			kernelCmd=linux
			if [[ "$GRUBTYPE" == isGrub2 && "$VER" =~ ^(amd64|x86_64)$ && "${CurrentOSVer:-}" =~ ^[0-9]+$ && "$CurrentOSVer" -le 8 ]]; then
				[[ "$EfiSupport" == enabled ]] && kernelCmd=linuxefi || kernelCmd=linux16
			fi
		fi
		initrdCmd="initrd${kernelCmd#linux}"
		bootOptions=$(installnetGrubOptions) || return 1
		[[ "$bootOptions" != *$'\n'* && "$bootOptions" != *$'\r'* ]] || return 1
		read -r -a options <<< "$bootOptions"
		for option in "${options[@]}"; do
			optionLine+=" '${option//\'/\'\\\'\'}'"
		done
		kernelPath=$("$probePath" "$payload/vmlinuz") && imagePath=$("$probePath" "$payload/initrd.img") || return 1
	fi
	[[ "$kernelPath" =~ ^/[a-zA-Z0-9_./@+-]+$ && "$imagePath" =~ ^/[a-zA-Z0-9_./@+-]+$ && "$title" != *\'* && "$title" != *$'\n'* ]] || return 1
	grubDraft=$(mktemp "$GRUBDIR/.installnet.cfg.XXXXXX") || return 1
	cp -p -- "$cfg" "$grubDraft" || return 1
	# Keep the installed menu and provider defaults. The new entry discovers its own filesystem.
	{
		printf '\nmenuentry '\''%s'\'' --id '\''%s'\'' --class os {\n' "$title" "$entryId" &&
		installnetGrubRoot "$payload" &&
		printf '  %s %s%s\n  %s %s\n}\n' "$kernelCmd" "$kernelPath" "$optionLine" "$initrdCmd" "$imagePath"
	} >> "$grubDraft" || return 1
	# A stock GRUB header consumes next_entry. Stage its environment separately.
	if grep -Eq '^[[:space:]]*set[[:space:]]+default=[" ]*\$\{?next_entry' "$cfg" &&
	   grep -Eq '^[[:space:]]*load_env([[:space:]]|$)' "$cfg"; then
		envFile="$GRUBDIR/grubenv"
		if [[ -L "$envFile" ]]; then
			envFile=$(readlink -f -- "$envFile") && [[ -f "$envFile" ]] || return 1
		fi
		envDraft=$(mktemp "${envFile%/*}/.installnet.env.XXXXXX") || return 1
		if [[ -e "$envFile" ]]; then
			[[ -f "$envFile" ]] && cp -p -- "$envFile" "$envDraft" || return 1
		else
			"$editEnv" "$envDraft" create || return 1
		fi
		"$editEnv" "$envDraft" set "next_entry=$entryId" || return 1
	else
		# Older provider configurations use a numeric or fixed default instead of next_entry.
		printf '\nset default="%s"\n' "$entryId" >> "$grubDraft" || return 1
	fi
	"$GrubCommandPrefix-script-check" "$grubDraft" || return 1
	backup=$(mktemp "$GRUBDIR/$GRUBFILE.installnet.XXXXXX.bak") || return 1
	if ! cp -p -- "$cfg" "$backup"; then
		rm -f -- "$backup"
		return 1
	fi
	if [[ -n "$envDraft" && -f "$envFile" ]]; then
		envBackup=$(mktemp "${envFile%/*}/grubenv.installnet.XXXXXX.bak") || return 1
		if ! cp -p -- "$envFile" "$envBackup"; then
			rm -f -- "$envBackup"
			return 1
		fi
	fi
	keepPayload=1
	if ! mv -fT -- "$grubDraft" "$cfg"; then
		keepPayload=0
		return 1
	fi
	if [[ -n "$envDraft" ]] && ! mv -fT -- "$envDraft" "$envFile"; then
		if mv -fT -- "$backup" "$cfg"; then
			keepPayload=0
		else
			printf 'GRUB rollback failed. Original configuration is preserved at %s\n' "$backup" >&2
		fi
		return 1
	fi
	printf 'GRUB configuration: %s\nGRUB backup: %s\n' "$cfg" "$backup"
	if [[ -n "$envBackup" ]]; then
		printf 'GRUB environment backup: %s\n' "$envBackup"
	fi
	if [[ -z "$envDraft" ]]; then
		printf 'GRUB uses a fixed default. Restore the backup to revert the installer selection.\n'
	fi
	return 0
)

function installnetPrepareNetboot() (
	local isoFile mirror memdisk candidate
	if [[ "$loaderMode" == 0 ]] && { [[ "$EfiSupport" == enabled ]] || [[ ! "$VER" =~ ^(x86_64|amd64|i386)$ ]]; }; then
		printf '%s\n' 'The netboot.xyz ISO GRUB entry requires x86 BIOS. Use --loader to export the ISO.' >&2
		return 1
	fi
	if [[ "$IsCN" == cn ]]; then
		mirror='https://gitee.com/mb9e8j2/Tools/raw/master/Linux_reinstall/RedHat/NetbootXyz/netboot.xyz.iso'
	else
		mirror='https://boot.netboot.xyz/ipxe/netboot.xyz.iso'
	fi
	isoFile=$(mktemp /tmp/installnet-netboot.XXXXXX) || return 1
	trap 'rm -f -- "$isoFile"' EXIT
	trap 'exit 1' HUP INT TERM
	printf 'Mirror: %s\n' "$mirror"
	wget -qO "$isoFile" "$mirror" || return 1
	if [[ "$loaderMode" == 1 ]]; then
		installnetExportLoader iso "$isoFile"
		return
	fi
	for candidate in /usr/share/syslinux/memdisk /usr/lib/syslinux/memdisk /usr/lib/syslinux/bios/memdisk; do
		if [[ -s "$candidate" ]]; then
			memdisk="$candidate"
			break
		fi
	done
	if [[ -z "$memdisk" ]] && command -v apt-get >/dev/null 2>&1; then
		apt-get install -y syslinux-common || return 1
		for candidate in /usr/share/syslinux/memdisk /usr/lib/syslinux/memdisk /usr/lib/syslinux/bios/memdisk; do
			if [[ -s "$candidate" ]]; then memdisk=$candidate; break; fi
		done
	fi
	if [[ -z "$memdisk" ]]; then
		printf '%s\n' 'Syslinux MEMDISK is required. Install syslinux-common (Debian) or syslinux (RHEL).' >&2
		return 1
	fi
	installnetPrepareGrub iso "$isoFile" "$memdisk"
)

# For AWS arm64, "console=tty1 console=ttyS0,115200n8" must be added to menuentry of the grub in order to successfully rebooting to the netboot installer kernel and viewing graphis on serial console.
# Note: When booting into a new grub menuentry that we generated, this is not suitable for amd64 architecture otherwise it will cause boot with "RETBleed attacks, data leaks possible!" and failed.
#       Arm64 instances of Oracle Cloud need "console=tty1".
#       Guest video display will be disabled on VNC of Oracle Cloud if arm64 cloud kernel installed.
#       Native Debian installation and generic cloud image of Debian will boot failed on arm64 instance of AWS EC2 because of missing drivers of ssd.
#
# Serial console parameters of default grub in official cloud images of several linux distributions:
# Debian 12 amd64:           console=tty0 console=ttyS0,115200 earlyprintk=ttyS0,115200 consoleblank=0
# AlmaLinux 9.2 arm64:       console=tty0 console=ttyS0,115200n8
# RockyLinux 9.2 arm64:      console=ttyS0,115200n8
# Ubuntu 22.04+ amd/arm64:   console=tty1 console=ttyS0
# For Ampere A1 arm64 processor, "console=ttyS0" is necessary.
# Serial console parameters of "yitian 710" arm64 processor in servers of AlibabaCloud ECS:
# Ubuntu 18.04+ arm64:       console=tty0 console=ttyAMA0,115200n8
# Cloud images of Ubuntu 20.04-22.04 will boot fail on "yitian 710".
function checkConsole() {
	for ttyItems in "console=tty" "console=ttyAMA" "console=ttyS"; do
		[[ $(grep "$ttyItems" $GRUBDIR/$GRUBFILE) ]] && {
			ttyConsole+="${ttyItems}0 "
		}
	done
	if [[ "$1" == "aarch64" || "$1" == "arm64" ]]; then
		[[ ! "$ttyConsole" =~ "ttyS" ]] && {
			if [[ $(echo "$ttyConsole" | grep "tty[0-9]") ]]; then
				ttyConsole="${ttyConsole} console=ttyS0 "
			else
				ttyConsole="${ttyConsole} console=tty1 console=ttyS0 "
			fi
		}
	fi
	ttyConsole=$(echo "$ttyConsole" | sed 's/console=tty[0-9]/console=tty1/g' | sed 's/console=ttyAMA[0-9]/console=ttyAMA0,115200n8/g' | sed 's/console=ttyS[0-9]/console=ttyS0,115200n8/g' | sed 's/.$//')
	[[ "$ttyConsole" =~ "ttyS" ]] && serialConsolePropertiesForGrub="$ttyConsole earlyprintk=ttyS0,115200n8 consoleblank=0"
	[[ "$1" == "aarch64" || "$1" == "arm64" ]] || ttyConsole=""
}

# $1 is $linux_relese, $2 is $RedHatSeries, $3 is $targetRelese
function checkMem() {
	TotalMem=$(awk '/^MemTotal:/ {print int($2 / 1024); exit}' /proc/meminfo)
	if [[ ! "$TotalMem" =~ ^[1-9][0-9]*$ ]]; then
		echo 'Unable to read system memory from /proc/meminfo.' >&2
		exit 1
	fi

	# "lowmem=+0, 1 or 2" is only for Debian/Kali.
	# "lowmem=+2" is dangerous because it will cause net-installer-kernel booting failed in any memory capacity.
	# "lowmem=+1" will disable many features including load other drivers to save memory to make installation successful.
	# "lowmem=+0" is to avoid Debian installer to enable low memory mode by force so that it can urge Debian installer to read "d-i non-free-firmware" from "preseed.cfg" to load many drivers like NVME disks to improve hardware compatibility, tested succeed on 512MB memory servers with Debian, Kali.
	# The actual available capacity of memory on AWS ec2 arm64 t4g model is 472mb in spite of the hardware which was announced by Amazon is "0.5G"
	# so that in this situation, distributing 512mb swap for target machine is necessary to avoid of installing linux kernel will meet a fatal for Debian series.
	# I decided to set a baseline of 672mb(any ram of current machine is lower than this) to deal with it at current(2023.11).
	[[ "$1" == 'debian' ]] || [[ "$1" == 'ubuntu' ]] || [[ "$1" == 'kali' ]] && {
		[[ "$TotalMem" -le "672" ]] && lowMemMode="1"
		if [[ "$TotalMem" -le "448" ]]; then
			lowmemLevel="lowmem=+1"
		elif [[ "$TotalMem" -le "1500" ]]; then
			lowmemLevel="lowmem=+0"
		else
			lowmemLevel=""
		fi
		[[ "$setMemCheck" == '1' ]] && {
			[[ "$TotalMem" -le "336" ]] && {
				echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 384 MB!\n"
				exit 1
			}
		}
	}
	# Without the function of OS re-installation templates in control panel which provided by cloud companies(many companies even have not).
	# A independent VPS with only one hard drive is lack of the secondary hard drive to format and copy new OS file to main hard drive.
	# So PXE installation need to use memory as a 'hard drive' temporary.
	# For redhat series, the main OS installation file is 'squashfs.img', for example, this is the link of rockylinux 8 LiveOS iso file:
	# http://dl.rockylinux.org/pub/rocky/8/Live/x86_64/Rocky-8-MATE-x86_64-latest.iso
	# If you download and mount it, you will found that the size of '/LiveOS/squashfs.img' is 1.55GB!
	# It means in first step of netboot installation, this 1.55GB file will be all downloaded and loaded in memory!
	# So and consider other install programs if necessary, even 2GB memory is not enough, 2.5GB only just pass, it's so ridiculous!
	# Debian 11 PXE installation will be able in low memory mode just 512M, why redhat loves swallow memory so much, is shame on you!
	# Redhat 9 slightly improved the huge occupy of the memory, 2GB RAM machine can run it successfully, but CentOS 9-stream needs 2.5GB RAM more.
	# Technology companies usually add useless functions and redundant code in new version of software increasingly.
	# They never optimize or improve it, just tell users they need to pay more to expand their hardware performance and adjust to the endless demand of them. it's not a correct decision.
	[[ "$setMemCheck" == '1' ]] && {
		[[ "$1" == 'fedora' || "$1" == 'rockylinux' || "$1" == 'almalinux' || "$1" == 'centos' ]] && {
			[[ "$TotalMem" -le "448" ]] && {
				echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 512 MB!\n"
				exit 1
			}
			if [[ "$1" == 'rockylinux' || "$1" == 'almalinux' || "$1" == 'centos' ]]; then
				if [[ "$2" == "8" ]] || [[ "$2" == "9" ]]; then
					[[ "$TotalMem" -le "2228" ]] && {
						echo -ne "\n[${red}Warning${plain}] Minimum system memory requirement is 2.2 GB for ${blue}KickStart${plain} native method.\n"
						lowMemMode="1"
						if [[ "$2" == "8" ]]; then
							echo -ne "\nSwitching to ${yellow}Rocky $2${plain} by ${blue}Cloud Init${plain} Installation... \n"
						elif [[ "$2" == "9" ]]; then
							echo -ne "\nSwitching to ${blue}Cloud Init${plain} Installation... \n"
						fi
					}
				elif [[ "$2" == "7" ]]; then
					[[ "$TotalMem" -le "1500" ]] && {
						echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 1.5 GB!\n"
						exit 1
					}
				fi
			elif [[ "$1" == 'fedora' ]]; then
				[[ "$TotalMem" -le "1722" ]] && {
					echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 1.7 GB!\n"
					exit 1
				}
			fi
		}
		[[ "$1" == 'alpinelinux' || "$3" == 'Ubuntu' ]] && {
			if [[ "$3" == 'Ubuntu' ]]; then
				[[ "$TotalMem" -le "448" ]] && {
					echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 512 MB!\n"
					exit 1
				}
			elif [[ "$1" == 'alpinelinux' ]]; then
				[[ "$TotalMem" -le "228" ]] && {
					echo -ne "\n[${red}Error${plain}] Minimum system memory requirement is 256 MB!\n"
					exit 1
				}
				[[ "$TotalMem" -le "736" ]] && {
					lowMemMode="1"
					setMotd="0"
				}
			fi
		}
		if [[ "$TotalMem" -le "2028" ]]; then
			setFail2banStatus="0"
			[[ "$setFail2ban" == "1" ]] && setFail2banStatus="1"
		else
			[[ "$setFail2ban" == "0" ]] && setFail2banStatus="0" || setFail2banStatus="1"
		fi
		[[ "$linux_relese" == 'debian' && "$DebianDistNum" -le "8" ]] && setFail2banStatus="0"
	}
}

function checkVirt() {
	virtWhat=""
	virtType=""
	[[ -n $(virt-what) ]] && {
		for virtItem in $(virt-what); do
			virtWhat+="$virtItem "
		done
		# Does not support OpenVZ or LXC.
		[[ $(echo $virtWhat | grep -i "openvz") || $(echo $virtWhat | grep -i "lxc") ]] && {
			echo -ne "\n[${red}Error${plain}] Virtualization of ${yellow}$virtWhat${plain}could not be supported!\n"
			echo -ne "\nTry to refer to the ${blue}following project${plain}: \n\n${underLine}https://github.com/LloydAsp/OsMutation${plain} \n\nfor learning more and then execute it as the re-installation.\n"
			exit 1
		}
	}
	for virtItem in $(dmidecode -s system-manufacturer | sed 's/[[:space:]]//g' | sed 's/[A-Z]/\l&/g') $(systemd-detect-virt | sed 's/[A-Z]/\l&/g') $(lscpu | grep -i "hypervisor vendor" | cut -d ':' -f 2 | sed 's/^[ \t]*//g' | sed 's/[A-Z]/\l&/g'); do
		virtType+="$virtItem "
	done
	showAllVirts=$(echo "$virtType$virtWhat" | sed 's/[[:space:]]/\n/g' | sort -u | tr -s '\n' ' ' | sed 's/^[ \t]*//g' | sed 's/[ \t]*$//g')
}

function checkSys() {
	# Remove AliYunDun(a guard process to support monitoring hardware status, scanning security breaches for alarm etc.) from Alibaba Cloud otherwise it will impede the installation.
	aliyundunProcess=$(ps -ef | grep -i 'aegis\|aliyun\|aliyundun\|assist-daemon' | grep -v 'grep\|-i' | awk -F ' ' '{print $NF}')
	[[ -n "$aliyundunProcess" ]] && {
		timeout 5s wget --no-check-certificate -qO /root/Fuck_Aliyun.sh 'https://git.io/fpN6E' && chmod a+x /root/Fuck_Aliyun.sh
		if [[ $? -ne 0 ]]; then
			wget --no-check-certificate -qO /root/Fuck_Aliyun.sh 'https://gitee.com/mb9e8j2/Fuck_Aliyun/raw/master/Fuck_Aliyun.sh' && sed -i 's/\r//g' /root/Fuck_Aliyun.sh && chmod a+x /root/Fuck_Aliyun.sh
		fi
		bash /root/Fuck_Aliyun.sh
		rm -rf /root/Fuck_Aliyun.sh
	}

	rm -rf /swapspace
	# Allocate 512 MB temporary swap to provent yum dead.
	if [[ ! -e "/swapspace" ]]; then
		fallocate -l 512M /swapspace
		chmod 600 /swapspace
		mkswap /swapspace
		swapon /swapspace
		# Prefer to divert temporary data from RAM to virtual memory when there are 70% left and below of RAM to pull out a biggest effort to make sure the allowance of RAM is sufficient for installing dependence.
		# In RAM that less and equal than 512 MB environment, the occupation of "yum / dnf" process could reach to nearly 49% at highest, the original value of swappiness in official templates of Simple Application Servers from Alibaba Cloud is "0".
		# The default number of this value is "60" for a standard Linux distribution like Debian/Kali/Redhat series, it's "90" on Alpine.
		# Mem:  446028(total)  216752(used)
		[[ $(cat /proc/sys/vm/swappiness | sed 's/[^0-9]//g') -lt "70" ]] && sysctl vm.swappiness=70
	fi

	# Fix debian security sources 404 not found (only of default sources)
	sed -i 's/^\(deb.*security.debian.org\/\)\(.*\)\/updates/\1debian-security\2-security/g' /etc/apt/sources.list

	CurrentOSVer=$(cat /etc/os-release | grep -w "VERSION_ID=*" | awk -F '=' '{print $2}' | sed 's/\"//g' | cut -d'.' -f 1)
	DebianRelease=""
	IsUbuntu=$(uname -a | grep -i "ubuntu")
	IsDebian=$(uname -a | grep -i "debian")
	IsKali=$(uname -a | grep -i "kali")
	apt update -y
	# Try to fix error of connecting to current mirror for Debian.
	if [[ "$CurrentOSVer" -ne 0 ]]; then
		apt update -y >/root/apt_execute.log
		if [[ $(grep -i "debian" /root/apt_execute.log) ]]; then
			# Delete the apt mirror with ejected optical drive.
			if [[ $(grep -i "err:[0-9]" /root/apt_execute.log) ]] && [[ $(grep -i "cdrom" /root/apt_execute.log) ]]; then
				sed -i "/^deb cdrom/d" /etc/apt/sources.list
				# Refresh cache of logs of apt update.
				rm -rf /root/apt_execute.log
				apt update -y >/root/apt_execute.log
			fi
			if [[ $(grep -i "err:[0-9]" /root/apt_execute.log) || $(grep -i "404  not found" /root/apt_execute.log) ]]; then
				currentDebianMirror=$(sed -n '/^deb /'p /etc/apt/sources.list | head -n 1 | awk '{print $2}' | sed -e 's|^[^/]*//||' -e 's|/.*$||')
				if [[ "$CurrentOSVer" -gt "9" ]]; then
					# Replace invalid mirror of Debian to 'deb.debian.org' if current version has not been 'EOL'(End Of Life).
					sed -ri "s/$currentDebianMirror/deb.debian.org/g" /etc/apt/sources.list
				else
					# Replace invalid mirror of Debian to 'archive.debian.org' because it had been marked with 'EOL'.
					sed -ri "s/$currentDebianMirror/archive.debian.org/g" /etc/apt/sources.list
				fi
				# Disable get security update.
				sed -ri 's/^deb-src/# deb-src/g' /etc/apt/sources.list
				apt update -y
			fi
		fi
		# Fix security signature check failure of Kali.
		if [[ "$IsKali" ]] && [[ $(grep -i "public key is not available" /root/apt_execute.log) || $(grep -i "an error occurred during the signature verification" /root/apt_execute.log) || $(grep -i "the following signatures couldn't be verified" /root/apt_execute.log) ]]; then
			wget https://archive.kali.org/archive-keyring.gpg -O /usr/share/keyrings/kali-archive-keyring.gpg
			apt update -y
		fi
		rm -rf /root/apt_execute.log
	fi
	apt install lsb-release -y

	# Delete mirrors from elrepo.org because it will causes dnf/yum checking updates continuously(maybe some of the server mirror lists are in the downtime?)
	[[ $(grep -wri "elrepo.org" /etc/yum.repos.d/) != "" ]] && {
		elrepoFile=$(grep -wri "elrepo.org" /etc/yum.repos.d/ | head -n 1 | cut -d':' -f 1)
		mv "$elrepoFile" "$elrepoFile.bak"
	}
	yum install redhat-lsb -y
	OsLsb=$(lsb_release -d | awk '{print$2}')

	RedHatRelease=""
	for Count in $(cat /etc/redhat-release | awk '{print$1}') $(cat /etc/system-release | awk '{print$1}') $(cat /etc/os-release | grep -w "ID=*" | awk -F '=' '{print $2}' | sed 's/\"//g') "$OsLsb"; do
		[[ -n "$Count" ]] && RedHatRelease=$(echo -e "$Count")"$RedHatRelease"
	done

	for Count in $(cat /etc/os-release | grep -w "ID=*" | awk -F '=' '{print $2}') $(cat /etc/issue | awk '{print $1}') "$OsLsb"; do
		[[ -n "$Count" ]] && DebianRelease=$(echo -e "$Count")"$DebianRelease"
	done

	AlpineRelease=""
	apk update
	for Count in $(cat /etc/os-release | grep -w "ID=*" | awk -F '=' '{print $2}') $(cat /etc/issue | awk '{print $3}' | head -n 1) $(uname -v | awk '{print $1}' | sed 's/[^a-zA-Z]//g'); do
		[[ -n "$Count" ]] && AlpineRelease=$(echo -e "$Count")"$AlpineRelease"
	done

	if [[ $(echo "$RedHatRelease" | grep -i 'centos') != "" ]]; then
		CurrentOS="CentOS"
	elif [[ $(echo "$RedHatRelease" | grep -i 'cloudlinux') != "" ]]; then
		CurrentOS="CloudLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'alma') != "" ]]; then
		CurrentOS="AlmaLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'rocky') != "" ]]; then
		CurrentOS="RockyLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'fedora') != "" ]]; then
		CurrentOS="Fedora"
	elif [[ $(echo "$RedHatRelease" | grep -i 'virtuozzo') != "" ]]; then
		CurrentOS="Vzlinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'ol\|oracle') != "" ]]; then
		CurrentOS="OracleLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'opencloud') != "" ]]; then
		CurrentOS="OpenCloudOS"
	elif [[ $(echo "$RedHatRelease" | grep -i 'alibaba\|alinux\|aliyun') != "" ]]; then
		CurrentOS="AlibabaCloudLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'amazon\|amzn') != "" ]]; then
		CurrentOS="AmazonLinux"
		amazon-linux-extras install epel -y
	elif [[ $(echo "$RedHatRelease" | grep -i 'red\|rhel') != "" ]]; then
		CurrentOS="RedHatEnterpriseLinux"
	elif [[ $(echo "$RedHatRelease" | grep -i 'anolis') != "" ]]; then
		CurrentOS="OpenAnolis"
	elif [[ $(echo "$RedHatRelease" | grep -i 'scientific') != "" ]]; then
		CurrentOS="ScientificLinux"
	elif [[ $(echo "$AlpineRelease" | grep -i 'alpine') != "" ]]; then
		CurrentOS="AlpineLinux"
	elif [[ "$IsUbuntu" ]] || [[ $(echo "$DebianRelease" | grep -i 'ubuntu') != "" ]]; then
		CurrentOS="Ubuntu"
		CurrentOSVer=$(lsb_release -r | awk '{print$2}' | cut -d'.' -f1)
	elif [[ "$IsDebian" ]] || [[ $(echo "$DebianRelease" | grep -i 'debian') != "" ]]; then
		CurrentOS="Debian"
		CurrentOSVer=$(lsb_release -r | awk '{print$2}' | cut -d'.' -f1)
	elif [[ "$IsKali" ]] || [[ $(echo "$DebianRelease" | grep -i 'kali') != "" ]]; then
		CurrentOS="Kali"
		CurrentOSVer=$(lsb_release -r | awk '{print$2}' | cut -d'.' -f1)
	else
		echo -ne "\n[${red}Error${plain}] Does't support your system!\n"
		exit 1
	fi
	# Don't support Redhat like linux OS under 6 version.
	if [[ "$CurrentOS" == "CentOS" || "$CurrentOS" == "OracleLinux" ]] && [[ "$CurrentOSVer" -le "6" ]]; then
		echo -e "Does't support your system!\n"
		exit 1
	fi

	# Remove "inetutils-ping" because it does not support the statement of "ping -4" or "ping -6".
	# "kexec-tools" is also need to be removed because in environment of official template of Debian 12 on Tencent Cloud, whether it is executing on instance of "Lighthouse" or "CVM"(Cloud Virtual Machine).
	# This component may cause the menuentry of grub which we had generated and wrote can't be booted successfully when rebooting the system.
	# "kdump-tools" is a dependence of "kexec-tools".
	if [[ "$loaderMode" == "0" ]]; then
		apt purge inetutils-ping kdump-tools kexec-tools -y
	else
		apt purge inetutils-ping -y
	fi
	# Debian like linux OS necessary components.
	apt install cpio curl dmidecode dnsutils efibootmgr fdisk file gzip iputils-ping jq net-tools openssl sudo tuned util-linux virt-what wget xz-utils -y

	# Redhat like Linux OS prefer to use dnf instead of yum because former has a higher execute efficiency.
	yum install dnf -y
	if [[ $? -eq 0 ]]; then
		# To avoid "Failed loading plugin "osmsplugin": No module named 'librepo'"
		# Reference: https://anatolinicolae.com/failed-loading-plugin-osmsplugin-no-module-named-librepo/
		[[ "$CurrentOS" == "CentOS" && "$CurrentOSVer" == "8" ]] && dnf install python3-librepo -y
		# Redhat like linux OS necessary components.
		dnf install epel-release -y
		dnf install bind-utils cpio curl dmidecode dnsutils efibootmgr file gzip jq net-tools openssl redhat-lsb syslinux tuned util-linux virt-what wget xz --skip-broken -y
	else
		yum install dnf -y >/root/yum_execute.log 2>&1
		# In some versions of CentOS 8 which are not subsumed into CentOS-stream are end of supporting by CentOS official, so the source is failure.
		# We need to change the source from http://mirror.centos.org to http://vault.centos.org to make repository is still available.
		# Reference: https://techglimpse.com/solve-failed-synchronize-cache-repo-appstream/
		#            https://qiita.com/yamada-hakase/items/cb1b6124e11ca65e2a2b
		if [[ $(grep -i "failed to\|no urls in mirrorlist" /root/yum_execute.log) ]]; then
			if [[ "$CurrentOS" == "CentOS" ]]; then
				cd /etc/yum.repos.d/
				sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-*
				baseRepo=$(ls /etc/yum.repos.d/ | grep -i "base\|cr" | head -n 1)
				currentRedhatMirror=$(sed -n '/^#baseurl=\|^baseurl=/'p /etc/yum.repos.d/$baseRepo | head -n 1 | awk -F '=' '{print $2}' | sed -e 's|^[^/]*//||' -e 's|/.*$||')
				sed -ri 's/#baseurl/baseurl/g' /etc/yum.repos.d/CentOS-*
				sed -ri 's/'$currentRedhatMirror'/vault.centos.org/g' /etc/yum.repos.d/CentOS-*
				[[ "$CurrentOSVer" == "8" ]] && dnf install python3-librepo -y
			fi
			yum install dnf -y
			# Run dnf update and install components.
			# In official template of AlmaLinux 9 of Linode, "tuned" must be installed otherwise "grub2-mkconfig" can't work formally.
			# Reference: https://phanes.silogroup.org/fips-disa-stig-hardening-on-centos9/
			dnf install epel-release -y
			dnf install bind-utils cpio curl dmidecode dnsutils efibootmgr file gzip jq net-tools openssl redhat-lsb sudo syslinux tuned util-linux virt-what wget xz --skip-broken -y
			# Oracle Linux 7 doesn't support DNF.
		elif [[ $(grep -i "no package" /root/yum_execute.log) ]]; then
			yum install epel-release -y
			yum install bind-utils cpio curl dmidecode dnsutils efibootmgr file gzip jq net-tools openssl redhat-lsb sudo syslinux tuned util-linux virt-what wget xz --skip-broken -y
		fi
		rm -rf /root/yum_execute.log
	fi

	# Alpine Linux necessary components and configurations.
	[[ "$CurrentOS" == "AlpineLinux" ]] && {
		# Get current version number of Alpine Linux
		CurrentAlpineVer=$(cut -d. -f1,2 </etc/alpine-release)
		# Try to remove comments of any valid mirror.
		sed -i 's/#//' /etc/apk/repositories
		# Add community mirror.
		[[ ! $(grep -i "community" /etc/apk/repositories) ]] && sed -i '$a\http://dl-cdn.alpinelinux.org/alpine/v'${CurrentAlpineVer}'/community' /etc/apk/repositories
		# Add testing mirror.
		# [[ ! `grep -i "testing" /etc/apk/repositories` ]] && sed -i '$a\http://ftp.udx.icscoe.jp/Linux/alpine/edge/testing' /etc/apk/repositories
		# Alpine Linux use "apk" as package management.
		apk update
		apk add bash bind-tools coreutils cpio curl dmidecode efibootmgr file gawk grep gzip jq lsblk net-tools openssl sed shadow sudo tzdata util-linux virt-what wget xz
		# Use bash to replace ash.
		sed -i 's/root:\/bin\/ash/root:\/bin\/bash/g' /etc/passwd
	}
}

function checkVER() {
	# Get architecture of current os automatically
	ArchName=$(uname -m)
	[[ -z "$ArchName" ]] && ArchName=$(echo $(hostnamectl status | grep "Architecture" | cut -d':' -f 2))
	case $ArchName in arm64) VER="arm64" ;; aarch64) VER="aarch64" ;; x86 | i386 | i686) VER="i386" ;; x86_64) VER="x86_64" ;; x86-64) VER="x86-64" ;; amd64) VER="amd64" ;; *) VER="" ;; esac
	# Exchange architecture name
	if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'ubuntu' ]] || [[ "$linux_relese" == 'kali' ]]; then
		# In debian 12, the result of "uname -m" is "x86_64";
		# the result of "echo `hostnamectl status | grep "Architecture" | cut -d':' -f 2`" is "x86-64"
		if [[ "$VER" == "x86_64" ]] || [[ "$VER" == "x86-64" ]]; then
			VER="amd64"
		elif [[ "$VER" == "aarch64" ]]; then
			VER="arm64"
		fi
	elif [[ "$linux_relese" == 'alpinelinux' ]] || [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
		if [[ "$VER" == "amd64" ]] || [[ "$VER" == "x86-64" ]]; then
			VER="x86_64"
		elif [[ "$VER" == "arm64" ]]; then
			VER="aarch64"
		fi
	fi

	# Check and exchange input architecture name
	tmpVER="$(echo "$tmpVER" | sed -r 's/(.*)/\L\1/')"
	if [[ -n "$tmpVER" ]]; then
		case "$tmpVER" in
		i386 | i686 | x86 | 32)
			VER="i386"
			;;
		amd64 | x86_64 | x64 | 64)
			[[ "$linux_relese" == 'alpinelinux' ]] || [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]] && VER='x86_64' || VER='amd64'
			;;
		aarch64 | arm64 | arm)
			[[ "$linux_relese" == 'alpinelinux' ]] || [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]] && VER='aarch64' || VER='arm64'
			;;
		*)
			VER=''
			;;
		esac
	fi

	[[ ! -n "$VER" ]] && {
		echo -ne "\n[${red}Error${plain}] Unknown architecture.\n"
		bash $0 error
		exit 1
	}
}

function checkDIST() {
	if [[ "$Relese" == 'Debian' ]]; then
		SpikCheckDIST='0'
		DIST="${tmpDIST,,}"
		case "$DIST" in
			7|7.*|wheezy) DIST=wheezy; DebianDistNum=7 ;;
			8|8.*|jessie) DIST=jessie; DebianDistNum=8 ;;
			9|9.*|stretch) DIST=stretch; DebianDistNum=9 ;;
			10|10.*|buster) DIST=buster; DebianDistNum=10 ;;
			11|11.*|bullseye) DIST=bullseye; DebianDistNum=11 ;;
			12|12.*|bookworm) DIST=bookworm; DebianDistNum=12 ;;
			13|13.*|trixie) DIST=trixie; DebianDistNum=13 ;;
			14|14.*|forky) DIST=forky; DebianDistNum=14 ;;
			*) DebianDistNum=0 ;;
		esac
		LinuxMirror=$(selectMirror "$Relese" "$DIST" "$VER" "$tmpMirror")
	fi
	if [[ "$Relese" == 'Kali' ]]; then
		SpikCheckDIST='0'
		DIST="${tmpDIST,,}"
		[[ ! "$DIST" =~ "kali-" ]] && DIST="kali-""$DIST"
		# Kali Linux releases reference: https://www.kali.org/releases/
		LinuxMirror=$(selectMirror "$Relese" "$DIST" "$VER" "$tmpMirror")
	fi
	if [[ "$Relese" == 'AlpineLinux' ]]; then
		SpikCheckDIST='0'
		DIST="${tmpDIST,,}"
		if [[ "$DIST" =~ ^v?([0-9]+)\.([0-9]+)(\.[0-9]+)?$ ]]; then
			DIST="v${BASH_REMATCH[1]}.${BASH_REMATCH[2]}"
		elif [[ "$DIST" != edge ]]; then
			echo "Invalid Alpine branch: $DIST" >&2
			exit 1
		fi
		# Recommend "edge" version of Alpine Linux to make sure to keep always updating.
		AlpineVer1=$(echo "$DIST" | sed 's/[a-z][A-Z]*//g' | cut -d"." -f 1)
		AlpineVer2=$(echo "$DIST" | sed 's/[a-z][A-Z]*//g' | cut -d"." -f 2)
		if [[ "$AlpineVer1" -lt "3" || "$AlpineVer2" -le "15" ]] && [[ "$DIST" != "edge" ]]; then
			echo -ne "\n[${red}Warning${plain}] $Relese $DIST is not supported!\n"
			exit 1
		fi
		# Alpine Linux releases reference: https://alpinelinux.org/releases/
		[[ "$DIST" != "edge" && ! "$DIST" =~ "v" ]] && DIST="v""$DIST"
		if [[ "$setCloudKernel" == "" ]]; then
			[[ -n "$virtWhat" ]] && virtualizationStatus='1' || virtualizationStatus='0'
		elif [[ "$setCloudKernel" == "1" ]]; then
			virtualizationStatus='1'
		fi
		# Virtual linux kernel of "vmlinuz-virt" of Alpine is unable to probe modules of IPv6 at the beginning so that "modloop" can't be downloaded and loaded!
		if [[ "$virtualizationStatus" == "1" && "$IPStackType" != "IPv6Stack" ]]; then
			InitrdName="initramfs-virt"
			VmLinuzName="vmlinuz-virt"
			ModLoopName="modloop-virt"
		else
			InitrdName="initramfs-lts"
			VmLinuzName="vmlinuz-lts"
			ModLoopName="modloop-lts"
		fi
		LinuxMirror=$(selectMirror "$Relese" "$DIST" "$VER" "$tmpMirror")
	fi
	if [[ "$Relese" == 'CentOS' ]] || [[ "$Relese" == 'RockyLinux' ]] || [[ "$Relese" == 'AlmaLinux' ]] || [[ "$Relese" == 'Fedora' ]]; then
		SpikCheckDIST='1'
		DISTCheck="$(echo "$tmpDIST" | grep -o '[\.0-9]\{1,\}' | head -n1)"
		RedHatSeries=$(echo "$tmpDIST" | cut -d"." -f 1 | cut -d"-" -f 1)
		# CentOS and CentOS stream releases history:
		# https://endoflife.date/centos
		# https://endoflife.date/centos-stream
		if [[ "$linux_relese" == 'centos' ]]; then
			[[ "$RedHatSeries" =~ [0-9]{${#1}} ]] && {
				if [[ "$RedHatSeries" == "6" ]]; then
					DISTCheck="6.10"
					echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck is not supported!\n"
					exit 1
				elif [[ "$RedHatSeries" == "7" ]]; then
					DISTCheck="7.9.2009"
				elif [[ "$RedHatSeries" -ge "8" ]] && [[ ! "$RedHatSeries" =~ "-stream" ]]; then
					DISTCheck="$RedHatSeries""-stream"
				elif [[ "$RedHatSeries" -le "5" ]]; then
					echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck is not supported!\n"
				else
					echo -ne "\n[${red}Error${plain}] Invaild $DIST! version!\n"
				fi
			}
			LinuxMirror=$(selectMirror "$Relese" "$DISTCheck" "$VER" "$tmpMirror")
			DIST="$DISTCheck"
		fi
		if [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
			[[ "$RedHatSeries" =~ [0-9]{${#1}} ]] && {
				# RockyLinux releases history:
				# https://wiki.rockylinux.org/rocky/version/
				# AlmaLinux releases history:
				# https://wiki.almalinux.org/release-notes/
				if [[ "$linux_relese" == 'rockylinux' || "$linux_relese" == 'almalinux' ]] && [[ "$RedHatSeries" -le "7" ]]; then
					echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck is not supported!\n"
					exit 1
					# Fedora releases history:
					# https://fedorapeople.org/groups/schedule/
				elif [[ "$linux_relese" == 'fedora' ]] && [[ "$RedHatSeries" -le "37" ]]; then
					echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck is not supported!\n"
					exit 1
				fi
			}
			LinuxMirror=$(selectMirror "$Relese" "$DISTCheck" "$VER" "$tmpMirror")
			DIST="$DISTCheck"
		fi
		[[ -z "$DIST" ]] && {
			echo -ne "\nThe dists version not found in this mirror, Please check it! \n\n"
			bash $0 error
			exit 1
		}
		if [[ "$linux_relese" == 'centos' ]] && [[ "$RedHatSeries" -le "7" ]]; then
			wget --no-check-certificate -qO- "$LinuxMirror/$DIST/os/$VER/.treeinfo" | grep -q 'general'
			[[ $? != '0' ]] && {
				echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck was not found in this mirror, Please change mirror try again!\n"
				exit 1
			}
		elif [[ "$linux_relese" == 'centos' && "$RedHatSeries" -ge "8" ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]]; then
			wget --no-check-certificate -qO- "$LinuxMirror/$DIST/BaseOS/$VER/os/media.repo" | grep -q 'mediaid'
			[[ $? != '0' ]] && {
				echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck was not found in this mirror, Please change mirror try again!\n"
				exit 1
			}
		elif [[ "$linux_relese" == 'fedora' ]]; then
			wget --no-check-certificate -qO- "$LinuxMirror/releases/$DIST/Server/$VER/os/media.repo" | grep -q 'mediaid'
			[[ $? != '0' ]] && {
				echo -ne "\n[${red}Warning${plain}] $Relese $DISTCheck was not found in this mirror, Please change mirror try again!\n"
				exit 1
			}
		fi
	fi
}

# $1 is "$ipAddr", $2 is "$ip6Addr"
# "1.1.1.1" of CloudFlare was banned in mainland of China, "1.0.0.3" will meet the same death soon later, maybe.
function checkIpv4OrIpv6() {
	for ((w = 1; w <= 2; w++)); do
		IPv4DNSLookup=$(timeout 0.3s dig -4 TXT +short o-o.myaddr.l.google.com @ns3.google.com | sed 's/\"//g')
		[[ "$IPv4DNSLookup" == "" ]] && IPv4DNSLookup=$(timeout 0.3s dig -4 TXT CH +short whoami.cloudflare @1.0.0.3 | sed 's/\"//g')
		[[ "$IPv4DNSLookup" != "" ]] && break
	done
	for ((x = 1; x <= 2; x++)); do
		IPv6DNSLookup=$(timeout 0.3s dig -6 TXT +short o-o.myaddr.l.google.com @ns3.google.com | sed 's/\"//g')
		[[ "$IPv6DNSLookup" == "" ]] && IPv6DNSLookup=$(timeout 0.3s dig -6 TXT CH +short whoami.cloudflare @2606:4700:4700::1003 | sed 's/\"//g')
		[[ "$IPv6DNSLookup" != "" ]] && break
	done
	for y in "$3" "$4" "$5" "$6"; do
		IPv4PingDNS=$(timeout 0.3s ping -4 -c 1 "$y" | grep "rtt\|round-trip" | cut -d'/' -f5 | awk -F'.' '{print $NF}' | sed -E '/^[0-9]\+\(\.[0-9]\+\)\?$/p')"$IPv4PingDNS"
		[[ "$IPv4PingDNS" != "" ]] && break
	done
	for z in "$7" "$8" "$9" "${10}"; do
		IPv6PingDNS=$(timeout 0.3s ping -6 -c 1 "$z" | grep "rtt\|round-trip" | cut -d'/' -f5 | awk -F'.' '{print $NF}' | sed -E '/^[0-9]\+\(\.[0-9]\+\)\?$/p')"$IPv6PingDNS"
		[[ "$IPv6PingDNS" != "" ]] && break
	done

	# Use ping -4/-6 to replace dig -4/-6 because some IPv4 network will callback IPv6 address from DNS even if we use "dig -4" to get DNS result.
	[[ "$IPv4PingDNS" =~ ^[0-9] && "$IPv6PingDNS" =~ ^[0-9] ]] && IPStackType="BiStack"
	[[ "$IPv4PingDNS" =~ ^[0-9] && ! "$IPv6PingDNS" =~ ^[0-9] ]] && IPStackType="IPv4Stack"
	[[ ! "$IPv4PingDNS" =~ ^[0-9] && "$IPv6PingDNS" =~ ^[0-9] ]] && IPStackType="IPv6Stack"
	[[ -n "$1" || -n "$2" ]] && {
		if [[ -n "$1" && -z "$2" ]]; then
			for ipCheck in "$1" "$ipGate"; do
				verifyIPv4FormatLawfulness "$ipCheck"
			done
		elif [[ -n "$1" && -n "$2" ]]; then
			for ipCheck in "$1" "$ipGate"; do
				verifyIPv4FormatLawfulness "$ipCheck"
			done
			for ipCheck in "$2" "$ip6Gate"; do
				verifyIPv6FormatLawfulness "$ipCheck"
			done
			IPStackType="BiStack"
		elif [[ -z "$1" && -n "$2" ]]; then
			for ipCheck in "$2" "$ip6Gate"; do
				verifyIPv6FormatLawfulness "$ipCheck"
			done
		fi
	}

	[[ $(echo "$setIpStack" | grep -i "bi\|bistack\|dual\|two") ]] && IPStackType="BiStack"
	[[ $(echo "$setIpStack" | grep -i "4\|i4\|ip4\|ipv4") ]] && IPStackType="IPv4Stack"
	[[ $(echo "$setIpStack" | grep -i "6\|i6\|ip6\|ipv6") ]] && IPStackType="IPv6Stack"

	# [[ "$IPStackType" == "IPv4Stack" ]] && setIPv6="0" || setIPv6="1"
	[[ "$tmpSetIPv6" == "0" ]] && setIPv6="0" || setIPv6="1"
}

function verifyIPv4FormatLawfulness() {
	[[ -n "$1" ]] && IP_Check="$1"
	if expr "$IP_Check" : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >/dev/null; then
		for i in 1 2 3 4; do
			if [ $(echo "$IP_Check" | cut -d. -f$i) -gt 255 ]; then
				echo "fail ($IP_Check)"
				exit 1
			fi
		done
		IP_Check="isIPv4"
	fi
	[[ "$IP_Check" != "isIPv4" ]] && {
		echo -ne "\n[${red}Error${plain}] Invalid inputted IPv4 format!\n"
		exit 1
	}
}

function verifyIPv6FormatLawfulness() {
	[[ -n "$1" ]] && IPv6_Check="$1"
	# If the last two strings of IPv6 is "::", we should replace ":" to "0" for the last string to make sure it's a valid IPv6(can't end with ":").
	[[ "${IPv6_Check: -1}" == ":" ]] && IPv6_Check=$(echo "$IPv6_Check" | sed 's/.$/0/')
	# If the first two strings of IPv6 is "::", we should replace ":" to "0" for the first string to make sure it's a valid IPv6(can't start with ":").
	[[ "${IPv6_Check:0:1}" == ":" ]] && IPv6_Check=$(echo "$IPv6_Check" | sed 's/^./0/')
	# Add ":" in the last of the IPv6 address for cut all items infront of the ":" by split by symbol ":".
	IP6_Check_Temp="$IPv6_Check"":"
	# Total numbers of the hex blocks in IPv6 address includes with empty value(abbreviation of "0000").
	IP6_Hex_Num=$(echo "$IP6_Check_Temp" | tr -cd ":" | wc -c)
	# Default number of empty values of the hex block is "0".
	IP6_Hex_Abbr="0"
	# The first filter plays a role of:
	# 1. check if 0-9 or a-z and ":" in original IPv6;
	# 2. the longest number of ":" in IPv6 is "7", because of variable "IP6_Check_Temp" one more ":" has been add,
	# so the total number of ":" in variable "IP6_Check_Temp" should be less or equal "8".
	if [[ $(echo "$IPv6_Check" | grep -i '[[:xdigit:]]' | grep ':') ]] && [[ "$IP6_Hex_Num" -le "8" ]]; then
		# IPv6 address doesn't allow two "::" existed, the number of ":" should not above 7.
		# If number of ":" is less than 6, at least one "::" is required.
		# IPv6 can't end with "hex_number:"
		[[ $(echo "$1" | grep -o ":::" | wc -l) -gt "0" ]] || [[ $(echo "$1" | grep -o "::" | wc -l) -gt "1" || $(echo "$1" | grep -o ":" | wc -l) -gt "7" ]] || [[ "$IP6_Hex_Num" -le "7" && $(echo "$1" | grep -o "::" | wc -l) -lt "1" ]] || [[ "${1: -2}" != "::" && "${1: -1}" == ":" ]] && {
			echo -ne "\n[${red}Error${plain}] Invalid inputted IPv6 format!\n"
			exit 1
		}
		# Total cycles of the check(sequence of the current hex block).
		for ((i = 1; i <= "$IP6_Hex_Num"; i++)); do
			# Every IPv6 hex block of current cycle.
			IP6_Hex=$(echo "$IP6_Check_Temp" | cut -d: -f$i)
			# Count "::" abbreviations for this IPv6.
			[[ "$IP6_Hex" == "" ]] && IP6_Hex_Abbr=$(expr $IP6_Hex_Abbr + 1)
			# String number of letters or numbers in one block should less or equal "4".
			if [[ $(echo "$IP6_Hex" | wc -m) -le "5" ]]; then
				# The second filter plays a reversion role of the following to exclude an effective IPv6 hex block:
				# 1. Except 0-9 and a-f;
				# 2. Abbreviation of hex block should be appeared less than or equal one time in principle.
				[[ $(echo "$IP6_Hex" | grep -iE '[^0-9a-f]') || "$IP6_Hex_Abbr" -gt "1" ]] && {
					echo -ne "\n[${red}Error${plain}] Invalid inputted IPv6 format!\n"
					exit 1
				}
			else
				echo -ne "\n[${red}Error${plain}] Invalid inputted IPv6 format!\n"
				exit 1
			fi
		done
		IP6_Check="isIPv6"
	fi
	[[ "$IP6_Check" != "isIPv6" ]] && {
		echo -ne "\n[${red}Error${plain}] Invalid inputted IPv6 format!\n"
		exit 1
	}
}

# $1 is for IPv4s, $2 is for IPv6s, '1' is private to each stack.
function checkIfIpv4AndIpv6IsLocalOrPublic() {
	ipv4LocalOrPublicStatus=''
	ipv6LocalOrPublicStatus=''
	ip4CertFirst=''
	ip4CertSecond=''
	ip4CertThird=''
	ip6CertAddrWhole=''
	ip6CertAddrFirst=''
	[[ -n "$1" ]] && {
		ip4CertFirst=$(echo $1 | cut -d'.' -f1)
		ip4CertSecond=$(echo $1 | cut -d'.' -f2)
		ip4CertThird=$(echo $1 | cut -d'.' -f3)
		[[ "$ip4CertFirst" == "169" && "$ip4CertSecond" == "254" ]] || [[ "$ip4CertFirst" == "172" && "$ip4CertSecond" -ge "16" && "$ip4CertSecond" -le "31" ]] || [[ "$ip4CertFirst" == "192" && "$ip4CertSecond" == "168" ]] || [[ "$ip4CertFirst" == "100" && "$ip4CertSecond" -ge "64" && "$ip4CertSecond" -le "127" ]] || [[ "$ip4CertFirst" == "10" && "$ip4CertSecond" -ge "0" && "$ip4CertSecond" -le "255" ]] || [[ "$ip4CertFirst" == "127" && "$ip4CertSecond" -ge "0" && "$ip4CertSecond" -le "255" ]] || [[ "$ip4CertFirst" == "198" && "$ip4CertSecond" -ge "18" && "$ip4CertSecond" -le "19" ]] || [[ "$ip4CertFirst" == "192" && "$ip4CertSecond" == "0" && "$ip4CertThird" == "0" || "$ip4CertThird" == "2" ]] || [[ "$ip4CertFirst" == "198" && "$ip4CertSecond" == "51" && "$ip4CertThird" == "100" ]] || [[ "$ip4CertFirst" == "203" && "$ip4CertSecond" == "0" && "$ip4CertThird" == "113" ]] && {
			ipv4LocalOrPublicStatus='1'
		}
	}
	[[ -n "$2" ]] && {
		ip6CertAddrWhole=$(ultimateFormatOfIpv6 "$2")
		ip6CertAddrFirst=$(echo $ip6CertAddrWhole | sed 's/\(.\{4\}\).*/\1/' | sed 's/[a-z]/\u&/g')
		[[ "$((16#$ip6CertAddrFirst))" -ge "$((16#FE80))" && "$((16#$ip6CertAddrFirst))" -le "$((16#FEBF))" ]] || [[ "$((16#$ip6CertAddrFirst))" -ge "$((16#FC00))" && "$((16#$ip6CertAddrFirst))" -le "$((16#FDFF))" ]] && {
			ipv6LocalOrPublicStatus='1'
		}
	}
}

# Some "BiStack" types are accomplished by Warp which provided by CloudFlare, so we need to distinguish whether IPv4 or IPv6 stack is enabled by Warp then exclude it.
# $1 is "warp*.conf", maybe "warp.conf" or "warp-profile.conf"; $2 is "wgcf*.conf", maybe "wgcf.conf" or "wgcf-profile.conf"; $3 is "wg[0-9]", maybe "wg0.conf" or etc.
# $4/$5/$6 are "warp*/wgcf*/wg[0-9]", $7/$8 are "PrivateKey/PublicKey".
function checkWarp() {
	warpConfFiles=$(find / -maxdepth 6 -name "$1" -print -or -name "$2" -print -or -name "$3" -print)
	sysctlWarpProcess=$(systemctl 2>&1 | grep -i "$4\|$5\|$6" | wc -l)
	rcWarpProcess=$(rc-status 2>&1 | grep -i "$4\|$5\|$6" | wc -l)
	[[ "$IPStackType" == "BiStack" ]] && {
		[[ -n "$warpConfFiles" ]] && {
			for warpConfFile in $(find / -maxdepth 6 -name "$1" -print -or -name "$2" -print -or -name "$3" -print); do
				if [[ $(grep -ic "$7" "$warpConfFile") -ge "1" || $(grep -ic "$8" "$warpConfFile") -ge "1" ]]; then
					warpStatic="1"
					break
				fi
			done
		}
		[[ "$sysctlWarpProcess" -gt "0" || "$rcWarpProcess" -gt "0" ]] && warpStatic="1"
	}
	[[ "$warpStatic" == "1" ]] && {
		[[ -z "$ipGate" ]] && IPStackType="IPv6Stack"
		[[ -z "$ip6Gate" ]] && IPStackType="IPv4Stack"
	}
}

# Examples:
# input:    ::
# output:   0:0:0:0:0:0:0:0
# input:    2620:119:35::c4
# output:   2620:119:35:0:0:0:0:c4
function fillAbbrOfIpv6() {
	inputIpv6="$1"
	# Static of how many delimiters of ":" are in one ipv6 address, only one abbreviation of "::" is allowed in one IPv6 address in principle.
	delimiterNum=$(echo $inputIpv6 | awk '{print gsub(/:/, "")}')
	replaceStr=""
	# A standard of IPv6 should have 7 colons, the number "7" minus total numbers of colons in an abbreviated IPv6 address and add "0" after every ":" can help us to fulfill the whole IPv6 address.
	for ((i = 0; i <= $((7 - $delimiterNum)); i++)); do
		replaceStr="$replaceStr"":0"
	done
	# Must add one ":" after the last of expanded "0" to separate with the following IPv6 block which is not been abbreviated.
	replaceStr="$replaceStr"":"
	# Replace abbreviated IPv6 address "::" to expanded IPv6 address($replaceStr).
	ipv6Expanded=${inputIpv6/::/$replaceStr}
	# If the last two strings of abbreviated IPv6 is "::", we should add a "0" for the last ":" to pledge the validation of this IPv6(can't end with ":").
	[[ "$ipv6Expanded" == *: ]] && ipv6Expanded="$ipv6Expanded""0"
	# If the first two strings of abbreviated IPv6 is "::", we should add a "0" for the first ":" to pledge the validation of this IPv6(can't begin with ":").
	[[ "$ipv6Expanded" == :* ]] && ipv6Expanded="0""$ipv6Expanded"
	# Return IPv6 which is filled with one "0" in every abbreviated block.
	echo "$ipv6Expanded"
}

# Examples:
# input:    0:0:0:0:0:0:0:0
# output:   0000:0000:0000:0000:0000:0000:0000:0000
# input:    2620:119:35:0:0:0:0:c4
# output:   2620:0119:0035:0000:0000:0000:0000:00c4
function ultimateFormatOfIpv6() {
	abbrExpandedOfIpv6=$(fillAbbrOfIpv6 "$1")
	# To make a new array names "$ipv6Hex" to storage every hex block like "2620" "119e" of IPv6, this array should have 8 indices.
	ipv6Hex=(${abbrExpandedOfIpv6//:/ })
	for ((j = 0; j < 8; j++)); do
		# Static number of strings in every hex block of IPv6.
		length="${#ipv6Hex[j]}"
		# Use decrement cycle to count how many zeroes need to be fulfilled because there are most 4 strings in one hex block in theory.
		for ((k = 4; k > $length; k--)); do
			# Zeroes which must be added on the head if number of digits of a hexadecimal number in one hex block is less than 4.
			ipv6Hex[j]="0${ipv6Hex[j]}"
		done
	done
	# Return all elements of array of "$ipv6Hex" which is filled with 4 digits in every hexadecimal block and use colon to stitch with hexes instead of space to achieve the recovery of an abbreviated IPv6 address.
	echo ${ipv6Hex[@]} | sed 's/ /\:/g'
}

function getIPv6Address() {
	# Differences from scope link, scope host and scope global of IPv6, reference: https://qiita.com/_dakc_/items/4eefa443306860bdcfde
	allI6Addrs=$(ip -6 -o addr show dev "$interface6" scope global | awk '
		$3 == "inet6" && !/(^|[[:space:]])(tentative|dadfailed)([[:space:]]|$)/ {
			if (/(^|[[:space:]])temporary([[:space:]]|$)/) {if (temporary=="") temporary=$4}
			else {print $4; stable=1}
		}
		END {if (!stable && temporary!="") print temporary}')
	i6Addr=$(printf '%s\n' "$allI6Addrs" | head -n 1)
	i6AddrNum=$(printf '%s\n' "$allI6Addrs" | awk 'NF {n++} END {print n+0}')
	if [[ "$Network6Config" == isDHCP && "$i6AddrNum" -gt 1 ]]; then
		i6AddrNum=1
	fi
	collectAllIpv6Addresses "$i6AddrNum"
	ip6Addr=$(echo ${i6Addr} | cut -d'/' -f1)
	ip6Mask=$(echo ${i6Addr} | cut -d'/' -f2)
	ip6Gate=$(ip -6 route show default | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -w "$interface6" | grep -w "via" | grep "dev" | head -n 1 | awk -F " " '{for (i=3;i<=NF;i++)printf("%s ", $i);print ""}' | awk '{print$1}')
	# Get real IPv6 subnet of current System
	actualIp6Prefix=$(ip -6 route show | grep -iv "warp\|wgcf\|wg[0-9]\|docker[0-9]" | grep -w "$interface6" | grep -v "default" | grep -v "multicast" | grep -P '../[0-9]{1,3}' | head -n 1 | awk '{print $1}' | awk -F '/' '{print $2}')
	[[ -z "$actualIp6Prefix" || "$i6AddrNum" -ge "2" ]] && actualIp6Prefix="$ip6Mask"
	transferIPv6AddressFormat "$ip6Addr" "$ip6Gate"
}

# $1 is "$ip6Addr", $2 is "$ip6Gate".
function transferIPv6AddressFormat() {
	# Some Bi-Stack server has a public IPv4 address with a private IPv4 gateway and has a dhcp configuration for IPv6 stack,
	# so we need to tell Debian installer IPv6 static configurations to config IPv6 network first by force.
	[[ "$BiStackPreferIpv6Status" == "1" && "$tmpDHCP" != dhcp ]] && Network6Config="isStatic"
	# In some original template OS of cloud provider like Akile.io etc,
	# if prefix of IPv6 mask is 128 in static network configuration, it means there is only one IPv6(current server itself) in the network.
	# The following is the sample:
	#
	# auto eth0
	#   iface eth0 inet6 static
	#     address 2603:c020:8:a19b::ffff:e6da
	#     gateway 2603:c020:8:a19b::ffff
	#     netmask 128
	#     dns-nameservers 2001:4860:4860::8888
	#
	# In this condition, if IPv6 gateway has a different address with IPv6 address, the Debian installer couldn't find the correct gateway.
	# The installation will fail in the end. The reason is mostly the upstream wrongly configurated the current network of this system.
	# So we try to revise this value for 8 levels to expand the range of the IPv6 network and help installer to find the correct gateway.
	# DHCP IPv6 network(even IPv6 netmask is "128") may not be effected by this situation.
	# The result of function ' ipv6SubnetCalc "$ip6Mask" ' is "$ip6Subnet"
	# The following consulted calculations are calculated by Vultr IPv6 subnet calculator and IPv6 subnet range calculator which is provided by iP Jisuanqi.
	# Reference: https://www.vultr.com/resources/subnet-calculator-ipv6/
	#            https://ipjisuanqi.com/ipv6.html
	[[ "$Network6Config" == "isStatic" ]] && {
		# IPv6 expansion algorithm code reference: https://blog.caoyu.info/expand-ipv6-by-shell.html
		ip6AddrWhole=$(ultimateFormatOfIpv6 "$1")
		ip6GateWhole=$(ultimateFormatOfIpv6 "$2")
		tmpIp6AddrFirst=$(echo $ip6AddrWhole | sed 's/\(.\{4\}\).*/\1/' | sed 's/[a-z]/\u&/g')
		tmpIp6GateFirst=$(echo $ip6GateWhole | sed 's/\(.\{4\}\).*/\1/' | sed 's/[a-z]/\u&/g')
		if [[ "$tmpIp6AddrFirst" != "$tmpIp6GateFirst" ]]; then
			# If some brave guys set --network "static" by force, IPv6 address, mask and gateway of IPv6 DHCP configurations like Oracle Cloud etc. are:
			# a public IPv6 address, a "128" mask, a local IPv6 gateway(starts with "fe80" mostly, like "fe80::200:f1e9:dec3:4ab").
			# The value of mask must be set as "128", not "1" which determined by first condition of above because the local IPv6 address is unique in its' network
			# and plays the role of IPv6 network discovery and identical authentication to ensure that authenticated device is certificated by upstream.
			# Explanation of using local IPv6 address as gateway quoted from Scott Hogg:
			#
			# Link-local IPv6 addresses are on every interface of every IPv6-enabled host and router. They are essential for LAN-based Neighbor Discovery communication.
			# After the host has gone through the Duplicate Address Detection (DAD) process ensuring that its link-local address (and associated IID) is unique on the LAN segment,
			# it then proceeds to sending an ICMPv6 Router Solicitation (RS) message sourced from that address.
			#
			# There are total three IPv6 address ranges divided into local address: fe80::/10, fec0::/10, fc00::/7.
			# "fe80::/10" is similar with "169.254.0.0/16" of IPv4 of February, 2006 according to RFC 4291, ranges from fe80:0000:0000:0000:0000:0000:0000:0000 to febf:ffff:ffff:ffff:ffff:ffff:ffff:ffff.
			# "fec0::/10" is similar with "192.168.0.0/16" of IPv4 which was deprecated and returned to public IPv6 address again of September, 2004 according to RFC 3879.
			# The function of "fec0::/10" was replaced by "fc00::/7" of October, 2005 according to RFC 4193, ranges from fc00:0000:0000:0000:0000:0000:0000:0000 to fdff:ffff:ffff:ffff:ffff:ffff:ffff:ffff.
			# So we need to calculate ranges of "fe80::/10" and "fc00::/7", if IPv6 address is public and IPv6 gateway belongs to local IPv6 address.
			# English strings in hexadecimal must be converted as capital alphabets that comparison operations can be processed by shell.
			# Reference: https://blogs.infoblox.com/ipv6-coe/fe80-1-is-a-perfectly-valid-ipv6-default-gateway-address/ chapter: Link-Local Address as Default Gateway
			#            https://www.wdic.org/w/WDIC/IPv6%E3%82%A2%E3%83%89%E3%83%AC%E3%82%B9 chapter: アドレスの種類(Types of address) → エニキャストアドレス(Anycast address)
			#            https://www.wdic.org/w/WDIC/IPv6%E3%82%A2%E3%83%89%E3%83%AC%E3%82%B9 chapter: サイトローカルアドレス(Site local address)
			#            https://www.wdic.org/w/WDIC/%E3%83%A6%E3%83%8B%E3%83%BC%E3%82%AF%E3%83%AD%E3%83%BC%E3%82%AB%E3%83%AB%E3%83%A6%E3%83%8B%E3%82%AD%E3%83%A3%E3%82%B9%E3%83%88%E3%82%A2%E3%83%89%E3%83%AC%E3%82%B9
			#            https://www.ipentec.com/document/network-format-ipv6-local-adddress chapter: IPv6のリンクローカルアドレス(Link local address of IPv6)
			#            https://www.rfc-editor.org/rfc/rfc4291.html#section-2.4 chapter: 2.4. Address Type Identification
			checkIfIpv4AndIpv6IsLocalOrPublic "" "$2"
			if [[ "$ipv6LocalOrPublicStatus" == '1' ]]; then
				tmpIp6Mask="64"
				# Installer of Debian 11 and former doesn't support irregular IPv6 configs.
				[[ "$linux_relese" == 'debian' && -n $(echo $tmpDIST | grep -o "[0-9]") && "$tmpDIST" -le "11" && "$IPStackType" == "IPv6Stack" && "$Network6Config" == "isStatic" ]] && BurnIrregularIpv6Status='1'
			else
				# If the IPv6 and IPv6 gateway are not in the same IPv6 A class, the prefix of netmask should be "1",
				# transfer to whole IPv6 subnet address is 8000:0000:0000:0000:0000:0000:0000:0000.
				# The range of 2603:c020:8:a19b::ffff:e6da/1 is 0000:0000:0000:0000:0000:0000:0000:0000 - 7fff:ffff:ffff:ffff:ffff:ffff:ffff:ffff, the gateway 2603:c020:0008:a19b:0000:0000:0000:ffff can be included.
				tmpIp6Mask="1"
			fi
		else
			ipv6SubnetCertificate "$ip6AddrWhole" "$ip6GateWhole"
		fi
		# Too narrow of IPv6 prefix may cause some unpredictable risks.
		[[ "$tmpIp6Mask" -le "16" ]] && {
			[[ "$BiStackPreferIpv6Status" == "1" ]] || [[ "$linux_relese" == 'debian' || "$linux_relese" == 'kali' && "$IPStackType" == "IPv6Stack" && "$Network6Config" == "isStatic" ]] && BurnIrregularIpv6Status='1'
		}
		ip6Mask="$tmpIp6Mask"
		# Because of function "ipv6SubnetCalc" includes self-increment,
		# so we need to confirm the goal of IPv6 prefix and make function to operate only one time in the last to save performance and avoid all
		# gears of IPv6 prefix which meets well with the conditions of above are transformed to whole IPv6 addresses in one variable.
		# The same thought of moving function "netmask" to the last, only need to transform IPv4 prefix to whole IPv4 address for one time.
		ipv6SubnetCalc "$ip6Mask"
		# So in summary of the IPv6 sample in above, we should assign subnet mask "ffff:ffff:ffff:ffff:ffff:ffff:0000:0000"(prefix is "96") for it.
	}
}

# $1 is "$ip6AddrWhole", $2 is "$$ip6GateWhole".
function ipv6SubnetCertificate() {
	# If the IP and gateway are in the same IPv6 A class, not in the same IPv6 B class, the prefix of netmask should less equal than "16",
	# transfer to whole IPv6 subnet address is ffff:0000:0000:0000:0000:0000:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/16 is 2603:0000:0000:0000:0000:0000:0000:0000 - 2603:ffff:ffff:ffff:ffff:ffff:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1) == $(echo $2 | cut -d':' -f 1) ]] && tmpIp6Mask="16"
	# If the IP and gateway are in the same IPv6 A B class, not in the same IPv6 C class, the prefix of netmask should less equal than "32",
	# transfer to whole IPv6 subnet address is ffff:ffff:0000:0000:0000:0000:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/32 is 2603:c020:0000:0000:0000:0000:0000:0000 - 2603:c020:ffff:ffff:ffff:ffff:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1,2) == $(echo $2 | cut -d':' -f 1,2) ]] && tmpIp6Mask="32"
	# If the IP and gateway are in the same IPv6 A B C class, not in the same IPv6 D class, the prefix of netmask should less equal than "48",
	# transfer to whole IPv6 subnet address is ffff:ffff:ffff:0000:0000:0000:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/48 is 2603:c020:0008:0000:0000:0000:0000:0000 - 2603:c020:0008:ffff:ffff:ffff:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1,2,3) == $(echo $2 | cut -d':' -f 1,2,3) ]] && tmpIp6Mask="48"
	# If the IP and gateway are in the same IPv6 A B C D class, not in the same IPv6 E class, the prefix of netmask should less equal than "64",
	# transfer to whole IPv6 subnet address is ffff:ffff:ffff:ffff:0000:0000:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/64 is 2603:c020:0008:a19b:0000:0000:0000:0000 - 2603:c020:0008:a19b:ffff:ffff:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1,2,3,4) == $(echo $2 | cut -d':' -f 1,2,3,4) ]] && tmpIp6Mask="64"
	# If the IP and gateway are in the same IPv6 A B C D E class, not in the same IPv6 F class, the prefix of netmask should less equal than "80",
	# transfer to whole IPv6 subnet address is ffff:ffff:ffff:ffff:ffff:0000:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/80 is 2603:c020:0008:a19b:0000:0000:0000:0000 - 2603:c020:0008:a19b:0000:ffff:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1,2,3,4,5) == $(echo $2 | cut -d':' -f 1,2,3,4,5) ]] && tmpIp6Mask="80"
	# If the IP and gateway are in the same IPv6 A B C D E F class, not in the same IPv6 G class, the prefix of netmask should less equal than "96",
	# transfer to whole IPv6 subnet address is ffff:ffff:ffff:ffff:ffff:ffff:0000:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/96 is 2603:c020:0008:a19b:0000:0000:0000:0000 - 2603:c020:0008:a19b:0000:0000:ffff:ffff, the gateway 2603:... can be included.
	[[ $(echo $1 | cut -d':' -f 1,2,3,4,5,6) == $(echo $2 | cut -d':' -f 1,2,3,4,5,6) ]] && tmpIp6Mask="96"
	# If the IP and gateway are in the same IPv6 A B C D E F G class, not in the same IPv6 H class, the prefix of netmask should less equal than "112",
	# transfer to whole IPv6 subnet address is ffff:ffff:ffff:ffff:ffff:ffff:ffff:0000.
	# The range of 2603:c020:8:a19b::ffff:e6da/112 is 2603:c020:0008:a19b:0000:0000:ffff:0000 - 2603:c020:0008:a19b:0000:0000:ffff:ffff, the gateway 2603:c020:0008:a19b:0000:0000:0000:ffff can't be included.
	[[ $(echo $1 | cut -d':' -f 1,2,3,4,5,6,7) == $(echo $2 | cut -d':' -f 1,2,3,4,5,6,7) ]] && tmpIp6Mask="112"
}

# $1 is $ip6Mask
function ipv6SubnetCalc() {
	tmpIp6Subnet=""
	ip6Subnet=""
	ip6SubnetEleNum=$(expr $1 / 4)
	ip6SubnetEleNumRemain=$(expr $1 - $ip6SubnetEleNum \* 4)
	if [[ "$ip6SubnetEleNumRemain" == 0 ]]; then
		ip6SubnetHex="0"
	elif [[ "$ip6SubnetEleNumRemain" == 1 ]]; then
		ip6SubnetHex="8"
	elif [[ "$ip6SubnetEleNumRemain" == 2 ]]; then
		ip6SubnetHex="c"
	elif [[ "$ip6SubnetEleNumRemain" == 3 ]]; then
		ip6SubnetHex="e"
	fi
	for ((i = 1; i <= "$ip6SubnetEleNum"; i++)); do
		tmpIp6Subnet+="f"
	done
	tmpIp6Subnet=$tmpIp6Subnet$ip6SubnetHex
	for ((j = 1; j <= $(expr 32 - $ip6SubnetEleNum); j++)); do
		tmpIp6Subnet+="0"
	done
	if [[ $(echo $tmpIp6Subnet | wc -c) -ge "33" ]]; then
		tmpIp6Subnet=$(echo $tmpIp6Subnet | sed 's/.$//')
	fi
	for ((k = 0; k <= 7; k++)); do
		ip6Subnet+=$(echo ${tmpIp6Subnet:$(expr $k \* 4):4})":"
	done
	ip6Subnet=$(echo ${ip6Subnet%?})
}

# $1 is "$iAddrNum".
function collectAllIpv4Addresses() {
	[[ "$1" -ge "2" && "$IPStackType" != "IPv6Stack" ]] && {
		Network4Config="isStatic"
		iAddrs=()
		for tmpIp in $allI4Addrs; do
			iAddrs[${#iAddrs[@]}]=$tmpIp
		done
	}
}

# $1 is "$iAddrNum", $2 is "in-target", $3 is 'netconfig file'.
function writeMultipleIpv4Addresses() {
	[[ "$1" -ge "2" && "$IPStackType" != "IPv6Stack" ]] && {
		if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]]; then
			unset iAddrs[0]
			for writeIps in ${iAddrs[@]}; do
				ipAddrItem="up ip addr add $writeIps dev $interface4"
				tmpWriteIpsCmd+=''$2' sed -i '\''$a\\t'$ipAddrItem''\'' '$3'; '
			done
			writeIpsCmd=$(echo $tmpWriteIpsCmd)
			SupportMultipleIPv4="$writeIpsCmd"
		elif [[ "$targetRelese" == 'Ubuntu' ]] || [[ "$targetRelese" == 'AlmaLinux' ]] || [[ "$targetRelese" == 'Rocky' ]]; then
			for writeIps in ${iAddrs[@]}; do
				ipAddrItem="$writeIps"
				tmpWriteIpsCmd+=''$ipAddrItem','
			done
			writeIpsCmd=$(echo ''$tmpWriteIpsCmd'' | sed 's/.$//')
		elif [[ "$linux_relese" == 'alpinelinux' ]]; then
			unset iAddrs[0]
			for writeIps in ${iAddrs[@]}; do
				ipAddrItem="up ip addr add $writeIps dev $interface4"
				tmpWriteIpsCmd+='\t'$ipAddrItem'\n'
			done
			writeIpsCmd=$(echo $tmpWriteIpsCmd | sed 's/..$//')
		elif [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
			for ((tmpIpIndex = "0"; tmpIpIndex < "$1"; tmpIpIndex++)); do
				writeIps="${iAddrs[$tmpIpIndex]}"
				ipv4AddressOrder=$(expr $tmpIpIndex + 1)
				ipAddrItem+='address'$ipv4AddressOrder'='$writeIps','$ipGate'\n'
			done
			ipAddrItem=$(echo ''$ipAddrItem'' | sed 's/..$//')
			deleteOriginalIpv4Coning='sed -ri '\''/address1.*/d'\'' '$3''
			addIpv4AddrsForRedhat='sed -i '\''/\[ipv4\]/a\'$ipAddrItem''\'' '$3''
		fi
	}
}

# $1 is "$i6AddrNum".
function collectAllIpv6Addresses() {
	[[ "$1" -ge "2" && "$IPStackType" != "IPv4Stack" ]] && {
		Network6Config="isStatic"
		i6Addrs=()
		for tmpIp6 in $allI6Addrs; do
			# The best way to add several elements into an array by using "for" loop in the shell.
			# Reference: https://linuxhandbook.com/bash-append-array/
			i6Addrs[${#i6Addrs[@]}]=$tmpIp6
		done
		if [[ "$IPStackType" == "IPv6Stack" ]] || [[ "$IPStackType" == "BiStack" && -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]]; then
			# A sample result of the following arrays which were programmed by "for" loops:
			#
			# ${i6Addrs[@]}                         : 2606:a8c0:3:6f::b/64 2606:a8c0:3:6f::a/64 2606:a8c0:3::64/128
			# ${allI6AddrsWithoutSuffix[@]}         : 2606:a8c0:3:6f::b 2606:a8c0:3:6f::a 2606:a8c0:3::64
			# ${allI6AddrsWithUltimateFormat[@]}    : 2606:a8c0:0003:006f:0000:0000:0000:000b 2606:a8c0:0003:006f:0000:0000:0000:000a 2606:a8c0:0003:0000:0000:0000:0000:0064
			# ${allI6AddrsWithOmittedClassesNum[@]} : 3 3 4
			# $omittedClassesMaxNum                 : 4
			# $mainIp6Index                         : 2
			# $i6Addr                               : 2606:a8c0:3::64/128
			#
			# To find out the segment with the largest range of one IPv6 in all of the IPv6s as default to config IPv6 network in netboot environment for machines of IPv6 stack.
			allI6AddrsWithoutSuffix=()
			for tmpIp6 in ${i6Addrs[@]}; do
				tmpIp6=$(echo $tmpIp6 | cut -d'/' -f1)
				allI6AddrsWithoutSuffix[${#allI6AddrsWithoutSuffix[@]}]=$tmpIp6
			done
			allI6AddrsWithUltimateFormat=()
			for tmpIp6 in ${allI6AddrsWithoutSuffix[@]}; do
				tmpIp6=$(ultimateFormatOfIpv6 "$tmpIp6")
				allI6AddrsWithUltimateFormat[${#allI6AddrsWithUltimateFormat[@]}]=$tmpIp6
			done
			allI6AddrsWithOmittedClassesNum=()
			for tmpIp6 in ${allI6AddrsWithUltimateFormat[@]}; do
				tmpIp6=$(echo $tmpIp6 | grep -oi "0000" | wc -l)
				allI6AddrsWithOmittedClassesNum[${#allI6AddrsWithOmittedClassesNum[@]}]=$tmpIp6
			done
			omittedClassesMaxNum=${allI6AddrsWithOmittedClassesNum[0]}
			for tmpIp6 in ${!allI6AddrsWithOmittedClassesNum[@]}; do
				if [[ "$omittedClassesMaxNum" -le "${allI6AddrsWithOmittedClassesNum[${tmpIp6}]}" ]]; then
					omittedClassesMaxNum=${allI6AddrsWithOmittedClassesNum[${tmpIp6}]}
				fi
			done
			getArrItemIdx "${allI6AddrsWithOmittedClassesNum[*]}" "$omittedClassesMaxNum"
			mainIp6Index="$index"
			i6Addr=${i6Addrs[$mainIp6Index]}
		fi
	}
}

# Debian installer can't accept any command that writing multi lines by one "sed -i" or "echo -e" etc in "preseed.cfg".
# For example, if we want to add two lines or more like "up ip addr add IPv6one/48 dev eth0" and "up ip addr add IPv6two/40 dev eth0" to "network file",
# using "sed -i '$a\\tup ip addr add IPv6one/48 dev eth0' 'network file';" and then "sed -i '$a\\tup ip addr add IPv6two/40 dev eth0' 'network file';" is necessary.
# Otherwise, if try to use "sed -i '$a\\tup ip addr add IPv6one/48 dev eth0\n\tup ip addr add IPv6two/40 dev eth0' 'network file';"
# to add two IPv6 addresses config lines in the same "sed -i", Debian installer will meet a fatal.
#
# An excellent method to add multiple IPv6 addresses and the IPv6 gateway of them in Bi-stack(dual-stack) network configuration file for Debian/Kali, here is the sample:
#
# allow-hotplug eth0
# iface eth0 inet static
#     address 59.67.82.30
#     gateway 59.67.82.1
#     netmask 255.255.255.0
#     dns-nameservers 1.0.0.1 8.8.4.4 2606:4700:4700::1001 2001:4860:4860::8844
#     up ip addr add 2a12:a520:d420::736f/48 dev eth0
#     up ip addr add 2a12:a520:2e0b::a89c:11de/40 dev eth0
#     up ip -6 route add 2a12:a520:2e0b:0000:0000:0000:0000:0001 dev eth0
#     up ip -6 route add default via 2a12:a520:2e0b:0000:0000:0000:0000:0001 dev eth0
#
# A standard format of adding multiple IPv6 configs into IPv6 stack server for Debian series:
#
# allow-hotplug enp3s0
# iface enp3s0 inet6 static
#	    address 2606:a8c0:3::64/128
#	    gateway 2606:a8c0:3::1
#	    dns-nameservers 2606:4700:4700::1001 2001:4860:4860::8844
#   	dns-search debian
# 	  up ip addr add 2606:a8c0:3:6f::3b/64 dev enp3s0
#	    up ip addr add 2606:a8c0:3:6f::a/64 dev enp3s0
#
# A standard formart of adding multiple IPv6 addresses for the second network adapter in Bi-stack(dual-stack) server for Debian series:
# The first network adapter which is called such as "eth0" plays a role of establishing IPv4 stack network,
# and then the second network adapter of "eth1" is responsible of creating multiple terms of IPv6 stack networking configurations.
# This uncommon and extreme situation can only be applied for Debian series at current because the file of "/etc/network/interfaces" is easily to be modified.
#
# allow-hotplug eth0
# iface eth0 inet static
#     address 104.36.84.237/32
#     gateway 104.36.84.1
#     dns-nameservers 1.0.0.1 8.8.4.4
#
# allow-hotplug eth1
# iface eth1 inet6 static
#     address 2606:a8c0:3::64/128
#     gateway 2606:a8c0:3::1
#     dns-nameservers 2606:4700:4700::1001 2001:4860:4860::8844
#     up ip -6 addr add 2606:a8c0:3:6f::2f/64 dev eth1
#     up ip -6 addr add 2606:a8c0:3:6f::1c/64 dev eth1
#
# $1 is "$i6AddrNum", $2 is "in-target", $3 is 'netconfig file'.
function writeMultipleIpv6Addresses() {
	[[ "$1" -ge "2" && "$IPStackType" != "IPv4Stack" ]] && {
		# For environment of IPv6 stack, one main IPv6 config will be written to system by "preseed" or "kickstart" into the unattend file to config the network firstly.
		# So the main IPv6 config should be excluded in the array of "i6Addrs[@]" for the later stage of writing other IPv6s to the network config file in the newly installed system.
		if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]]; then
			if [[ "$IPStackType" == "IPv6Stack" ]] || [[ "$IPStackType" == "BiStack" && -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]]; then
				unset i6Addrs[$mainIp6Index]
			fi
			for writeIp6s in ${i6Addrs[@]}; do
				[[ "$IPStackType" == "BiStack" && -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && ip6AddrItem="up ip -6 addr add $writeIp6s dev $interface6" || ip6AddrItem="up ip addr add $writeIp6s dev $interface6"
				tmpWriteIp6sCmd+=''$2' sed -i '\''$a\\t'$ip6AddrItem''\'' '$3'; '
			done
			writeIp6sCmd=$(echo $tmpWriteIp6sCmd)
			writeIp6GateCmd=''$2' sed -i '\''$a\\tup ip -6 route add '$ip6Gate' dev '$interface6''\'' '$3'; '$2' sed -i '\''$a\\tup ip -6 route add default via '$ip6Gate' dev '$interface6''\'' '$3';'
			addIpv6DnsForPreseed=''$2' sed -ri '\''s/'$ipDNS'/'$ipDNS' '$ip6DNS'/g'\'' '$3';'
			preferIpv6Access=''$2' sed -i '\''$alabel 2002::/16'\'' /etc/gai.conf; '$2' sed -i '\''$alabel 2001:0::/32'\'' /etc/gai.conf;'
			SupportMultipleIPv6=''$writeIp6sCmd' '$writeIp6GateCmd' '$addIpv6DnsForPreseed' '$preferIpv6Access''
			[[ "$IPStackType" == "IPv6Stack" ]] && SupportIPv6orIPv4=''$writeIp6sCmd' '$preferIpv6Access''
			[[ "$IPStackType" == "BiStack" && -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && {
				addIpv6Adapter=''$2' sed -i '\''$a\ '\'' '$3'; '$2' sed -i '\''$aallow-hotplug '$interface6''\'' '$3';'
				addFirstIpv6Config=''$2' sed -i '\''$aiface '$interface6' inet6 static'\'' '$3'; '$2' sed -i '\''$a\\taddress '$i6Addr''\'' '$3'; '$2' sed -i '\''$a\\tgateway '$ip6Gate''\'' '$3'; '$2' sed -i '\''$a\\tdns-nameservers '$ip6DNS''\'' '$3';'
				SupportMultipleIPv6=''$addIpv6Adapter' '$addFirstIpv6Config' '$writeIp6sCmd' '$preferIpv6Access''
			}
		elif [[ "$targetRelese" == 'Ubuntu' ]] || [[ "$targetRelese" == 'AlmaLinux' ]] || [[ "$targetRelese" == 'Rocky' ]]; then
			for writeIp6s in ${i6Addrs[@]}; do
				ip6AddrItem="$writeIp6s"
				tmpWriteIp6sCmd+=''$ip6AddrItem','
			done
			writeIp6sCmd=$(echo ''$tmpWriteIp6sCmd'' | sed 's/.$//')
		elif [[ "$linux_relese" == 'alpinelinux' ]]; then
			[[ "$IPStackType" == "IPv6Stack" ]] && unset i6Addrs[$mainIp6Index]
			for writeIp6s in ${i6Addrs[@]}; do
				if [[ "$IPStackType" == "BiStack" ]]; then
					ip6AddrItem="up ip addr add $writeIp6s dev $interface6"
					tmpWriteIp6sCmd+='\t'$ip6AddrItem'\n'
				elif [[ "$IPStackType" == "IPv6Stack" ]]; then
					ip6AddrItem="up ip -6 addr add $writeIp6s dev $interface6"
					tmpWriteIp6sCmd+='\t'$ip6AddrItem'\n'
				fi
			done
			if [[ "$IPStackType" == "BiStack" ]]; then
				writeIp6sCmd=''$tmpWriteIp6sCmd'\tup ip -6 route add '$ip6Gate' dev '$interface6'\n\tup ip -6 route add default via '$ip6Gate' dev '$interface6''
			elif [[ "$IPStackType" == "IPv6Stack" ]]; then
				writeIp6sCmd=$(echo $tmpWriteIp6sCmd | sed 's/..$//')
			fi
		elif [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
			# The following strategy of adding multiple IPv6 addresses with subnet, gateway and DNS parameters is only suitable for
			# Redhat series(9+, Fedora 30+) which are using "NetworkManager" to manage the configurations of the networking by default.
			# The first IPv6 address will be written to the target system which has a native syntax support was provided by kickstart from Redhat,
			# so we just need to add the second and more IPv6 addresses in the late command of the kickstart which area is involved from "%post" to "%end".
			for ((tmpI6Index = "0"; tmpI6Index < "$1"; tmpI6Index++)); do
				writeIp6s="${i6Addrs[$tmpI6Index]}"
				ipv6AddressOrder=$(expr $tmpI6Index + 1)
				ip6AddrItem+='address'$ipv6AddressOrder'='$writeIp6s','$ip6Gate'\n'
			done
			ip6AddrItems=''$ip6AddrItem''
			addIpv6DnsForRedhat='dns='$ip6DNS1';'$ip6DNS2';'
			addIpv6AddrsForRedhat='sed -i '\''/addr-gen-mode=eui64/a\'$ip6AddrItems''$addIpv6DnsForRedhat''\'' '$3''
			# Make sure to match "method=auto" only for IPv6 selection so that to avoid if some situations of "method=auto" as of IPv4 configuration.
			setIpv6ConfigMethodForRedhat='sed -ri '\'':label;N;s/addr-gen-mode=eui64\nmethod=auto/addr-gen-mode=eui64\nmethod=manual/;b label'\'' '$3''
			[[ "$IPStackType" == "IPv6Stack" ]] && {
				ip6AddrItems=$(echo $ip6AddrItem | sed 's/..$//')
				deleteOriginalIpv6Coning='sed -ri '\''/address1.*/d'\'' '$3''
				addIpv6AddrsForRedhat='sed -i '\''/addr-gen-mode=eui64/a\'$ip6AddrItems''\'' '$3''
				setIpv6ConfigMethodForRedhat=""
			}
		fi
	}
}

# This function help us to sort sizes for different files from different directions.
# "$FilesDirArr" storages original absolute pathes of files.
# "$FilesLineArr" receives amount of alphabets and numbers etc. in one file from "$FilesDirNum"
# "$FilesDir" is the list of absolute files' pathes those are executed by command like "grep" etc.
# According to file size, "$tmpSizeArray" sorts "$FilesLineArr"'s numbers from smallest to largest(-sort h) or from largest to smallest(-sort hr).
# "$1" are direction of files, "$2" is sort method.
function sortFileSize() {
	FilesDirArr=()
	FilesLineArr=()
	FilesDir="$1"

	for Count in $FilesDir; do
		FilesDirArr+=($Count)
		FilesDirNum=$(cat $Count | wc -c)
		FilesLineArr+=($FilesDirNum)
	done

	tmpSizeArray=($(echo ${FilesLineArr[*]} | tr ' ' '\n' | $2))
}

# This function may help us to find the index order in one array if we provide a random data in this array.
# "$1" is one array like "${FilesLineArr[*]}", "$2" is one element which index of this array needs to be found like "${tmpSizeArray[0]}"
function getArrItemIdx() {
	arr=$1
	item=$2
	index=0

	for i in ${arr[*]}; do
		[[ $item == $i ]] && {
			echo $index >>/dev/null 2>&1
			return
		}
		index=$(($index + 1))
	done
}

# "$1" is the absolute path of a file.
function splitDirAndFile() {
	FileName=$(echo $1 | awk -F/ '{print $NF}')
	FileDirection=$(echo $1 | sed "s/$FileName//g")
}

# In Debian 11 OS template of DigitalOcean, there are 5 directions deposing network configurations after filtered by command of "find" and "grep":
# /run/network/interfaces.d/eth0            31  bytes
# /run/network/interfaces.d/eth1            31  bytes
# /etc/network/interfaces                   755 bytes
# /etc/network/interfaces.d/50-cloud-init   716 bytes
# /etc/network/cloud-interfaces-template    39  bytes
# We should get help by some algorithms to select the largest size of the file, the correct network configuration, "/etc/network/interfaces" is just there.
#
# "$1" is an array which storages temp files. "$2" is sort method, "sort -hr" is largest, "sort -h" is smallest.
function getLargestOrSmallestFile() {
	for Count in "$1"; do
		sortFileSize "$Count" "$2"
		getArrItemIdx "${FilesLineArr[*]}" "${tmpSizeArray[0]}"
		fullFilePath="${FilesDirArr[$index]}"
		[[ "$fullFilePath" != "" ]] && {
			splitDirAndFile "$fullFilePath"
			break
		}
	done
}

# A function about parsing "*.yaml" files by native bash.
# Reference: https://stackoverflow.com/questions/5014632/how-can-i-parse-a-yaml-file-from-a-linux-shell-script
function parseYaml() {
	prefix=$2
	s='[[:space:]]*' w='[a-zA-Z0-9_]*'
	fs=$(echo @ | tr @ '\034')
	sed -ne "s|,$s\]$s\$|]|" \
		-e ":1;s|^\($s\)\($w\)$s:$s\[$s\(.*\)$s,$s\(.*\)$s\]|\1\2: [\3]\n\1  - \4|;t1" \
		-e "s|^\($s\)\($w\)$s:$s\[$s\(.*\)$s\]|\1\2:\n\1  - \3|;p" $1 |
		sed -ne "s|,$s}$s\$|}|" \
			-e ":1;s|^\($s\)-$s{$s\(.*\)$s,$s\($w\)$s:$s\(.*\)$s}|\1- {\2}\n\1  \3: \4|;t1" \
			-e "s|^\($s\)-$s{$s\(.*\)$s}|\1-\n\1  \2|;p" |
		sed -ne "s|^\($s\):|\1|" \
			-e "s|^\($s\)-$s[\"']\(.*\)[\"']$s\$|\1$fs$fs\2|p" \
			-e "s|^\($s\)-$s\(.*\)$s\$|\1$fs$fs\2|p" \
			-e "s|^\($s\)\($w\)$s:$s[\"']\(.*\)[\"']$s\$|\1$fs\2$fs\3|p" \
			-e "s|^\($s\)\($w\)$s:$s\(.*\)$s\$|\1$fs\2$fs\3|p" |
		awk -F$fs '{
    indent=length($1)/2
    vname[indent]=$2
    for (i in vname) {if (i>indent) {delete vname[i]; idx[i]=0}}
    if (length($2)==0) {vname[indent]= ++idx[indent]}
    if (length($3)>0) {
      vn=""
      for (i=0;i<indent;i++) {vn=(vn)(vname[i])("_")}
      printf("%s%s%s=\"%s\"\n","'$prefix'",vn,vname[indent],$3)
    }
  }'
}

# $1 is $CurrentOS
function getInterface() {
	# Network config file for Ubuntu 16.04 and former version,
	# Debian all version included the latest Debian 11 is deposited in /etc/network/interfaces, they managed by "ifupdown".
	# Ubuntu 18.04 and later version, using netplan to replace legacy ifupdown, the network config file is in /etc/netplan/
	interface=""
	Interfaces=()
	allInterfaces=$(cat /proc/net/dev | grep ':' | cut -d':' -f1 | sed 's/\s//g' | grep -iv '^lo\|^sit\|^stf\|^gif\|^dummy\|^vmnet\|^vir\|^gre\|^ipip\|^ppp\|^bond\|^tun\|^tap\|^ip6gre\|^ip6tnl\|^teql\|^ocserv\|^vpn\|^warp\|^wgcf\|^wg\|^docker' | sort -n)
	for interfaceItem in $allInterfaces; do
		Interfaces[${#Interfaces[@]}]=$interfaceItem
	done
	interfacesNum="${#Interfaces[*]}"
	# Some server has two different network adapters and for example: eth0 is for IPv4, eth1 is for IPv6, so we need to distinguish whether they are the same.
	default4Route=$(ip -4 route show default | grep -A 3 "^default")
	# In Vultr server of 2.5$/mo plan, it has only IPv6 address, so the default route is via IPv6.
	# The name of interface is not always in the first line:
	# root@layer7:~# ip -6 route show
	# 2a12:5e40:15::/48 dev eth0 proto ra metric 1024 expires 2591978sec pref medium
	# fe80::/64 dev eth0 proto kernel metric 256 pref medium
	# default proto static metric 1024 pref medium
	# nexthop via 2a12:5e40:1::1 dev eth0 weight 1
	# nexthop via fe80::e6c7:22ff:fe4d:b63c dev eth0 weight 1
	default6Route=$(ip -6 route show default | grep -A 3 "^default")
	for item in ${Interfaces[*]}; do
		[ -n "$item" ] || continue
		awk -v dev="$item" '{for (i=1;i<NF;i++) if ($i=="dev" && $(i+1)==dev) found=1} END {exit !found}' <<< "$default4Route"
		[ $? -eq 0 ] && interface4="$item" && break
	done
	for item in ${Interfaces[*]}; do
		[ -n "$item" ] || continue
		awk -v dev="$item" '{for (i=1;i<NF;i++) if ($i=="dev" && $(i+1)==dev) found=1} END {exit !found}' <<< "$default6Route"
		[ $? -eq 0 ] && interface6="$item" && break
	done
	interface="$interface4 $interface6"
	[[ "$interface4" == "$interface6" ]] && interface=$(echo "$interface" | cut -d' ' -f 1)
	[[ -z "$interface4" || -z "$interface6" ]] && {
		interface=$(echo "$interface" | sed 's/[[:space:]]//g')
		[[ -z "$interface4" ]] && interface4="$interface"
		[[ -z "$interface6" ]] && interface6="$interface"
	}
	echo "$interface" >/dev/null
	getArrItemIdx "${Interfaces[*]}" "$interface4"
	interface4DeviceOrder="$index"
	getArrItemIdx "${Interfaces[*]}" "$interface6"
	interface6DeviceOrder="$index"
	# Some templates of cloud provider like Bandwagonhosts, Ubuntu 22.04, may modify parameters in " GRUB_CMDLINE_LINUX="net.ifnames=0 biosdevname=0" " in /etc/default/grub
	# to make Linux kernel redirect names of network adapters from real name like ens18, ens3, enp0s4 to eth0, eth1, eth2...
	# This setting may confuse program to get real adapter name from reading /proc/cat/dev
	GrubCmdLine=$(grep "GRUB_CMDLINE_LINUX" /etc/default/grub | grep -v "#" | grep "net.ifnames=0\|biosdevname=0")
	# So we need to comfirm whether adapter name is renamed and whether we should inherit it into new system.
	[[ -n "$interfaceSelect" ]] && {
		interface="$interfaceSelect"
		read -r interface4 interface6 <<< "$interfaceSelect"
		interface6="${interface6:-$interface4}"
	}
	if [[ -n "$GrubCmdLine" && -z "$interfaceSelect" ]] || [[ "$interface4" =~ "eth" ]] || [[ "$interface6" =~ "eth" ]] || [[ "$linux_relese" == 'kali' ]] || [[ "$linux_relese" == 'alpinelinux' ]]; then
		setInterfaceName='1'
	fi
	[[ -z "$tmpDHCP" ]] && {
		if [[ "$1" == 'CentOS' || "$1" == 'AlmaLinux' || "$1" == 'RockyLinux' || "$1" == 'Fedora' || "$1" == 'Vzlinux' || "$1" == 'OracleLinux' || "$1" == 'OpenCloudOS' || "$1" == 'AlibabaCloudLinux' || "$1" == 'ScientificLinux' || "$1" == 'AmazonLinux' || "$1" == 'RedHatEnterpriseLinux' || "$1" == 'OpenAnolis' || "$1" == 'CloudLinux' ]]; then
			[[ ! $(find / -maxdepth 5 -path /*network-scripts -type d -print -or -path /*system-connections -type d -print) ]] && return 0
			NetCfgWhole=()
			tmpNetCfgFiles=""
			for Count in $(find / -maxdepth 5 -path /*network-scripts -type d -print -or -path /*system-connections -type d -print); do
				NetCfgDir="$Count""/"
				# If "NetworkManager" replaced "network-scripts", there is a file called "readme-ifcfg-rh.txt" in dir: /etc/sysconfig/network-scripts/
				# NetCfgFile=`ls -Sl $NetCfgDir 2>/dev/null | awk -F' ' '{print $NF}' | grep -iv 'lo\|sit\|stf\|gif\|dummy\|vmnet\|vir\|gre\|ipip\|ppp\|bond\|tun\|tap\|ip6gre\|ip6tnl\|teql\|ocserv\|vpn\|readme' | grep -s "$interface" | head -n 1`
				# Only filter files similar as "lo.nmconnections".
				# Condition of "grep -iv 'lo\|sit\|stf..." has been deperated because the config file name of "NetworkManager" which initiated by "cloud init" is like "cloud-init-eth0.nmconnection".
				# Different from command "grep", command "ls" can only show file name but not full file direction.
				# There are 3 files named "ifcfg-ens18  ifcfg-eth0  ifcfg-eth1" in dir "/etc/sysconfig/network-scripts/" of Almalinux 8 of Bandwagonhosts template.
				# We should select the correct one by adjust whether includes interface name and file size.
				# Files in "/etc/sysconfig/network-scripts/", reference: https://zetawiki.com/wiki/%EB%B6%84%EB%A5%98:/etc/sysconfig/network-scripts
				NetCfgFiles=$(ls -Sl $NetCfgDir 2>/dev/null | grep -v '^total ' | awk -F' ' '{print $NF}' | grep -iv 'readme-\|ifcfg-lo\|ifcfg-bond\|ifup\|ifdown\|vpn\|init.ipv6-global\|network-functions\|lo\.' | grep -s "ifcfg\|nmconnection")
				for Files in $NetCfgFiles; do
					if [[ $(grep -w "$interface4\|$interface6" "$NetCfgDir$Files") != "" ]]; then
						tmpNetCfgFiles+=$(echo -e "\n""$NetCfgDir$Files")
					fi
				done
				getLargestOrSmallestFile "$tmpNetCfgFiles" "sort -hr"
				NetCfgFile="$FileName"
				# In Google Cloud Platform, network configuration files of Redhat Enterprise 8+, CentOS-stream 8+, RockyLinux 8+ are all named " 'Wired connection 1.nmconnection' " in "/run/NetworkManager/system-connections/" direction.
				# Yes, that's right, the name of this file includes spaces and two single quotes which are in the first and last.
				# Only command "ls" can show the whole file name:
				#
				# [root@instance-2 ~]# ls -l /run/NetworkManager/system-connections/
				# total 4
				# -rw-------. 1 root root 270 May  4 22:15 'Wired connection 1.nmconnection'
				#
				# Many commands in linux can't handle these son of bitches because single quote is a strong reference so that the strings between two single quotes can't be any parameters.
				# The most typical case is when you search these fuckin files by "grub", the result deleted two single quotes automatically like:
				#
				# [root@instance-2 ~]# grep -r "ipv4" /run/NetworkManager/system-connections/
				# /run/NetworkManager/system-connections/Wired connection 1.nmconnection:[ipv4]
				#
				# When we try to use command "head" and "tail" to be pipeline items after the first command "ls", the result is also the same:
				#
				# [root@instance-2 ~]# ls /run/NetworkManager/system-connections/ | head -n 1 | tail -n 1
				# Wired connection 1.nmconnection
				#
				# A file name includes space is very dangerous in linux because the operating system will use a couple of single quotes to bundle it as a "not be referenced" file to prevent os identify them error.
				# No matter what command you choice, unless attach its' absolute direction and execute it with other commands directly in the shell, it can work correctly, otherwise you wanna be cried when handle them by parameters transactions.
				# We should use "grep" to extract which key words we need and print the result to another file.
				# If this universe has hell, those jackass  who deployed these tortured settings of OS templates works on Google Cloud Platform will go to there when they died.
				if [[ ! -z "$NetCfgFile" && ! -f "$NetCfgDir$NetCfgFile" ]]; then
					tmpNetcfgDir="/root/tmp/installNetcfgCollections/"
					[[ ! -d "$tmpNetcfgDir" ]] && mkdir -p "$tmpNetcfgDir"
					if [[ "$NetCfgFile" =~ "nmconnection" ]]; then
						NetCfgFile="$interface.nmconnection"
						grep -wr "$interface\|\[ipv4\]\|\[ipv6\]\|\[connection\]\|\[ethernet\]\|id=*\|interface-name=*\|type=*\|method=*" "$NetCfgDir" | cut -d ':' -f 2 | tee -a "$tmpNetcfgDir$NetCfgFile"
						NetCfgDir="$tmpNetcfgDir"
					elif [[ "$NetCfgFile" =~ "ifcfg" ]]; then
						NetCfgFile="$ifcfg-$interface"
						grep -wr "$interface\|BOOTPROTO=*\|DEVICE=*\|ONBOOT=*\|TYPE=*\|HWADDR=*\|IPV6_AUTOCONF=*\|DHCPV6C=*" "$NetCfgDir" | cut -d ':' -f 2 | tee -a "$tmpNetcfgDir$NetCfgFile"
						NetCfgDir="$tmpNetcfgDir"
					fi
				fi
				# The following conditions must appeared at least 3 times in a vaild network config file.
				[[ $(grep -wcs "$interface4\|$interface6\|BOOTPROTO=*\|DEVICE=*\|ONBOOT=*\|TYPE=*\|HWADDR=*\|id=*\|\[connection\]\|interface-name=*\|type=*\|method=*" $NetCfgDir$NetCfgFile) -ge "3" ]] && {
					# In AlmaLinux 9 template of DigitalOcean, network adapter name is "eth0", there are two network config files in the OS, and they all belong to "eth0".
					# /etc/sysconfig/network-scripts/ifcfg-eth0
					# /etc/NetworkManager/system-connections/eth0.nmconnection
					# Which is the vaild one? We can storage them to one array first.
					NetCfgWhole+=("$NetCfgDir$NetCfgFile")
				}
			done
			# If index "1"(starts in "0") is not empty, it means there at least two network config files in current OS.
			if [[ "${NetCfgWhole[1]}" != "" ]]; then
				for c in "${NetCfgWhole[@]}"; do
					# Cloud providers usually use automatic tools like SolusVM or Cloud-init etc. to initial different Linux OS.
					# The first row of the network config files is showed like the following example regularly:
					# # Generated by SolusVM
					# # Created by cloud-init on instance boot automatically, do not edit.
					# So the "#" and preposition "(did something) by (who)" is a obvious hint to help us to distinguish:
					[[ $(sed -e "4"p "$c" | grep " by " | grep -c "#") -ge "1" ]] && {
						NetCfgWhole="$c"
						break
					}
				done
				# If the array of "${NetCfgWhole}" doesn't be turned into a parameter, it means there are not any annotates generated by automatic tools.
				# We need to import command "declare" to make an inspection to comfirm whether it's an array or a parameter,
				# If it's still an arrary, we can only assume the index "0" in this array as the valid network config file.
				[[ $(declare -p NetCfgWhole 2>/dev/null | grep -iw '^declare -a') ]] && {
					NetCfgWhole="${NetCfgWhole[0]}"
				}
			fi
			splitDirAndFile "$NetCfgWhole"
			NetCfgFile="$FileName"
			NetCfgDir="$FileDirection"
		else
			readNetplan=$(find $(echo $(find / -maxdepth 4 -path /*netplan)) -maxdepth 1 -name "*.yaml" -print)
			readIfupdown=$(find / -maxdepth 5 -path /*network -type d -print | grep -v "lib\|systemd")
			if [[ ! -z "$readNetplan" ]]; then
				# Ubuntu 18+ network configuration
				networkManagerType="netplan"
				tmpNetCfgFiles=""
				for Count in $readNetplan; do
					tmpNetCfgFiles+=$(echo -e "\n"$(grep -wrl "network" | grep -wrl "ethernets" | grep -wrl "$interface4\|$interface6" "$Count" 2>/dev/null))
				done
				getLargestOrSmallestFile "$tmpNetCfgFiles" "sort -hr"
				NetCfgFile="$FileName"
				NetCfgDir="$FileDirection"
				NetCfgWhole="$NetCfgDir$NetCfgFile"
			elif [[ ! -z "$readIfupdown" ]]; then
				# Debian/Kali/AlpineLinux network configuration
				# Some versions of Ubuntu 18 like virmach template use ifupdown not netplan.
				networkManagerType="ifupdown"
				# Collect all eligible config files by the several parent directions names "network".
				# Reference: https://wiki.debian.org/NetworkConfiguration
				#            https://wiki.debian.org/IPv6PrefixDelegation
				tmpNetCfgFiles=""
				for Count in $readIfupdown; do
					if [[ "$IPStackType" == "IPv4Stack" ]]; then
						NetCfgFiles=$(timeout 4s grep -wrl 'iface' | grep -wrl "auto\|dhcp\|static\|manual" | grep -wrl 'inet\|ip addr\|ip route' "$Count""/" 2>/dev/null | grep -v "if-*" | grep -v "state" | grep -v "helper" | grep -v "template")
					elif [[ "$IPStackType" == "BiStack" ]] || [[ "$IPStackType" == "IPv6Stack" ]]; then
						NetCfgFiles=$(timeout 4s grep -wrl 'iface' | grep -wrl "auto\|dhcp\|static\|manual" | grep -wrl 'inet\|ip addr\|ip route\|inet6\|ip -6' "$Count""/" 2>/dev/null | grep -v "if-*" | grep -v "state" | grep -v "helper" | grep -v "template")
					fi
					for Files in $NetCfgFiles; do
						if [[ $(timeout 4s grep -w "$interface4\|$interface6" "$Files") != "" ]]; then
							tmpNetCfgFiles+=$(echo -e "\n""$Files")
						fi
					done
				done
				getLargestOrSmallestFile "$tmpNetCfgFiles" "sort -hr"
				NetCfgFile="$FileName"
				NetCfgDir="$FileDirection"
				NetCfgWhole="$NetCfgDir$NetCfgFile"
			fi
		fi
	}
}

# $1 is "$ipMask", $2 is "$ip6Mask". Can only accept prefix number transmit.
function acceptIPv4AndIPv6SubnetValue() {
	[[ -n "$1" ]] && {
		if [[ $(echo "$1" | grep '^[[:digit:]]*$') && "$1" -ge "1" && "$1" -le "32" ]]; then
			ipPrefix="$1"
			actualIp4Prefix="$ipPrefix"
			ipMask=$(netmask "$1")
			actualIp4Subnet=$(netmask "$1")
		else
			echo -ne "\n[${red}Warning${plain}] Only accept prefix format of IPv4 address, length from 1 to 32."
			echo -ne "\nIPv4 CIDR Calculator: https://www.vultr.com/resources/subnet-calculator/\n"
			exit 1
		fi
	}
	[[ -n "$2" ]] && {
		if [[ $(echo "$2" | grep '^[[:digit:]]*$') && "$2" -ge "1" && "$2" -le "128" ]]; then
			actualIp6Prefix="$2"
			ipv6SubnetCalc "$2"
		else
			echo -ne "\n[${red}Warning${plain}] Only accept prefix format of IPv6 address, length from 1 to 128."
			echo -ne "\nIPv6 CIDR Calculator: https://en.rakko.tools/tools/27/\n"
			exit 1
		fi
	}
}

# To confuse whether ipv4 is dhcp or static and whether ipv6 is dhcp or static in Redhat like os in version 9 and later,
# $1 is $NetCfgDir, $2 is $NetCfgFile, $3 is "ipv4" or "ipv6", $4 is "method="
function checkIpv4OrIpv6ConfigForRedhat9Later() {
	IpTypeLine="$(awk '/\['$3'\]/{print NR}' $1/$2 | head -n 2 | tail -n 1)"
	ConnectTypeArray=()
	CtaSpace=()
	for tmpConnectType in $(awk '/'$4'/{print NR}' $1/$2); do
		ConnectTypeArray+=("$tmpConnectType" "$ConnectTypeArray")
		[[ $(expr $tmpConnectType - $IpTypeLine) -gt "0" ]] && CtaSpace+=($(expr "$tmpConnectType" - "$IpTypeLine") "$CtaSpace")
	done
	minArray=${CtaSpace[0]}
	for ((i = 1; i <= $(grep -io "$4" $1/$2 | wc -l); i++)); do
		for j in ${CtaSpace[@]}; do
			[[ "$minArray" -gt "$j" ]] && minArray=$j
		done
	done
	NetCfgLineNum=$(expr $minArray + $IpTypeLine)
}

# For those IPv6 only servers which Redhat series OS are need to be installed in environment of anaconda,
# we need to assign a valid IPv6 config in grub so that "install.img" can be loaded.
# Reference: https://www.golinuxcloud.com/ipv6-uefi-pxe-boot-kickstart-rhel-centos-8/#Step-8_Configure_grubcfg_Dracut_Kernel_Menu
#            https://binaryfury.wann.net/2016/03/installing-centos-7-on-an-ipv6-only-system/
function ipv6ForRedhatGrub() {
	if [[ "$IPStackType" == "IPv6Stack" ]]; then
		ipv6NameserverForKsGrub="nameserver=$ip6DNS1 nameserver=$ip6DNS2"
		if [[ "$Network6Config" == "isStatic" ]]; then
			ipv6StaticConfForKsGrub="noipv4 ip=[$ip6Addr]::[$ip6Gate]:$actualIp6Prefix::$interface:none $ipv6NameserverForKsGrub"
		else
			ipv6StaticConfForKsGrub="noipv4 $ipv6NameserverForKsGrub"
		fi
	fi
}

# Return auto/static from the active connection or a matching per-device stanza.
function installnetNetworkProfileMode() {
	local family="$1" dev="$2" cfg="$NetCfgWhole" uuid method kind file prefix
	[[ -n "$dev" ]] || return 1
	if command -v nmcli >/dev/null 2>&1; then
		uuid=$(LC_ALL=C nmcli -t -f UUID,DEVICE connection show --active 2>/dev/null | awk -F: -v dev="$dev" '$2 == dev {print $1; exit}')
		if [[ -n "$uuid" ]]; then
			method=$(LC_ALL=C nmcli -g "ipv$family.method" connection show uuid "$uuid" 2>/dev/null)
			case "$method" in auto|dhcp) echo auto; return ;; manual) echo static; return ;; esac
		fi
	fi
	case "$networkManagerType:$NetCfgFile" in
	ifupdown:*)
		kind=inet
		[[ "$family" == 6 ]] && kind=inet6
		for file in "$cfg" /etc/network/interfaces /etc/network/interfaces.d/* /run/network/interfaces.d/*; do
			[[ -f "$file" ]] || continue
			method=$(awk -v dev="$dev" -v kind="$kind" '$1 == "iface" && $2 == dev && $3 == kind {print tolower($4); exit}' "$file")
			case "$method" in auto|dhcp) echo auto; return ;; static) echo static; return ;; esac
		done
		;;
	netplan:*)
		[[ -f "$cfg" ]] || return 1
		prefix="network_ethernets_${dev}_"
		parseYaml "$cfg" | awk -v prefix="$prefix" -v fam="$family" '
			index($0,prefix)==1 {
				split(substr($0,length(prefix)+1),field,"="); value=tolower(field[2]); gsub(/"|[[:space:]]/,"",value)
				if (field[1] == "dhcp" fam && value ~ /^(true|yes)$/) automatic=1
				if (fam == 6 && field[1] == "accept_ra" && value ~ /^(true|yes)$/) ra=1
				if (field[1] ~ /^addresses_[0-9]+$/ && ((fam == 6) == (index(value,":") > 0))) manual=1
			}
			END {if (automatic) print "auto"; else if (manual) print "static"; else if (ra) print "auto"}'
		;;
	*:*.nmconnection)
		[[ -f "$cfg" ]] || return 1
		awk -v dev="$dev" -v base="${NetCfgFile%.nmconnection}" -v fam="ipv$family" '
			{gsub(/^[[:space:]]+|[[:space:]]+$/,"")}
			/^\[/ {section=substr($0,2,length($0)-2); next}
			section=="connection" && /^interface-name[[:space:]]*=/ {sub(/^[^=]+=[[:space:]]*/,""); bound=$0}
			section==fam && /^method[[:space:]]*=/ {sub(/^[^=]+=[[:space:]]*/,""); method=tolower($0)}
			END {if (bound==dev || (bound=="" && base==dev)) {
				if (method ~ /^(auto|dhcp)$/) print "auto"; else if (method=="manual") print "static"
			}}' "$cfg"
		;;
	*:ifcfg-*)
		file="${cfg%/*}/ifcfg-$dev"
		[[ -f "$file" ]] && cfg="$file"
		[[ -f "$cfg" ]] || return 1
		awk -F= -v fam="$family" -v dev="$dev" -v base="${cfg##*/}" '
			/^[[:space:]]*[A-Za-z_][A-Za-z_0-9]*[[:space:]]*=/ {
				key=toupper($1); gsub(/[[:space:]]/,"",key)
				if (match($2,/[^[:space:]"\047#]+/)) value[key]=substr($2,RSTART,RLENGTH)
			}
			END {
				if (value["DEVICE"] != dev && (value["DEVICE"] != "" || base != "ifcfg-" dev)) exit
				if (fam == 4) {
					proto=tolower(value["BOOTPROTO"])
					if (proto ~ /^(dhcp|bootp)$/) print "auto"; else if (proto ~ /^(static|none)$/ || value["IPADDR"] != "") print "static"
				} else {
					if (tolower(value["IPV6_AUTOCONF"]) == "yes" || tolower(value["DHCPV6C"]) == "yes") print "auto"
					else if (value["IPV6ADDR"] != "") print "static"
				}
			}' "$cfg"
		;;
	esac
}

function installnetNetworkMode() {
	local family="$1" dev="$2" mode="" dynamic routeProto
	if [[ -n "$dev" ]]; then
		mode=$(installnetNetworkProfileMode "$family" "$dev")
		if [[ -z "$mode" ]]; then
			dynamic=$(ip "-$family" -o addr show dev "$dev" scope global 2>/dev/null | awk '
				/(^|[[:space:]])(dynamic|temporary)([[:space:]]|$)/ && !/(^|[[:space:]])(tentative|dadfailed)([[:space:]]|$)/ {print 1; exit}')
			if [[ "$family" == 4 && -n "$dynamic" ]]; then
				mode=auto
			elif [[ "$family" == 6 ]]; then
				# A dynamic v6 address can be SLAAC. Classify it as automatic only with
				# corroborating evidence for this link, without claiming DHCPv6.
				routeProto=$(ip -6 route show dev "$dev" 2>/dev/null | awk '
					{for (i=1;i<NF;i++) if ($i=="proto" && ($(i+1)=="ra" || $(i+1)=="dhcp")) {print $(i+1); exit}}')
				[[ -n "$dynamic" && -n "$routeProto" ]] && mode=auto
			fi
		fi
	fi
	# Existing consumers use isDHCP for automatic setup (including SLAAC).
	if [[ "$mode" == auto ]]; then echo isDHCP; else echo isStatic; fi
}

# $1 is $CurrentOS, $2 is $CurrentOSVer, $3 is $IPStackType.
function checkDHCP() {
	NetCfgWhole="" NetCfgFile="" networkManagerType=""
	getInterface "$1"
	[[ -z "$tmpDHCP" ]] || return 0
	Network4Config=isDHCP Network6Config=isDHCP
	[[ "$3" == IPv6Stack ]] || Network4Config=$(installnetNetworkMode 4 "$interface4")
	[[ "$3" == IPv4Stack ]] || Network6Config=$(installnetNetworkMode 6 "$interface6")
	if [[ -n "$tmpNetcfgDir" ]]; then
		rm -rf -- "$tmpNetcfgDir"
	fi
}

# Apply the existing GCP installer workaround only during automatic detection.
function setDhcpOrStatic() {
	case "${1,,}" in
	dhcp|auto|automatic|true|yes|1) Network4Config=isDHCP Network6Config=isDHCP ;;
	static|manual|none|false|no|0) Network4Config=isStatic Network6Config=isStatic ;;
	'')
		local provider="$2 $3"
		if [[ "${provider,,}" == *google* ]]; then
			Network4Config=isStatic Network6Config=isStatic
		fi
		;;
	esac
}

# $1 is "in-target", $2 is "/etc/network/interfaces", $3 is "/etc/sysctl.d/99-sysctl.conf".
function DebianModifiedPreseed() {
	if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]]; then
		debianConfFileDir="https://raw.githubusercontent.com/leitbogioro/Tools/master/Linux_reinstall/Debian"
		debianConfFileDirCn="https://gitee.com/mb9e8j2/Tools/raw/master/Linux_reinstall/Debian"
		# Must use ";" instead of using "&&", "echo -e" etc to combine multiple commands, or write text in files, recommend sed.
		# Can't pass parameters correctly in preseed environment.
		# DebianVimVer=`ls -a /usr/share/vim | grep vim[0-9]`
		if [[ "$DebianDistNum" -ge "9" && "$DebianDistNum" -le "11" ]]; then
			DebianVimVer="vim"$(expr ${DebianDistNum} + 71)
		elif [[ "$DebianDistNum" -ge "12" ]]; then
			DebianVimVer="vim"$(expr ${DebianDistNum} + 78)
		elif [[ "$DIST" =~ "kali-" ]]; then
			DebianVimVer="vim90"
		else
			DebianVimVer=""
		fi
		# Set parameter "mouse-=a" in /usr/share/vim/vim-version/defaults.vim to support copy text from terminal to client.
		VimSupportCopy="$1 sed -i 's/set mouse=a/set mouse-=a/g' /usr/share/vim/${DebianVimVer}/defaults.vim;"
		# Enable cursor edit backspace freely in insert mode.
		# Reference: https://wonderwall.hatenablog.com/entry/2016/03/23/232634
		VimIndentEolStart="$1 sed -i 's/set compatible/set nocompatible/g' /etc/vim/vimrc.tiny; $1 sed -i '/set nocompatible/a\set backspace=2' /etc/vim/vimrc.tiny;"
		[[ "$DebianVimVer" == "" ]] && {
			VimSupportCopy=""
			VimIndentEolStart=""
		}
		# Fail2ban configurations.
		# Reference: https://github.com/fail2ban/fail2ban/issues/2756
		#            https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg1879390.html
		[[ "$setFail2banStatus" == "1" ]] && {
			EnableFail2ban="$1 sed -i '/^\[Definition\]/a allowipv6 = auto' /etc/fail2ban/fail2ban.conf; $1 sed -ri 's/^backend = auto/backend = systemd/g' /etc/fail2ban/jail.conf; $1 update-rc.d fail2ban enable; $1 /etc/init.d/fail2ban restart;"
			fail2banComponent="fail2ban"
		}
		AptUpdating="$1 apt update -y;"
		# pre-install some commonly used software.
		InstallComponents="$1 apt install apt-transport-https ca-certificates cron curl dnsutils dpkg ${fail2banComponent} file lrzsz lsb-release net-tools sudo vim wget -y;"
		# In Debian 9 and former, some certificates are expired.
		DisableCertExpiredCheck="$1 sed -i '/^mozilla\/DST_Root_CA_X3/s/^/!/' /etc/ca-certificates.conf; $1 update-ca-certificates -f;"
		if [[ "$IsCN" == "cn" ]]; then
			# Modify /root/.bashrc to support colorful filename.
			ChangeBashrc="$1 rm -rf /root/.bashrc; $1 wget --no-check-certificate -qO /root/.bashrc '${debianConfFileDirCn}/.bashrc';"
			# Set China DNS server from Tencent Cloud and Alibaba Cloud permanently.
			[[ "$setDns" == "1" ]] && SetDNS="CNResolvHead" DnsChangePermanently="$1 mkdir -p /etc/resolvconf/resolv.conf.d/; $1 wget --no-check-certificate -qO /etc/resolvconf/resolv.conf.d/head '${debianConfFileDirCn}/network/${SetDNS}'; $1 export DEBIAN_FRONTEND=noninteractive; $1 apt-get -y -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold install resolvconf;" || DnsChangePermanently=""
			# Modify logging in welcome information(Message Of The Day) of Debian and make it more pretty.
			[[ "$setMotd" == "1" ]] && ModifyMOTD="$1 rm -rf /etc/update-motd.d/ /etc/motd /run/motd.dynamic; $1 mkdir -p /etc/update-motd.d/; $1 wget --no-check-certificate -qO /etc/update-motd.d/00-header '${debianConfFileDirCn}/updatemotd/00-header'; $1 wget --no-check-certificate -qO /etc/update-motd.d/10-sysinfo '${debianConfFileDirCn}/updatemotd/10-sysinfo'; $1 wget --no-check-certificate -qO /etc/update-motd.d/90-footer '${debianConfFileDirCn}/updatemotd/90-footer'; $1 chmod +x /etc/update-motd.d/00-header; $1 chmod +x /etc/update-motd.d/10-sysinfo; $1 chmod +x /etc/update-motd.d/90-footer;" || ModifyMOTD=""
			[[ "$enableBBR" == "1" ]] && SysctlConfFile="${debianConfFileDirCn}/99-sysctl.conf"
		else
			ChangeBashrc="$1 rm -rf /root/.bashrc; $1 wget --no-check-certificate -qO /root/.bashrc '${debianConfFileDir}/.bashrc';"
			# Set DNS server from Cloudflare and Google permanently, resolved some puzzles about install "resolvconf" component in late command stage of preseed.
			[[ "$setDns" == "1" ]] && SetDNS="NomalResolvHead" DnsChangePermanently="$1 mkdir -p /etc/resolvconf/resolv.conf.d/; $1 wget --no-check-certificate -qO /etc/resolvconf/resolv.conf.d/head '${debianConfFileDir}/network/${SetDNS}'; $1 export DEBIAN_FRONTEND=noninteractive; $1 apt-get -y -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold install resolvconf;" || DnsChangePermanently=""
			[[ "$setMotd" == "1" ]] && ModifyMOTD="$1 rm -rf /etc/update-motd.d/ /etc/motd /run/motd.dynamic; $1 mkdir -p /etc/update-motd.d/; $1 wget --no-check-certificate -qO /etc/update-motd.d/00-header '${debianConfFileDir}/updatemotd/00-header'; $1 wget --no-check-certificate -qO /etc/update-motd.d/10-sysinfo '${debianConfFileDir}/updatemotd/10-sysinfo'; $1 wget --no-check-certificate -qO /etc/update-motd.d/90-footer '${debianConfFileDir}/updatemotd/90-footer'; $1 chmod +x /etc/update-motd.d/00-header; $1 chmod +x /etc/update-motd.d/10-sysinfo; $1 chmod +x /etc/update-motd.d/90-footer;" || ModifyMOTD=""
			[[ "$enableBBR" == "1" ]] && SysctlConfFile="${debianConfFileDir}/99-sysctl.conf"
		fi
		# For multiple interfaces environment, if the interface which is configurated by "auto", regardless of it is plugged by internet cable,
		# Debian/Kali will continuously try to wake and start up it contains with dhcp even timeout.
		# Set up with "allow-hotplug(default setting by Debian/Kali installer)" will skip this problem, but if one interface has more than 1 IP or it will connect to
		# another network bridge, when system restarted, the interfaces' initialization will be failed, in most of VPS environments, the interfaces of machine should be stable,
		# so replace the default from "allow-hotplug" to "auto" for interfaces config method is a better idea?
		[[ "$autoPlugAdapter" == "1" ]] && AutoPlugInterfaces="$1 sed -ri \"s/allow-hotplug $interface4/auto $interface4/g\" $2; $1 sed -ri \"s/allow-hotplug $interface6/auto $interface6/g\" $2;" || AutoPlugInterfaces=""
		# If the network config type of server is DHCP and it have both public IPv4 and IPv6 address,
		# Debian install program even get nerwork config with DHCP, but after log into new system,
		# only the IPv4 of the server has been configurated.
		# so need to write "iface interface inet6 dhcp" to /etc/network/interfaces in preseeding process for Bi-stack machine,
		# to avoid config IPv6 manually after log into new system.
		SupportIPv6orIPv4=""
		ReplaceActualIpPrefix=""
		PreferIPv4Access="$1 sed -i '\$aprecedence ::ffff:0:0/96  100' /etc/gai.conf;"
		if [[ "$IPStackType" == "IPv4Stack" ]]; then
			[[ "$BurnIrregularIpv4Status" == "1" ]] && BurnIrregularIpv4Gate="$1 sed -i '\$a\\\tgateway $actualIp4Gate' $2;"
			# This IPv4Stack machine should be setting as IPv4 network accessing priority.
			SupportIPv6orIPv4="$PreferIPv4Access"
			ReplaceActualIpPrefix="$1 sed -ri \"s/address $ipAddr\/$ipPrefix/address $ipAddr\/$actualIp4Prefix/g\" $2;"
			[[ "$iAddrNum" -ge "2" ]] && {
				writeMultipleIpv4Addresses "$iAddrNum" "$1" ''$2''
				SupportIPv6orIPv4="$SupportMultipleIPv4 $PreferIPv4Access"
			}
		elif [[ "$IPStackType" == "BiStack" ]]; then
			# Enable IPv4 dhcp or static configurations.
			if [[ "$BiStackPreferIpv6Status" == "1" ]]; then
				if [[ "$Network4Config" == "isDHCP" ]]; then
					SupportIPv6orIPv4="$1 sed -i '\$aiface $interface inet dhcp' $2;"
					[[ -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && SupportIPv6orIPv4="$1 sed -i '\$a\ ' $2; $1 sed -i '\$aallow-hotplug $interface4' $2; $1 sed -i '\$aiface $interface4 inet dhcp' $2;"
					ReplaceActualIpPrefix="$1 sed -ri \"s/address $ip6Addr\/$ip6Mask/address $ip6Addr\/$actualIp6Prefix/g\" $2;"
				elif [[ "$Network4Config" == "isStatic" ]]; then
					SupportIPv6orIPv4="$1 sed -i '\$aiface $interface inet static' $2; $1 sed -i '\$a\\\taddress $ipAddr' $2; $1 sed -i '\$a\\\tnetmask $MASK' $2; $1 sed -i '\$a\\\tgateway $GATE' $2; $1 sed -i '\$a\\\tdns-nameservers $ipDNS' $2;"
					[[ -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && SupportIPv6orIPv4="$1 sed -i '\$a\ ' $2; $1 sed -i '\$aallow-hotplug $interface4' $2; $1 sed -i '\$aiface $interface4 inet static' $2; $1 sed -i '\$a\\\taddress $ipAddr' $2; $1 sed -i '\$a\\\tnetmask $MASK' $2; $1 sed -i '\$a\\\tgateway $GATE' $2; $1 sed -i '\$a\\\tdns-nameservers $ipDNS' $2;"
					ReplaceActualIpPrefix="$1 sed -ri \"s/address $ip6Addr\/$ip6Mask/address $ip6Addr\/$actualIp6Prefix/g\" $2; $1 sed -ri \"s/netmask $MASK/netmask $actualIp4Subnet/g\" $2;"
				fi
			else
				[[ "$BurnIrregularIpv4Status" == "1" ]] && BurnIrregularIpv4Gate="$1 sed -i '\$a\\\tgateway $actualIp4Gate' $2;"
				if [[ "$Network6Config" == "isDHCP" ]]; then
					SupportIPv6orIPv4="$1 sed -i '\$aiface $interface inet6 dhcp' $2;"
					[[ -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && SupportIPv6orIPv4="$1 sed -i '\$a\ ' $2; $1 sed -i '\$aallow-hotplug $interface6' $2; $1 sed -i '\$aiface $interface6 inet6 dhcp' $2;"
					ReplaceActualIpPrefix="$1 sed -ri \"s/address $ipAddr\/$ipPrefix/address $ipAddr\/$actualIp4Prefix/g\" $2;"
				elif [[ "$Network6Config" == "isStatic" ]]; then
					SupportIPv6orIPv4="$1 sed -i '\$aiface $interface inet6 static' $2; $1 sed -i '\$a\\\taddress $ip6Addr' $2; $1 sed -i '\$a\\\tnetmask $ip6Mask' $2; $1 sed -i '\$a\\\tgateway $ip6Gate' $2; $1 sed -i '\$a\\\tdns-nameservers $ip6DNS' $2;"
					[[ -n "$interface4" && -n "$interface6" && "$interface4" != "$interface6" ]] && SupportIPv6orIPv4="$1 sed -i '\$a\ ' $2; $1 sed -i '\$aallow-hotplug $interface6' $2; $1 sed -i '\$aiface $interface6 inet6 static' $2; $1 sed -i '\$a\\\taddress $ip6Addr' $2; $1 sed -i '\$a\\\tnetmask $ip6Mask' $2; $1 sed -i '\$a\\\tgateway $ip6Gate' $2; $1 sed -i '\$a\\\tdns-nameservers $ip6DNS' $2;"
					ReplaceActualIpPrefix="$1 sed -ri \"s/address $ipAddr\/$ipPrefix/address $ipAddr\/$actualIp4Prefix/g\" $2; $1 sed -ri \"s/netmask $ip6Mask/netmask $actualIp6Prefix/g\" $2;"
				fi
			fi
			[[ "$iAddrNum" -ge "2" || "$i6AddrNum" -ge "2" ]] && {
				writeMultipleIpv4Addresses "$iAddrNum" "$1" ''$2''
				writeMultipleIpv6Addresses "$i6AddrNum" "$1" ''$2''
				if [[ "$iAddrNum" == "1" || "$i6AddrNum" == "1" ]]; then
					SupportIPv6orIPv4="$SupportMultipleIPv4 $SupportMultipleIPv6 $SupportIPv6orIPv4"
				else
					SupportIPv6orIPv4="$SupportMultipleIPv4 $SupportMultipleIPv6"
				fi
			}
		elif [[ "$IPStackType" == "IPv6Stack" ]]; then
			[[ "$BurnIrregularIpv6Status" == "1" ]] && BurnIrregularIpv6Gate="$1 sed -i '\$a\\\tgateway $ip6Gate' $2;"
			# This IPv6Stack machine has been setting up as IPv6 network accessing priority by default.
			ReplaceActualIpPrefix="$1 sed -ri \"s/address $ip6Addr\/$ip6Mask/address $ip6Addr\/$actualIp6Prefix/g\" $2;"
			[[ "$i6AddrNum" -ge "2" ]] && {
				writeMultipleIpv6Addresses "$i6AddrNum" "$1" ''$2''
				SupportIPv6orIPv4="$SupportMultipleIPv6"
			}
		fi
		# a typical network configuration sample of IPv6 static for Debian:
		# iface eth0 inet static
		#         address 10.0.0.72
		#         netmask 255.255.255.0
		#         gateway 10.0.0.1
		#         dns-nameservers 1.0.0.1 8.4.4.8
		#
		# a typical network configuration sample of IPv6 static for Debian:
		# iface eth0 inet6 static
		#         address 2702:b43c:492a:9d1e:8270:fd59:6de4:20f1
		#         netmask 128
		#         gateway fe80::200:17ff:fe9e:f9d0
		#         dns-nameservers 2606:4700:4700::1001 2001:4860:4860::8844
		[[ "$linux_relese" == 'kali' ]] && {
			ChangeBashrc=""
			# Enable Kali ssh service.
			EnableSSH="$1 update-rc.d ssh enable; $1 /etc/init.d/ssh restart;"
			# Revise terms of license from "Debian" to "Kali" in motd file of "00-header".
			ReviseMOTD="$1 sed -ri 's/Debian/Kali/g' /etc/update-motd.d/00-header;"
			SupportZSH="$1 apt install zsh -y; $1 chsh -s /bin/zsh; $1 rm -rf /root/.bashrc.original;"
		}
		# Write the following configs to "/etc/sysctl.d/99-sysctl.conf", including basic and general network optimization only:
		#
		# net.core.default_qdisc = fq
		# net.ipv4.tcp_congestion_control = bbr
		# net.ipv4.tcp_mtu_probing = 1
		# net.ipv4.tcp_slow_start_after_idle = 0
		#
		# "net.ipv4.tcp_syncookies" is already enabled by default.
		# To enable BBR is only suitable for Debian 11+
		[[ "$enableBBR" == "1" ]] && [[ "$DebianDistNum" -ge "11" || "$linux_relese" == "kali" ]] && {
			[[ "$DebianDistNum" -ge "13" || "$linux_relese" == "kali" ]] && {
				# Debian 13 and later has been removed the integrated file of "99-sysctl.conf" in dir "/etc/sysctl.d/".
				WriteSysctlConf="$1 wget --no-check-certificate -qO $3 '$SysctlConfFile'; $1 chmod +x $3;"
			} || {
				WriteSysctlConf=""
			}
			EnableBBR="$1 sed -i '\$a# --- Core: BBR + fq ---' $3; $1 sed -i '\$anet.core.default_qdisc = fq' $3; $1 sed -i '\$anet.ipv4.tcp_congestion_control = bbr' $3; $1 sed -i -e '\$a\\' -e '' $3; $1 sed -i '\$a# PMTU blackhole tolerance (common with tunnels / some WAN paths)' $3; $1 sed -i '\$anet.ipv4.tcp_mtu_probing = 1' $3; $1 sed -i -e '\$a\\' -e '' $3; $1 sed -i '\$a# avoid slow-start penalty after idle (often helps proxy patterns)' $3; $1 sed -i '\$anet.ipv4.tcp_slow_start_after_idle = 0' $3; $1 systemctl restart systemd-sysctl; $1 sed -i -e '\$a\\' -e '' $3;"
		} || {
			EnableBBR=""
		}
		# For some cloud providers which servers boot from their own grub2 bootloader first by force, not boot from grub in harddisk of our own servers directly,
		# we need to creat a soft link for grub2 from grub1 to make sure the first reboot after installation won't meet a fatal.
		# In this situation, the partition table and filesystem of the newly installed OS must be "mbr" and "ext4".
		# This case has been occurred in these cloud providers such as "app.cloudcone.com", "www.readyidc.com".
		CreateSoftLinkToGrub2FromGrub1="$1 ln -s /boot/grub/ /boot/grub2;"
		# Statement of "grub-pc/timeout" in "preseed.cfg" is only valid for BIOS.
		[[ "$EfiSupport" == "enabled" ]] && SetGrubTimeout="$1 sed -ri 's/GRUB_TIMEOUT=5/GRUB_TIMEOUT=3/g' /etc/default/grub; $1 sed -ri 's/set timeout=5/set timeout=3/g' /boot/grub/grub.cfg;" || SetGrubTimeout=""
		export DebianModifiedProcession="${AptUpdating} ${InstallComponents} ${DisableCertExpiredCheck} ${ChangeBashrc} ${VimSupportCopy} ${VimIndentEolStart} ${ModifyMOTD} ${BurnIrregularIpv4Gate} ${BurnIrregularIpv6Gate} ${SupportIPv6orIPv4} ${ReplaceActualIpPrefix} ${AutoPlugInterfaces} ${EnableSSH} ${ReviseMOTD} ${SupportZSH} ${EnableFail2ban} ${WriteSysctlConf} ${EnableBBR} ${DnsChangePermanently} ${CreateSoftLinkToGrub2FromGrub1} ${SetGrubTimeout}"
	fi
}

# Quote one single-line value for the generated Alpine ash script.
function quoteDdConfigValue() {
	printf "'%s'" "${1//\'/\'\\\'\'}"
}

function writeDebianDdStage() {
	printf '%s\n' "$DDURL" >/tmp/boot/installnet-dd.url &&
	printf '%s\n' "$DEC_CMD" >/tmp/boot/installnet-dd.decoder &&
	printf '%s\n' "$IncDisk" >/tmp/boot/installnet-dd.disk &&
	cat >/tmp/boot/installnet-dd <<'INSTALLNET_DD'
# POSIX ash, including Debian's busybox-udeb without pipefail.
write_dd_image() (
	dd_url=$1
	dd_decoder=$2
	dd_disk=$3
	case "$dd_url" in
		http://?*|https://?*) ;;
		*) echo 'DD: expected an HTTP(S) image URL.' >&2; exit 1 ;;
	esac
	case "$dd_decoder" in
		'gunzip -dc'|xzcat|cat) ;;
		*) echo 'DD: unsupported image decoder.' >&2; exit 1 ;;
	esac
	if ! [ -b "$dd_disk" ] || ! command -v "${dd_decoder%% *}" >/dev/null; then
		echo 'DD: block device or decoder unavailable; image write did not start.' >&2
		exit 1
	fi
	dd_state=$(mktemp -d /tmp/installnet-dd.XXXXXX) || exit 1
	trap 'rm -rf "$dd_state"' 0
	dd_write_failed() {
		if [ -f "$dd_state/write.started" ]; then
			[ -f "$dd_state/write.ok" ] || echo 'DD: disk write or flush failed.' >&2
			printf 'DD: %s may be partially overwritten. Reboot suppressed.\n' "$dd_disk" >&2
		else
			echo 'DD: response, decoder, or write preparation failed before the disk was opened. Reboot suppressed.' >&2
		fi
		exit 1
	}
	trap dd_write_failed HUP INT TERM
	(
		LC_ALL=C wget --no-config --server-response --no-verbose \
			--max-redirect=10 --tries=1 --timeout=30 \
			-o "$dd_state/http" -O - -- "$dd_url" && : >"$dd_state/download.ok"
	) | (
		case "$dd_decoder" in
			'gunzip -dc') gunzip -dc ;;
			xzcat) xzcat ;;
			cat) cat ;;
		esac && : >"$dd_state/decode.ok"
	) | (
		# Buffer one block only. Do not open the disk on an empty response.
		dd of="$dd_state/prefix" bs=64k iflag=fullblock count=1 status=none || exit 1
		[ -s "$dd_state/prefix" ] || exit 1
		# Check the actual GET. Wget can return success for HTTP 300 or
		# 206, and an HTTP-to-FTP redirect may still deliver a body.
		LC_ALL=C awk '/^  HTTP\/[0-9.]+ [0-9][0-9][0-9]( |$)/ { code = $2 }
			END { exit !(code ~ /^2[0-9][0-9]$/ && code != 204 && code != 205 && code != 206) }' \
			"$dd_state/http" || exit 1
		if [ "$(wc -c <"$dd_state/prefix")" -lt 65536 ]; then
			# EOF already arrived. Reject a short stream if a phase failed.
			[ -f "$dd_state/download.ok" ] && [ -f "$dd_state/decode.ok" ] || exit 1
		fi
		: >"$dd_state/write.started" || exit 1
		(
			cat "$dd_state/prefix" && cat && : >"$dd_state/feed.ok"
		) | dd of="$dd_disk" bs=1M iflag=fullblock conv=fsync
		[ "$?" -eq 0 ] && [ -f "$dd_state/feed.ok" ] && : >"$dd_state/write.ok"
	)
	if [ -f "$dd_state/download.ok" ] && [ -f "$dd_state/decode.ok" ] && [ -f "$dd_state/write.ok" ]; then
		exit 0
	fi
	[ -f "$dd_state/download.ok" ] || echo 'DD: download did not complete successfully.' >&2
	[ -f "$dd_state/decode.ok" ] || echo 'DD: decoder did not complete successfully.' >&2
	dd_write_failed
)

# Debian installer only. Locate a Windows startup directory on this disk.
configure_dd_ntfs() (
	dd_parts=$(list-devices partition) || exit 1
	dd_mount=$(mktemp -d /tmp/installnet-ntfs.XXXXXX) || exit 1
	trap 'rmdir "$dd_mount"' 0
	dd_ntfs_failed=0
	for dd_part in $dd_parts; do
		case "$dd_part" in
			"$disk"[0-9]*|"$disk"p[0-9]*) ;;
			*) continue ;;
		esac
		[ "$(blkid -c /dev/null -s TYPE -o value "$dd_part")" = ntfs ] || continue
		if ! ntfs-3g "$dd_part" "$dd_mount"; then
			dd_ntfs_failed=1
			continue
		fi
		dd_startup=
		for dd_dir in "$dd_mount/ProgramData/Microsoft/Windows/Start Menu/Programs/"[Ss]tartup; do
			if [ -d "$dd_dir" ]; then dd_startup=$dd_dir; break; fi
		done
		if [ -n "$dd_startup" ]; then
			dd_copy=0
			cp -f /net.bat "$dd_startup/net.bat" || dd_copy=$?
			umount "$dd_mount" || exit 1
			exit "$dd_copy"
		fi
		[ ! -d "$dd_mount/Windows" ] || dd_ntfs_failed=1
		umount "$dd_mount" || exit 1
	done
	exit "$dd_ntfs_failed"
)

IFS= read -r url </installnet-dd.url || exit 1
IFS= read -r decoder </installnet-dd.decoder || exit 1
IFS= read -r disk </installnet-dd.disk || exit 1
if ! list-devices disk | grep -Fxq -- "$disk"; then
	echo 'DD: configured disk is not in the installer disk list. Reboot suppressed.' >&2
	exit 1
fi
# Anna resolves the proper installer dependencies (including the FUSE version).
if ! anna-install wget-udeb ntfs-3g-udeb || ! command -v ntfs-3g >/dev/null; then
	echo 'DD: installer packages unavailable; image write did not start.' >&2
	exit 1
fi
write_dd_image "$url" "$decoder" "$disk" || exit 1
if ! blockdev --rereadpt "$disk" || ! udevadm settle --timeout=30 || ! configure_dd_ntfs; then
	echo 'DD: image written, but partition refresh or NTFS setup failed. Reboot suppressed.' >&2
	exit 1
fi
# The preseed hook keeps partman blocked while reboot is pending or on failure.
/sbin/reboot
INSTALLNET_DD
}

function DebianPreseedProcess() {
	if [[ "$setAutoConfig" == "1" ]]; then
		# Debian security mirror of Tsinghua University: https://mirrors.tuna.tsinghua.edu.cn/help/debian/
		if [[ "$linux_relese" == 'debian' ]]; then
			[[ "$IsCN" == "cn" ]] && debianSecurityMirror="mirrors.tuna.tsinghua.edu.cn" || debianSecurityMirror="security.debian.org"
		fi
		# Debian linux cloud kernel only include drivers of network adapter can reduce resource usage for most virtual servers.
		# If target system need to set a raid recipe, to make sure to support more disk controllers, cloud kernel should not be installed.
		# Reference: https://docs.software-univention.de/installation-4.4.pdf
		#            https://unix.stackexchange.com/questions/639608/difference-between-debians-linux-image-cloud-amd64-and-linux-image-amd64
		addCloudKernelCmd="d-i base-installer/kernel/image string"
		if [[ "$setCloudKernel" == "" ]]; then
			[[ -n "$virtWhat" ]] && {
				[[ "$linux_relese" == 'debian' && "$DebianDistNum" -ge "11" || "$linux_relese" == 'kali' ]] && AddCloudKernel="$addCloudKernelCmd linux-image-cloud-$VER" || AddCloudKernel=""
			}
		elif [[ "$setCloudKernel" == "1" ]]; then
			[[ "$linux_relese" == 'debian' && "$DebianDistNum" -ge "11" || "$linux_relese" == 'kali' ]] && AddCloudKernel="$addCloudKernelCmd linux-image-cloud-$VER" || AddCloudKernel=""
		fi
		# Despite VMware and Virtualbox are some kinds of virtualizations but Cloud kernel isn't suitable for them otherwise Debian series will meet a fatal when booting into the newly installed system.
		[[ -n "$setRaid" || "$ddMode" == '1' || -n $(echo $virtWhat | grep -io 'vmware\|virtualbox') ]] && AddCloudKernel=""
		ddWindowsEarlyCommandsOfAnna='anna-install wget-udeb ntfs-3g-udeb'
		tmpDdWinsEarlyCommandsOfAnna="$ddWindowsEarlyCommandsOfAnna"
		# Debian 11 and former versions couldn't accept irregular IPv6 format configs, they can only be recognized by Debian 12+ and Kali, dd mode(base system is Debian 12) prefer IPv4 to config network.
		if [[ "$BiStackPreferIpv6Status" == "1" ]]; then
			if [[ "$interfacesNum" -ge "2" ]] || [[ "$linux_relese" == 'debian' && "$DebianDistNum" -le "11" ]] || [[ "$ddMode" == '1' ]]; then
				BiStackPreferIpv6Status=""
				BurnIrregularIpv6Status=""
				BurnIrregularIpv4Status='1'
				interfaceSelect="$interface4"
			fi
		fi
		# A valid method to add an irregular gateway by force:
		# This method aims to hack IPv4 network service and add IPv4 route by force in busybox, so we need to assign "none" for "d-i netcfg/get_gateway string" to avoid Debian installer report "unreachable gateway",
		# don't forget to write IPv4 gateway back in "d-i preseed/late_command" stage.
		# Reference: https://lab.civicrm.org/infra/ops/blob/master/ansible/roles/kvm-server/templates/etc/preseeds/host/preseed.cfg
		#
		# Reserved empty variables for engineering debugging, if you are not known them well, don't uncomment with them!
		# BurnIrregularIpv4Status='1'
		# ipPrefix=""
		# MASK=""
		[[ "$Network4Config" == "isDHCP" ]] && BurnIrregularIpv4Status='0'
		[[ "$BurnIrregularIpv4Status" == "1" ]] && {
			actualIp4Gate="$GATE"
			GATE="none"
			if [[ "$IPStackType" == "IPv4Stack" ]]; then
				writeDnsByForce='echo '\''nameserver '$ipDNS1''\'' > /etc/resolv.conf && echo '\''nameserver '$ipDNS2''\'' >> /etc/resolv.conf'
			elif [[ "$IPStackType" == "BiStack" ]]; then
				writeDnsByForce='echo '\''nameserver '$ipDNS1''\'' > /etc/resolv.conf && echo '\''nameserver '$ip6DNS1''\'' >> /etc/resolv.conf && echo '\''nameserver '$ipDNS2''\'' >> /etc/resolv.conf && echo '\''nameserver '$ip6DNS2''\'' >> /etc/resolv.conf'
			fi
			# If subnet of some machines of IPv4 config is "32"(255.255.255.255) means the intranet range is smallest, just including the server itself,
			# the "onlink" must be included in command of adding gateway(route) by force via soft hack, for example:
			#
			# ip route add default via 10.0.0.1 dev eth0 onlink
			#
			# to tell the networking service that the gateway of "10.0.0.1" will serve the device of network adapter "eth0" via "onlink" by IPv4 stack protocol
			# because "onlink" stipulates networking to establish a connection from local to gateway by "arp" directly without creating any area of intranet.
			[[ "$ddMode" == '0' ]] && tmpDdWinsEarlyCommandsOfAnna=''
			BurnIrregularIpv4ByForce=$(echo -e 'd-i preseed/early_command string ip link set dev '$interface4' up; ip addr add '$IPv4'/'$ipPrefix' dev '$interface4'; echo "(ip route add '$actualIp4Gate' dev '$interface4' || true) && (ip route add default via '$actualIp4Gate' dev '$interface4' onlink || true) && '$writeDnsByForce'" > /bin/ethdetect; echo "(test -x /bin/ethdetect && /bin/ethdetect) || true" >> /usr/share/debconf/confmodule; '$tmpDdWinsEarlyCommandsOfAnna'')
		}
		# Prefer to use IPv4 stack to config networking.
		if [[ "$IPStackType" == "IPv4Stack" ]] || [[ "$IPStackType" == "BiStack" && "$BiStackPreferIpv6Status" != "1" ]]; then
			[[ "$Network4Config" == "isStatic" ]] && NetConfigManually=$(echo -e "d-i netcfg/disable_autoconfig boolean true\nd-i netcfg/dhcp_failed note\nd-i netcfg/dhcp_options select Configure network manually\nd-i netcfg/get_ipaddress string $IPv4\nd-i netcfg/get_netmask string $MASK\nd-i netcfg/get_gateway string $GATE\nd-i netcfg/get_nameservers string $ipDNS\nd-i netcfg/no_default_route boolean true\nd-i netcfg/confirm_static boolean true") || NetConfigManually=""
			# Prefer to use IPv6 stack to configure network because Debian 12 supports public IPv6 address with private gateway like "fe80::1" and works well,
			# if IPv4 configuration of one BiStack server has public IPv4 and private gateway like "172.31.1.1" because this case will cause Debian installer notices "unreachable gateway".
		elif [[ "$IPStackType" == "IPv6Stack" ]] || [[ "$IPStackType" == "BiStack" && "$BiStackPreferIpv6Status" == "1" ]]; then
			[[ "$Network6Config" == "isStatic" ]] && NetConfigManually=$(echo -e "d-i netcfg/disable_autoconfig boolean true\nd-i netcfg/dhcp_failed note\nd-i netcfg/dhcp_options select Configure network manually\nd-i netcfg/get_ipaddress string $ip6Addr\nd-i netcfg/get_netmask string $ip6Subnet\nd-i netcfg/get_gateway string $ip6Gate\nd-i netcfg/get_nameservers string $ip6DNS\nd-i netcfg/no_default_route boolean true\nd-i netcfg/confirm_static boolean true") || NetConfigManually=""
		fi
		# The similar principle as hacking IPv4.
		[[ "$BurnIrregularIpv6Status" == "1" ]] && {
			writeDnsByForce='echo '\''nameserver '$ip6DNS1''\'' > /etc/resolv.conf && echo '\''nameserver '$ip6DNS2''\'' >> /etc/resolv.conf'
			BurnIrregularIpv6ByForce=$(echo -e 'd-i preseed/early_command string ip link set dev '$interface6' up; ip -6 addr add '$ip6Addr'/'$actualIp6Prefix' dev '$interface6'; echo "(ip -6 route add '$ip6Gate' dev '$interface6' || true) && (ip -6 route add default via '$ip6Gate' dev '$interface6' onlink || true) && '$writeDnsByForce'" > /bin/ethdetect; echo "(test -x /bin/ethdetect && /bin/ethdetect) || true" >> /usr/share/debconf/confmodule;')
			NetConfigManually=$(echo -e "d-i netcfg/disable_autoconfig boolean true\nd-i netcfg/dhcp_failed note\nd-i netcfg/dhcp_options select Configure network manually\nd-i netcfg/get_ipaddress string $ip6Addr\nd-i netcfg/get_netmask string $ip6Subnet\nd-i netcfg/get_gateway string none\nd-i netcfg/get_nameservers string $ip6DNS\nd-i netcfg/no_default_route boolean true\nd-i netcfg/confirm_static boolean true")
		}
		# Debian installer can only identify the full IPv6 address of IPv6 mask,
		# so we need to covert IPv6 prefix shortening from "0-128" to whole IPv6 address.
		# The result of "$ip6Subnet" is calculated by function "ipv6SubnetCalc".
		#
		# Manually network setting configurations, including:
		# d-i netcfg/disable_autoconfig boolean true
		# d-i netcfg/dhcp_failed note
		# d-i netcfg/dhcp_options select Configure network manually
		# d-i netcfg/get_ipaddress string $IPv4/$ip6Addr
		# d-i netcfg/get_netmask string $MASK/$ip6Subnet
		# d-i netcfg/get_gateway string $GATE/$ip6Gate
		# d-i netcfg/get_nameservers string $ipDNS/$ip6DNS
		# d-i netcfg/no_default_route boolean true
		# d-i netcfg/confirm_static boolean true
		DebianModifiedPreseed "in-target" "/etc/network/interfaces" "/etc/sysctl.d/99-sysctl.conf"
		cat >/tmp/boot/preseed.cfg <<EOF
### Unattended Installation
d-i auto-install/enable boolean true
d-i debconf/priority select critical

### Localization
d-i debian-installer/locale string en_US.UTF-8
d-i debian-installer/country string US
d-i debian-installer/language string en
d-i debian-installer/allow_unauthenticated boolean true
d-i console-setup/layoutcode string us
d-i keyboard-configuration/xkb-keymap string us

### Low memory mode
d-i lowmem/low note

### Select security, updates and backports
d-i apt-setup/services-select multiselect security, updates

### Configure source repositories
d-i apt-setup/enable-source-repositories boolean true

### Security setup
d-i apt-setup/security_host string ${debianSecurityMirror}

### Config contrib, non-free and non-free firmware
d-i apt-setup/contrib boolean true
d-i apt-setup/non-free boolean true
d-i apt-setup/non-free-firmware boolean true

### Disable CD-rom automatic scan
d-i apt-setup/cdrom/set-first boolean false
d-i apt-setup/cdrom/set-next boolean false
d-i apt-setup/cdrom/set-failed boolean false

### Configure cloud kernel
${AddCloudKernel}

### Network configuration
d-i netcfg/choose_interface select $interfaceSelect
${NetConfigManually}
d-i hw-detect/load_firmware boolean true
${BurnIrregularIpv4ByForce}
${BurnIrregularIpv6ByForce}

### Mirror settings
d-i mirror/country string manual
d-i mirror/http/hostname string $MirrorHost
d-i mirror/http/directory string $MirrorFolder

### Account setup
d-i passwd/root-login boolean true
d-i passwd/make-user boolean false
d-i passwd/root-password-crypted password ${myPASSWORD}
d-i user-setup/allow-password-weak boolean true
d-i user-setup/encrypt-home boolean false

### Clock and time zone setup
d-i clock-setup/utc boolean true
d-i time/zone string ${TimeZone}
d-i clock-setup/ntp boolean true
d-i clock-setup/ntp-server string ntp.nict.jp

EOF
		if [[ "$ddMode" == 1 ]]; then
			writeDebianDdStage || exit 1
			cat >>/tmp/boot/preseed.cfg <<EOF
### Raw image installation
d-i preseed/early_command string ${ddWindowsEarlyCommandsOfAnna}
d-i partman/early_command string /bin/sh /installnet-dd; while :; do sleep 3600; done

EOF
		else
			printf 'd-i partman/early_command string ( %s ) || { while :; do sleep 3600; done; }\n' "$PartmanEarlyCommand" >>/tmp/boot/preseed.cfg
		fi
		cat >>/tmp/boot/preseed.cfg <<EOF

### Partitioning
# Leave existing LVM/MD removal decisions to partman. An array or VG may
# include disks outside the installation scope.
d-i partman-lvm/confirm boolean true
d-i partman-lvm/confirm_nooverwrite boolean true
d-i partman-partitioning/confirm_write_new_label boolean true
d-i partman/choose_partition select finish
d-i partman/confirm boolean true
d-i partman/confirm_nooverwrite boolean true
${defaultFileSystem}
d-i partman/mount_style select uuid
${FormatDisk}

### Package selection
tasksel tasksel/first multiselect minimal
d-i pkgsel/include string openssh-server

# Automatic updates are not applied, everything is updated manually.
d-i pkgsel/update-policy select none
d-i pkgsel/upgrade select none

### Disable to upload developer statistics anonymously
popularity-contest popularity-contest/participate boolean false

### Grub
d-i grub-installer/only_debian boolean true
d-i grub-installer/with_other_os boolean true
d-i grub-installer/bootdev string ${StorageBootDisks}
d-i grub-installer/force-efi-extra-removable boolean true
d-i debian-installer/add-kernel-opts string net.ifnames=0 biosdevname=0 ipv6.disable=1 ${serialConsolePropertiesForGrub}
grub-pc grub-pc/hidden_timeout boolean false
grub-pc grub-pc/timeout string 3

### Shutdown machine
d-i finish-install/reboot_in_progress note
d-i debian-installer/exit/reboot boolean true

### Write preseed
d-i preseed/late_command string	\
sed -ri 's/^#?Port.*/Port ${sshPORT}/g' /target/etc/ssh/sshd_config; \
sed -ri 's/^#?PermitRootLogin.*/PermitRootLogin yes/g' /target/etc/ssh/sshd_config; \
sed -ri 's/^#?PasswordAuthentication.*/PasswordAuthentication yes/g' /target/etc/ssh/sshd_config; \
echo '@reboot root cat /etc/run.sh 2>/dev/null |base64 -d >/tmp/run.sh; rm -rf /etc/run.sh; sed -i /^@reboot/d /etc/crontab; bash /tmp/run.sh' >>/target/etc/crontab; \
echo '' >>/target/etc/crontab; \
echo '${setCMD}' >/target/etc/run.sh; \
${DebianModifiedProcession}
EOF
	fi
}

# The parameter which be passed into the function after 10th order must be included with "{}".
# The installer and the Alpine programs below are released as one reviewed version.
function unpackInstallNetAlpinePayload() {
    if ! ( set -o pipefail; base64 -d <<'INSTALLNET_ALPINE_PAYLOAD' | tar -xzf - -C "$1"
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
y+PgT/f89/1YgJ4n/9uNelH+XyvPf0v5v5T/S/m/lP9ny//nGIDmVILV92EOegEV4aoMSnV70lTh
KA1MS42i1ChKjaLUKN5Z/rev1v6z3W5O23+2S/8vpfxfyv+l/F/K/+Vtr1IYL4XxUhgvhfFye/+9
fx5z90sn+V79v7XaDXvK/3ujXcr/n7j8v5Da61IdNMWmLwE0m7XGgWNdWhP44GKm5AYHmKJkL2A9
B+MTYKJDKRZ9ArKouoajaWDY5yDvxJMxCfpKImVNeXFIu0+kbqvQxRhxEQkvJkWIl8HckMd44UVC
YoYsbIKkBwQRGbXLUUESjr1+rLzRSqqsDZORv6DSQKgdTxLQUHyvP6UEalI2yL8pouxpFTIKaFWi
o33tspPWZlRNp/tpBDwCr8EYskTbWMaMuMe+gpeKVLqdptsrtQ/pOu2iMjXProUU3sTQ0+zInYzG
c8Tw7J3S96gYCGfqOVP/MNcAJZQ+2v2bPltrNO8zKz5xxiRIUYb+EDgHs+v14ovRET4XU/EJKLKQ
Sg7gq1kiyG/AGah8fMLqrF5lt25JUQb4ei8nVtkeewb/fkqUin+6hhTIDeRZCYiCftdI+mPDuqXk
IZiNJ9Ay10KeEVvisljthRThFOT1C0GeuBeH7AaDVFwGBV2TmfmY+6jXcCfmF5Sbz9CKRIcC20HM
79052Lp3r2vcERzUoM78tVVDPnUA7cDaBETi0zNfoTTXzIl6i8s43VGVZKYU1kQmkHBRulgpBb+P
Sf67ev9frTW7UbT/qK+X9h+l/FfKf6X8V8p/77IHrDArbvB+wI3c+ULn1DpeyqOlPPqRyqM/FhFz
tvx3pef/a6216fjvrfL8v5T/SvmvlP9+1PLfpW78Kexytrrvxf3MHPcyeyi06X4zSEjL5YBVX8ln
ypkKCWUokd0WghK6d4nCY3RKcjoZMRdooybcZZGbFjyrTx2vpFJKTXODghKIZhhEGM13jfKYD6Dt
Q6gH/awoR0mpTKKw5sEhsKEhA84nLSYwm+8EhxPkdFiHbIrAn/ik1hTjLjktwaSYAmoig1pVsMjB
U8iUYIO8VDoWQUdZKGyJI1cQmYw5bpV8tN4ZOEENad8S8E30B4UjgYPG2J2hoCn25rd/9+Z3//7N
b//pze/+9s3v/vm7P/1fb37zv9/87u/f/PYf4fHN7/7uX//m77/73/+FWvV//+Ifvvur3333P//D
v/zlP7z54z8XMtibP/6Pb37z5yLXm9/85Zvf/vmb3/z1m9/8Cf34h3/5r3/83Z/87Xf/7k/lq9/+
GVWffhTKXmI6KGOFI4G9JRy7oO8bFORlG7Iuwhd9c5IMzA1zaae1tNFY2mqpH/bSztrSxvrS7S36
sbW0eVu+2lyjH82ljTsq5a6V75Dv/t3f/L/f/U2hE9789i/u/Ns//+mb3/7Vm9/9D+yp3/7dv/7Z
P/7r3/63f/vn//DmN3/35jf/GVr23X//p+/+059mvpXU0ANxIDsvOMRpXrn7mVL7KrWvUvsqN/jf
j/53Jf5fWnjZs9z/L/W/Uv8r9b9S//ue9b8PYW1Sip6l6FmKnp+o/PfB/X+07PZaUf5rt8v4z6X8
V8p/pfxXyn/v0ePHTBHxHWxE3pcnjlJ0LEXHUnT8PkTHWfLfFft/aK21SvuPUv4r5b9S/ivlv9La
t5TcSsmtlNzKT/kpP+Wn/JSf8lN+yk/5KT/lp/yUn/JTfspP+Sk/5af8lJ/yU37KT/kpP+Wn/JSf
y3z+PxZTAWAA4AEA
INSTALLNET_ALPINE_PAYLOAD
    ); then
        echo 'Unable to unpack the embedded Alpine second stage.' >&2
        return 1
    fi
}

function alpineInstallOrDdAdditionalFiles() {
	AlpineInitFile="$1"
	AlpineDnsFile="$2"
	AlpineMotd="$3"
	AlpineInitFileName="alpineConf.start"
	if [[ "$targetRelese" == 'Ubuntu' ]]; then
		if [[ "$ubuntuArchitecture" == "amd64" ]]; then
			targetLinuxMirror="$4"
			targetLinuxSecurityMirror="${10}"
		elif [[ "$ubuntuArchitecture" == "arm64" ]]; then
			targetLinuxMirror="$5"
			targetLinuxSecurityMirror="$5"
		fi
		AlpineInitFile="$6"
		AlpineInitFileName="ubuntuConf.start"
		[[ "$setIPv6" == "0" ]] && setIPv6="0" || setIPv6="1"
	elif [[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]]; then
		AlpineInitFile="$9"
		AlpineInitFileName="rhelConf.start"
		[[ "$setIPv6" == "0" ]] && setIPv6="0" || setIPv6="1"
	elif [[ "$targetRelese" == 'Windows' ]]; then
		AlpineInitFile="$7"
		AlpineInitFileName="windowsConf.start"
		windowsStaticConfigCmd="$8"
	fi
}

# $1 is the original URL. The downloader must use it again after boot.
function verifyUrlValidationOfDdImages() {
	local url="$1" authority probe status path candidate
	case "$url" in
		http://*|https://*) ;;
		*) printf '\n[Error] DD image URL must use HTTP or HTTPS.\n' >&2; exit 1 ;;
	esac
	authority=${url#*://}
	authority=${authority%%[/?#]*}
	if [[ -z "$authority" || "$url" == *[[:space:][:cntrl:]]* || "$url" == *\\* ]]; then
		printf '\n[Error] Invalid DD image URL. Encode spaces and other unsafe characters.\n' >&2
		exit 1
	fi
	# Send GET for signed or GET-only URLs, but receive only response headers.
	if ! probe=$(curl -q --silent --show-error --fail --location --max-redirs 10 \
		--proto '=http,https' --proto-redir '=http,https' --globoff \
		--head --request GET --connect-timeout 10 --max-time 30 \
		--output /dev/null --write-out '%{http_code} %{url_effective}' -- "$url"); then
		printf '\n[Error] DD image URL or its redirects could not be reached.\n' >&2
		exit 1
	fi
	status=${probe%% *}
	case "$status" in
		204|205|206) printf '\n[Error] DD image URL did not return the complete image (HTTP %s).\n' "$status" >&2; exit 1 ;;
		2[0-9][0-9]) ;;
		*) printf '\n[Error] DD image URL returned HTTP %s.\n' "$status" >&2; exit 1 ;;
	esac
	DDURL="$url"
	DD_EFFECTIVE_URL=${probe#* }
	DEC_CMD=''
	for candidate in "$DDURL" "$DD_EFFECTIVE_URL"; do
		path=${candidate%%[?#]*}
		path=${path#*://}
		case "$path" in
			*/*.[gG][zZ]) DEC_CMD='gunzip -dc' ;;
			*/*.[xX][zZ]) DEC_CMD='xzcat' ;;
			*/*.[rR][aA][wW]|*/*.[iI][mM][gG]|*/*.[dD][dD]) DEC_CMD='cat' ;;
		esac
		[[ -n "$DEC_CMD" ]] && break
		# Preserve -filetype as a fallback for an opaque original URL.
		case "$setFileType" in
			gz) DEC_CMD='gunzip -dc'; break ;;
			xz) DEC_CMD='xzcat'; break ;;
			raw) DEC_CMD='cat'; break ;;
		esac
	done
	if [[ -z "$DEC_CMD" ]]; then
		printf '\n[Error] Unknown DD image format. Use -filetype gz, xz, or raw.\n' >&2
		exit 1
	fi
}

validateStorageIntent "${Relese:-Debian}" || exit 1
if [[ "$checkDisksOnly" == 1 ]]; then
    linux_relese=${Relese:-Debian}
    linux_relese=${linux_relese,,}
    checkEfi /sys/firmware/efi
    prepareStorage || exit 1
    printf 'Firmware: %s\n' "$([[ "$EfiSupport" == enabled ]] && echo UEFI || echo BIOS)"
    if [[ "$setNetbootXyz" == 1 ]]; then
        echo 'netboot.xyz has no preset disk target.'
    elif [[ -n "$setRaid" ]]; then
        printf 'RAID %s will repartition these disks: %s\n' "$setRaid" "$AllDisks"
        printf 'Layout: %s, /boot on RAID 1, / on RAID %s\n' "$diskLabel" "$setRaid"
        [[ "$EfiSupport" != enabled ]] || echo 'UEFI uses a separate EFI System Partition.'
    elif [[ "$setDisk" == all && "$linux_relese" != debian && "$linux_relese" != kali ]]; then
        printf 'Disks selected for partitioning: %s\n' "$AllDisks"
    else
        printf 'Disk selected for partitioning: %s\n' "$IncDisk"
    fi
    exit 0
fi
checkSys

# Get the name of network adapter($interface).
# [[ -z "$interface" ]] && interface=`getInterface "$CurrentOS"
# Try to enable IPv4 by DHCP
# timeout 5 dhclient -4 $interface
# Try to enable IPv6 by DHCP
# timeout 5 dhclient -6 $interface

# IPv4 and IPv6 DNS check servers from OpenDNS, Quad9, Verisign and TWNIC.
checkIpv4OrIpv6 "$ipAddr" "$ip6Addr" "208.67.220.220" "9.9.9.9" "64.6.65.6" "101.102.103.104" "2620:0:ccc::2" "2620:fe::9" "2620:74:1b::1:1" "2001:de4::101"

# Youtube, Instagram, Wikipedia and BBC are all have public IPv4 and IPv6 address and are also banned in mainland of China.
checkCN "$IPStackType" "www.youtube.com" "www.instagram.com" "www.wikipedia.org" "bbc.com"

checkEfi "/sys/firmware/efi"

checkVirt

if [[ "$sshPORT" ]]; then
	if [[ ! ${sshPORT} -ge "1" ]] || [[ ! ${sshPORT} -le "65535" ]] || [[ $(grep '^[[:digit:]]*$' <<<'${sshPORT}') ]]; then
		sshPORT='22'
	fi
else
	sshPORT=$(grep -Ei "^port|^#port" /etc/ssh/sshd_config | head -n 1 | awk -F' ' '{print $2}')
	[[ "$sshPORT" == "" ]] && sshPORT=$(netstat -anp | grep -i 'sshd: root' | grep -iw 'tcp' | awk '{print $4}' | head -n 1 | cut -d':' -f'2')
	[[ "$sshPORT" == "" ]] && sshPORT=$(netstat -anp | grep -i 'sshd: root' | grep -iw 'tcp6' | awk '{print $4}' | head -n 1 | awk -F':' '{print $NF}')
	if [[ "$sshPORT" == "" ]] || [[ ! ${sshPORT} -ge "1" ]] || [[ ! ${sshPORT} -le "65535" ]] || [[ $(grep '^[[:digit:]]*$' <<<'${sshPORT}') ]]; then
		sshPORT='22'
	fi
fi

[[ -n "$Relese" ]] || Relese='Debian'
linux_relese=$(echo "$Relese" | sed 's/\ //g' | sed -r 's/(.*)/\L\1/')

[[ -z "$tmpDIST" ]] && {
	[ "$Relese" == 'Debian' ] && tmpDIST='13'
	[ "$Relese" == 'Kali' ] && tmpDIST='rolling'
	[ "$Relese" == 'AlpineLinux' ] && tmpDIST='edge'
	[ "$Relese" == 'CentOS' ] && tmpDIST='9'
	[ "$Relese" == 'RockyLinux' ] && tmpDIST='9'
	[ "$Relese" == 'AlmaLinux' ] && tmpDIST='9'
	[ "$Relese" == 'Fedora' ] && tmpDIST='45'
}
[[ -z "$finalDIST" ]] && {
	[ "$targetRelese" == 'Ubuntu' ] && finalDIST='22.04'
	[ "$targetRelese" == 'Windows' ] && finalDIST='11'
}

checkVER
if [[ -n "$tmpDIST" ]]; then
	checkDIST
fi

if [[ "$loaderMode" == "0" ]]; then
	if ! checkGrub "/boot/grub/" "/boot/grub2/" "/etc/" "grub.cfg" "grub.conf" "/boot/efi/EFI/"; then
		echo -ne "\n[${red}Error${plain}] No usable GRUB configuration found. Use --loader to export the boot files.\n"
		exit 1
	fi
	checkConsole "$VER"
fi

clear

[[ ! -d "/tmp/" ]] && mkdir /tmp

[[ -n "$aliyundunProcess" ]] && {
	echo -ne "\n[${red}Warning${plain}] ${blue}AliYunDun${plain} is detected on your server, the components will be removed compeletely because they may obstruct the following flow. \n"
}

# Disable SELinux
[[ -f /etc/selinux/config ]] && {
	SELinuxStatus=$(sestatus -v | grep -i "selinux status:" | grep "enabled")
	[[ "$SELinuxStatus" != "" ]] && {
		echo -ne "\n${aoiBlue}# Disabling SELinux${plain}\n"
		setenforce 0 2>/dev/null
		echo -e "\nSuccess"
	}
}

# RAM of RedHat series is 2.2GB required at least for native install, for dd is 512MB.
[[ "$setNetbootXyz" == "0" ]] && {
	checkMem "$linux_relese" "$RedHatSeries" "$targetRelese"
	Add_OPTION="$Add_OPTION $lowmemLevel"
	checkDIST
}

[[ -n "$TotalMem" ]] && {
	echo -ne "\n${aoiBlue}# System Memory${plain}\n"
	echo -e "\n${TotalMem} MB"
}

[[ -n "$showAllVirts" ]] && {
	echo -ne "\n${aoiBlue}# Virtualization and Manufacturer${plain}\n"
	echo -e "\n${showAllVirts}"
}

[[ "$lowMemMode" == '1' || "$useCloudImage" == "1" ]] && {
	detectCloudinit
	if [[ "$linux_relese" == 'rockylinux' || "$linux_relese" == 'almalinux' || "$linux_relese" == 'centos' ]]; then
		if [[ "$RedHatSeries" == "7" ]]; then
			echo -ne "\n[${red}Error${plain}] There were not suitable Cloud Images for ${yellow}$Relese $RedHatSeries${plain}!\n"
			exit 1
		fi
		if [[ "$RedHatSeries" == "8" ]]; then
			targetRelese='Rocky'
			# Cloud images of Redhat 8 series could not accept any parameter of IPv6 from cloud init, this is an awful release because of higher memory requirement for installation and execution, worse compatibility. Anyone should abandon it in principle.
			[[ "$IPStackType" != "IPv4Stack" || "$internalCloudinitStatus" == "1" ]] && {
				if [[ "$IPStackType" != "IPv4Stack" ]]; then
					echo -ne "\n[${red}Error${plain}] Cloud Image of ${yellow}$targetRelese $RedHatSeries${plain} doesn't support ${blue}$IPStackType${plain} network!\n"
				elif [[ "$internalCloudinitStatus" == "1" ]]; then
					echo -ne "\n[${red}Error${plain}] Due to internal Cloud Init configurations existed on ${underLine}$cloudinitCdDrive${plain}, installation of $targetRelese $RedHatSeries will meet a fatal!\n"
				fi
				RedHatSeries="$(($RedHatSeries + 1))"
				echo -ne "\nTry to install ${yellow}AlmaLinux $RedHatSeries${plain} or ${yellow}Rocky $RedHatSeries${plain} instead.\n"
				exit 1
			}
		fi
		if [[ "$linux_relese" == 'centos' && "$RedHatSeries" -ge "9" ]]; then
			targetRelese='AlmaLinux'
		elif [[ "$RedHatSeries" -ge "9" ]]; then
			if [[ "$linux_relese" == 'almalinux' ]]; then
				targetRelese='AlmaLinux'
			elif [[ "$linux_relese" == 'rockylinux' ]]; then
				targetRelese='Rocky'
			fi
		fi
		ddMode='1'
	fi
}

[[ "$ddMode" == '1' ]] && {
	if [[ "$targetRelese" == 'Ubuntu' ]] || [[ "$targetRelese" == 'Windows' ]] || [[ "$targetRelese" == 'AlmaLinux' ]] || [[ "$targetRelese" == 'Rocky' ]]; then
		Relese='AlpineLinux'
		tmpDIST='edge'
		if [[ "$targetRelese" == 'Windows' ]]; then
			[[ "$VER" == "aarch64" || "$VER" == "arm64" ]] && {
				echo -ne "\n[${red}Error${plain}] ${targetRelese} doesn't support ${VER} architecture.\n"
				exit 1
			}
		fi
	else
		Relese='Debian'
		tmpDIST='13'
	fi
	linux_relese=$(echo "$Relese" | sed 's/\ //g' | sed -r 's/(.*)/\L\1/')
	checkVER
	checkDIST
}

[[ -z "$LinuxMirror" ]] && {
	echo -ne "\n[${red}Error${plain}] Invaild mirror! \n"
	[ "$Relese" == 'Debian' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://www.debian.org/mirror/list\n\n"
	[ "$Relese" == 'Ubuntu' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://launchpad.net/ubuntu/+archivemirrors\n\n"
	[ "$Relese" == 'Kali' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://http.kali.org/README.mirrorlist\n\n"
	[ "$Relese" == 'AlpineLinux' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://mirrors.alpinelinux.org/\n\n"
	[ "$Relese" == 'CentOS' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://www.centos.org/download/mirrors/\n\n"
	[ "$Relese" == 'RockyLinux' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://mirrors.rockylinux.org/mirrormanager/mirrors\n\n"
	[ "$Relese" == 'AlmaLinux' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://mirrors.almalinux.org/\n\n"
	[ "$Relese" == 'Fedora' ] && echo -ne "${yellow}Please check mirror lists:${plain} https://mirrors.fedoraproject.org/\n\n"
	# bash $0 error
	exit 1
}

echo -ne "\n${aoiBlue}# Check Dependence${plain}\n\n"

dependence awk,basename,cat,cpio,curl,cut,dirname,file,find,grep,gzip,iconv,ip,lsblk,openssl,sed,wget

ipDNS1=$(echo $ipDNS | cut -d ' ' -f 1)
ipDNS2=$(echo $ipDNS | cut -d ' ' -f 2)
ip6DNS1=$(echo $ip6DNS | cut -d ' ' -f 1)
ip6DNS2=$(echo $ip6DNS | cut -d ' ' -f 2)
ipDNS=$(checkDNS "$ipDNS")
ip6DNS=$(checkDNS "$ip6DNS")

if [[ -n "$ipAddr" && -n "$ipMask" && -n "$ipGate" ]] && [[ -z "$ip6Addr" && -z "$ip6Mask" && -z "$ip6Gate" ]]; then
	setNet='1'
	checkDHCP "$CurrentOS" "$CurrentOSVer" "$IPStackType"
	setDhcpOrStatic "$tmpDHCP" "$virtWhat" "$virtType"
	Network4Config="isStatic"
	acceptIPv4AndIPv6SubnetValue "$ipMask" ""
	[[ "$IPStackType" != "IPv4Stack" ]] && getIPv6Address
	# Accept IPv4 configs from user and set to Bi-Stack.
	[[ "$IPStackType" == "IPv6Stack" ]] && {
		IPStackType="BiStack"
		iAddrNum="1"
	}
elif [[ -n "$ipAddr" && -n "$ipMask" && -n "$ipGate" ]] && [[ -n "$ip6Addr" && -n "$ip6Mask" && -n "$ip6Gate" ]]; then
	setNet='1'
	[[ -z "$interfaceSelect" ]] && getInterface "$CurrentOS"
	Network4Config="isStatic"
	Network6Config="isStatic"
	acceptIPv4AndIPv6SubnetValue "$ipMask" "$ip6Mask"
	# Accept IPv4 and IPv6 configs from user and set to Bi-Stack.
	IPStackType="BiStack"
elif [[ -z "$ipAddr" && -z "$ipMask" && -z "$ipGate" ]] && [[ -n "$ip6Addr" && -n "$ip6Mask" && -n "$ip6Gate" ]]; then
	setNet='1'
	checkDHCP "$CurrentOS" "$CurrentOSVer" "$IPStackType"
	setDhcpOrStatic "$tmpDHCP" "$virtWhat" "$virtType"
	Network6Config="isStatic"
	acceptIPv4AndIPv6SubnetValue "" "$ip6Mask"
	getIPv4Address
	# Accept IPv6 configs from user and set to Bi-Stack.
	[[ "$IPStackType" == "IPv4Stack" ]] && {
		IPStackType="BiStack"
		i6AddrNum="1"
	}
fi

if [[ "$setNet" == "0" ]]; then
	checkDHCP "$CurrentOS" "$CurrentOSVer" "$IPStackType"
	setDhcpOrStatic "$tmpDHCP" "$virtWhat" "$virtType"
	getIPv4Address
	[[ "$IPStackType" != "IPv4Stack" ]] && getIPv6Address
	if [[ "$tmpDHCP" != dhcp ]] && [[ "$IPStackType" == "BiStack" && "$iAddrNum" -ge "2" || "$i6AddrNum" -ge "2" ]]; then
		if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]] || [[ "$linux_relese" == 'alpinelinux' ]]; then
			Network4Config="isStatic"
		fi
		[[ "$BiStackPreferIpv6Status" == "1" ]] && {
			BiStackPreferIpv6Status=""
			BurnIrregularIpv6Status=""
			BurnIrregularIpv4Status='1'
		}
	fi
fi

checkWarp "warp*.conf" "wgcf*.conf" "wg[0-9].conf" "warp*" "wgcf*" "wg[0-9]" "privatekey" "publickey"

IPv4="$ipAddr"
MASK="$ipMask"
GATE="$ipGate"
if [[ -z "$IPv4" && -z "$MASK" && -z "$GATE" ]] && [[ -z "$ip6Addr" && -z "$ip6Mask" && -z "$ip6Gate" ]]; then
	echo -ne "\n[${red}Error${plain}] The network of your machine may not be available!\n"
	bash $0 error
	exit 1
fi

echo -ne "\n${aoiBlue}# Network Details${plain}\n"
[[ -n "$interfaceSelect" ]] && echo -ne "\n[${yellow}Adapter Name${plain}]  $interfaceSelect" || echo -ne "\n[${yellow}Adapter Name${plain}]  $interface"
[[ -n "$NetCfgWhole" ]] && echo -ne "\n[${yellow}Network File${plain}]  $NetCfgWhole" || echo -ne "\n[${yellow}Network File${plain}]  N/A"
echo -ne "\n[${yellow}Server Stack${plain}]  $IPStackType\n"
[[ "$IPStackType" != "IPv6Stack" ]] && echo -ne "\n[${yellow}IPv4  Method${plain}]  $Network4Config\n" || echo -ne "\n[${yellow}IPv4  Method${plain}]  N/A\n"
[[ "$IPv4" && "$IPStackType" != "IPv6Stack" ]] && echo -e "[${yellow}IPv4 Address${plain}]  ""$IPv4" || echo -e "[${yellow}IPv4 Address${plain}]  ""N/A"
[[ "$IPv4" && "$IPStackType" != "IPv6Stack" ]] && echo -e "[${yellow}IPv4  Subnet${plain}]  ""$actualIp4Subnet" || echo -e "[${yellow}IPv4  Subnet${plain}]  ""N/A"
[[ "$IPv4" && "$IPStackType" != "IPv6Stack" ]] && echo -e "[${yellow}IPv4 Gateway${plain}]  ""$GATE" || echo -e "[${yellow}IPv4 Gateway${plain}]  ""N/A"
[[ "$IPv4" && "$IPStackType" != "IPv6Stack" ]] && echo -e "[${yellow}IPv4     DNS${plain}]  ""$ipDNS" || echo -e "[${yellow}IPv4     DNS${plain}]  ""N/A"
[[ "$IPv4" && "$IPStackType" != "IPv6Stack" ]] && echo -e "[${yellow}IPv4  Amount${plain}]  ""$iAddrNum" || echo -e "[${yellow}IPv4  Amount${plain}]  ""N/A"
[[ "$IPStackType" != "IPv4Stack" ]] && echo -ne "\n[${yellow}IPv6  Method${plain}]  $Network6Config\n" || echo -ne "\n[${yellow}IPv6  Method${plain}]  N/A\n"
[[ "$ip6Addr" && "$IPStackType" != "IPv4Stack" ]] && echo -e "[${yellow}IPv6 Address${plain}]  ""$ip6Addr" || echo -e "[${yellow}IPv6 Address${plain}]  ""N/A"
[[ "$ip6Addr" && "$IPStackType" != "IPv4Stack" ]] && echo -e "[${yellow}IPv6  Subnet${plain}]  ""$actualIp6Prefix" || echo -e "[${yellow}IPv6  Subnet${plain}]  ""N/A"
[[ "$ip6Addr" && "$IPStackType" != "IPv4Stack" ]] && echo -e "[${yellow}IPv6 Gateway${plain}]  ""$ip6Gate" || echo -e "[${yellow}IPv6 Gateway${plain}]  ""N/A"
[[ "$ip6Addr" && "$IPStackType" != "IPv4Stack" ]] && echo -e "[${yellow}IPv6     DNS${plain}]  ""$ip6DNS" || echo -e "[${yellow}IPv6     DNS${plain}]  ""N/A"
[[ "$ip6Addr" && "$IPStackType" != "IPv4Stack" ]] && echo -e "[${yellow}IPv6  Amount${plain}]  ""$i6AddrNum" || echo -e "[${yellow}IPv6  Amount${plain}]  ""N/A"

getUserTimeZone "/root/timezonelists" "https://api.ip.sb/geoip/" "http://ifconfig.co/json?ip=" "http://ip-api.com/json/" "https://ipapi.co/" "YjNhNjAxNjY5YTFiNDI2MmFmOGYxYjJjZDk3ZjNiN2YK" "MmUxMjBhYmM0Y2Q4NDM1ZDhhMmQ5YzQzYzk4ZTZiZTEK" "NjBiMThjZWJlMWU1NGQ5NDg2YWY0MTgyMWM0ZTZiZDgK"
[[ -z "$TimeZone" ]] && TimeZone="Asia/Tokyo"
echo -ne "\n${aoiBlue}# User Timezone${plain}\n\n"
echo "$TimeZone"

# Hostname should not be "localhost".
[[ -n "$tmpHostName" ]] && HostName="$tmpHostName" || HostName=$(hostname)
[[ -z "$HostName" || "$HostName" =~ "localhost" || "$HostName" =~ "localdomain" || "$HostName" == "random" ]] && HostName="instance-$(date "+%Y%m%d")-$(date "+%H%M")"
echo -ne "\n${aoiBlue}# Hostname${plain}\n\n"
echo "$HostName"

generatedRootPassword=0
if [[ "$setAutoConfig" == 1 && "$setNetbootXyz" == 0 && ( "$ddMode" == 0 || ( -n "$targetRelese" && "$targetRelese" != Windows ) ) ]]; then
    if [[ -z "$tmpWORD" ]]; then
        tmpWORD=$(openssl rand -hex 18) || exit 1
        [[ "$tmpWORD" =~ ^[a-f0-9]{36}$ ]] || exit 1
        generatedRootPassword=1
    fi
    if [[ "$tmpWORD" == *$'\n'* || "$tmpWORD" == *$'\r'* ]]; then
        echo 'A password must be one line.' >&2
        exit 1
    fi
    myPASSWORD=$(printf '%s\n' "$tmpWORD" | openssl passwd -6 -stdin) || exit 1
    if [[ ! "$myPASSWORD" =~ ^\$6\$[A-Za-z0-9./]+\$[A-Za-z0-9./]+$ ]]; then
        echo 'Unable to generate a SHA-512 password hash.' >&2
        exit 1
    fi
fi

echo -ne "\n${aoiBlue}# SSH or RDP Port, Username and Password${plain}\n\n"
if [[ "$targetRelese" == 'Windows' && "$tmpURL" == "" || "$tmpURL" =~ "dl.lamp.sh" ]]; then
	echo "3389"
	echo "Administrator"
	echo "Teddysun.com"
elif [[ -z "$targetRelese" && "$ddMode" == '1' ]]; then
	echo -e "N/A\nN/A\nN/A"
else
	echo "$sshPORT"
	echo "root"
	if [[ "$generatedRootPassword" == 1 ]]; then
		printf 'Generated root password (save now): %s\n' "$tmpWORD"
	else
		echo 'Custom password, not printed.'
	fi
fi

prepareStorage || exit 1
if [[ "$targetRelese" == 'AlmaLinux' ]] || [[ "$targetRelese" == 'Rocky' ]]; then
	[[ "$diskCapacity" -lt "10737418240" ]] && {
		echo -ne "\n[${red}Error${plain}] Minimum system hard drive requirement is 10 GB! \n\n"
		exit 1
	}
elif [[ "$targetRelese" == 'Windows' ]]; then
	[[ "$diskCapacity" -lt "16106127360" ]] && {
		echo -ne "\n[${red}Error${plain}] Minimum system hard drive requirement is 15 GB! \n\n"
		exit 1
	}
fi
echo -ne "\n${aoiBlue}# Formatting and Installing Drives${plain}\n\n"
if [[ -n "$setRaid" || ( "$setDisk" == all && "$linux_relese" != debian && "$linux_relese" != kali ) ]]; then
	echo "$AllDisks"
else
	echo "${IncDisk:-N/A}"
fi

echo -ne "\n${aoiBlue}# Motherboard Firmware${plain}\n\n"
[[ "$EfiSupport" == "enabled" ]] && echo "UEFI" || echo "BIOS"

if [[ "$ddMode" == '1' ]]; then
	if [[ "$targetRelese" == 'Ubuntu' ]]; then
		case "${finalDIST,,}" in
			20.04|20.04.*|focal) ubuntuDigital=20.04; finalDIST=focal ;;
			22.04|22.04.*|jammy) ubuntuDigital=22.04; finalDIST=jammy ;;
			24.04|24.04.*|noble) ubuntuDigital=24.04; finalDIST=noble ;;
			26.04|26.04.*|resolute) ubuntuDigital=26.04; finalDIST=resolute ;;
			*)
				if [[ -z "$tmpURL" ]]; then
					echo 'Select a supported Ubuntu LTS release or supply its raw disk image with --image.' >&2
					exit 1
				fi
				ubuntuDigital=24.04
				;;
		esac
		if [[ "$VER" == "x86_64" ]] || [[ "$VER" == "x86-64" ]]; then
			ubuntuArchitecture="amd64"
		elif [[ "$VER" == "aarch64" ]]; then
			ubuntuArchitecture="arm64"
		fi
		if [[ -z "$ubuntuArchitecture" ]]; then
			echo 'Ubuntu images require amd64 or arm64.' >&2
			exit 1
		fi
		if [[ -n "$tmpURL" ]]; then
			verifyUrlValidationOfDdImages "$tmpURL"
		elif [[ "$ubuntuDigital" == 26.04 ]]; then
			if [[ "${TotalMem:-0}" -lt 2000 ]]; then
				echo 'The official Ubuntu 26.04 image requires at least 2 GB RAM for staging. Supply a prepared raw disk image with --image for lower-memory machines.' >&2
				exit 1
			fi
			ubuntuImageBase='https://cloud-images.ubuntu.com/releases/26.04/release'
			ubuntuImageFile="ubuntu-26.04-server-cloudimg-${ubuntuArchitecture}.img"
			ubuntuImageSums=$(curl -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 8 --max-time 30 "$ubuntuImageBase/SHA256SUMS") || exit 1
			ubuntuImageSha=$(printf '%s\n' "$ubuntuImageSums" | awk -v f="$ubuntuImageFile" '$2 == f || $2 == "*" f {print $1}')
			if [[ ! "$ubuntuImageSha" =~ ^[a-fA-F0-9]{64}$ ]]; then
				echo 'No unique SHA-256 digest was found for the Ubuntu image.' >&2
				exit 1
			fi
			DDURL="$ubuntuImageBase/$ubuntuImageFile"
			curl -fsSIL --proto '=https' --proto-redir '=https' --connect-timeout 8 --max-time 30 "$DDURL" >/dev/null || exit 1
			installnetUbuntuFormat=qcow2
		else
			setFileType=xz
			verifyUrlValidationOfDdImages "https://cloud-images.a.disk.re/Ubuntu/$finalDIST-server-cloudimg-$ubuntuArchitecture.xz"
		fi
		ReleaseName="$targetRelese $finalDIST $ubuntuArchitecture"
	elif [[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]]; then
		rhelArchitecture="$VER"
		if [[ "$tmpURL" == "" ]]; then
			tmpURL="https://cloud-images.a.disk.re/$targetRelese/"
			setFileType="xz"
			if [[ "$targetRelese" == 'AlmaLinux' ]]; then
				packageName="$targetRelese-$RedHatSeries-GenericCloud-latest.$rhelArchitecture"
			elif [[ "$targetRelese" == 'Rocky' ]]; then
				packageName="$targetRelese-$RedHatSeries-GenericCloud.latest.$rhelArchitecture"
			fi
			verifyUrlValidationOfDdImages "$tmpURL$packageName.$setFileType"
		else
			verifyUrlValidationOfDdImages "$tmpURL"
		fi
		ReleaseName="$targetRelese $RedHatSeries $rhelArchitecture"
	elif [[ "$targetRelese" == 'Windows' ]]; then
		# If the range of IPv4 address is too narrow, it will cause IPv4 address and subnet are added with a fatal by using "CMD(*.bat script)" of
		# "wmic nicconfig where ipenabled=true call enablestatic(%staticip%),(%subnetmask%)" on newly installed Windows OS.
		[[ "$actualIp4Prefix" -gt "24" ]] && {
			actualIp4Prefix="24"
			actualIp4Subnet=$(netmask "$actualIp4Prefix")
		}
		if [[ -z "$tmpURL" ]]; then
			tmpURL="https://dl.lamp.sh/vhd"
			[[ $(echo "$finalDIST" | grep -i "server") ]] && tmpFinalDIST=$(echo $finalDIST | awk -F ' |-|_' '{print $2}')
			[[ $(echo "$finalDIST" | grep -i "pro") || $(echo "$finalDIST" | grep -i "ltsc") ]] && tmpFinalDIST=$(echo $finalDIST | awk -F ' |-|_' '{print $1}')
			[[ "$finalDIST" =~ ^[0-9]+$ ]] && tmpFinalDIST="$finalDIST"
			[[ "$targetLang" == 'jp' ]] && targetLang='ja'
			[[ "$targetLang" == 'zh' ]] && targetLang='cn'
			if [[ "$tmpFinalDIST" -ge "2012" && "$tmpFinalDIST" -le "2019" ]]; then
				tmpTargetLang="$targetLang"
			else
				[[ "$targetLang" == 'cn' ]] && tmpTargetLang="zh-""$targetLang"
				[[ "$targetLang" == 'en' ]] && tmpTargetLang="$targetLang""-us"
				[[ "$targetLang" == 'ja' ]] && tmpTargetLang="$targetLang""-jp"
			fi
			if [[ "$tmpFinalDIST" == "2012" ]]; then
				tmpURL="$tmpURL/"${tmpTargetLang}"_win"${tmpFinalDIST}"r2.xz"
				showFinalDIST="Server $tmpFinalDIST R2"
			elif [[ "$tmpFinalDIST" -ge "2016" && "$tmpFinalDIST" -le "2022" ]]; then
				tmpURL="$tmpURL/"${tmpTargetLang}"_win"${tmpFinalDIST}".xz"
				showFinalDIST="Server $tmpFinalDIST"
			elif [[ "$tmpFinalDIST" -ge "10" && "$tmpFinalDIST" -le "11" ]]; then
				[[ "$tmpFinalDIST" == "10" ]] && {
					[[ "$targetLang" == 'en' ]] && tmpURL="$tmpURL/tiny"${tmpFinalDIST}"_23h2.xz" || tmpURL="$tmpURL/"${tmpTargetLang}"_windows"${tmpFinalDIST}"_ltsc.xz"
					showFinalDIST="$tmpFinalDIST Enterprise LTSC"
				}
				[[ "$tmpFinalDIST" == "11" ]] && {
					[[ "$targetLang" == 'en' ]] && tmpURL="$tmpURL/tiny"${tmpFinalDIST}"_23h2.xz" || tmpURL="$tmpURL/"${tmpTargetLang}"_windows"${tmpFinalDIST}"_22h2.xz"
					showFinalDIST="$tmpFinalDIST Pro for Workstations"
				}
			fi
			if [[ "$EfiSupport" == "enabled" ]]; then
				[[ "$tmpFinalDIST" == "10" ]] && tmpURL=$(echo $tmpURL | sed 's/windows/win/g')
				tmpURL=$(echo $tmpURL | sed 's/...$/_uefi.xz/g')
			fi
			ReleaseName="$targetRelese $showFinalDIST"
		else
			showFinalDIST=""
			ReleaseName="$targetRelese"
		fi
		verifyUrlValidationOfDdImages "$tmpURL"
	elif [[ -z "$targetRelese" && "$tmpURL" != "" ]]; then
		verifyUrlValidationOfDdImages "$tmpURL"
		ReleaseName="Self-Modified OS"
	else
		echo -ne "\n[${red}Warning${plain}] Please input a vaild image URL!\n"
		exit 1
	fi
fi

# The first network adapter name is must be "eth0" if kernel is loaded with parameter "net.ifnames=0 biosdevname=0".
# If the names of network adapters on original system were not be redirected, we can speculate them according to the sequence
# which they had plugged into the system by a physical queue if newly installed system need to redirect network adapters.
if [[ "$setInterfaceName" == "1" ]] && [[ ! "$interface4" =~ "eth" || ! "$interface6" =~ "eth" ]]; then
	interface4="eth""$interface4DeviceOrder"
	interface6="eth""$interface6DeviceOrder"
	interface="$interface4"
	[[ "$IPStackType" == "IPv6Stack" ]] && interface="$interface6"
fi

if [ -z "$interfaceSelect" ]; then
	if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'ubuntu' ]] || [[ "$linux_relese" == 'kali' ]]; then
		interfaceSelect="auto"
	elif [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
		interfaceSelect="link"
	fi
	# Some cloud providers using the second or further order back of interface adapter like "eth1" to config public networking usually and we don't know what's role of "eth0".
	[[ "$interfacesNum" -ge "2" ]] && {
		if [[ "$IPStackType" == "IPv6Stack" ]]; then
			# Approximately equal "=~" to "eth..." is for the redirected situation, "device order" is on the contrary for an un-redirected example.
			[[ "$interface6" =~ "eth" && $(echo "$interface6" | grep -o '[0-9]') != "0" ]] || [[ "$interface6DeviceOrder" != "0" ]] && {
				interfaceSelect="$interface6"
			}
		elif [[ "$IPStackType" == "BiStack" || "$IPStackType" == "IPv4Stack" ]]; then
			[[ "$interface4" =~ "eth" && $(echo "$interface4" | grep -o '[0-9]') != "0" ]] || [[ "$interface4DeviceOrder" != "0" ]] && {
				interfaceSelect="$interface4"
			}
		fi
	}
else
	# If the kernel of original system is loaded with parameter "net.ifnames=0 biosdevname=0" and users don't want to set this
	# one in new system, they have to assign a valid, real name of their network adapter and the parameter "$interface"
	# will be written to new network configuration in preseed file for new system.
	interface4=$(echo "$interfaceSelect" | cut -d' ' -f 1)
	interface6=$(echo "$interfaceSelect" | cut -d' ' -f 2)
	interface="$interface4"
	[[ -z "$interface6" ]] && {
		interface=$(echo "$interfaceSelect" | sed 's/[[:space:]]//g')
		interface6="$interface"
	}
fi

echo -ne "\n${aoiBlue}# Installation Starting${plain}\n"

[[ "$ddMode" == '1' ]] && echo -ne "\n${blue}Overwriting Packaged Image Mode${plain} Target System [${yellow}$ReleaseName${plain}]\n$DDURL\n"

if [[ "$linux_relese" == 'centos' ]]; then
	if [[ "$DIST" != "$UNVER" ]]; then
		awk 'BEGIN{print '${UNVER}'-'${DIST}'}' | grep -q '^-'
		if [ $? != '0' ]; then
			UNKNOWHW='1'
			echo -ne "\nThe version lower than ${red}$UNVER${plain} may not support in auto mode!\n"
		fi
	fi
fi
[[ "$setNetbootXyz" == "0" ]] && echo -ne "\n[${yellow}$Relese${plain}] [${yellow}$DIST${plain}] [${yellow}$VER${plain}] Downloading...\n" || echo -ne "\n[${yellow}netboot.xyz${plain}] Downloading...\n"

if [[ "$setNetbootXyz" == "1" ]]; then
	if ! installnetPrepareNetboot; then
		printf '%s\n' 'netboot.xyz preparation failed.' >&2
		exit 1
	fi
	if [[ "$loaderMode" == "0" ]]; then
		printf '%s\n' 'netboot.xyz is prepared. Reboot when ready.'
	fi
	exit 0
elif [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'ubuntu' ]] || [[ "$linux_relese" == 'kali' ]]; then
	[ "$DIST" == "focal" ] && legacy="legacy-" || legacy=""
	InitrdUrl="${LinuxMirror}/dists/${DIST}/main/installer-${VER}/current/${legacy}images/netboot/${linux_relese}-installer/${VER}/initrd.gz"
	VmLinuzUrl="${LinuxMirror}/dists/${DIST}${inUpdate}/main/installer-${VER}/current/${legacy}images/netboot/${linux_relese}-installer/${VER}/linux"
	[[ "$linux_relese" == 'kali' ]] && {
		InitrdUrl="${LinuxMirror}/dists/${DIST}/main/installer-${VER}/current/images/netboot/debian-installer/${VER}/initrd.gz"
		VmLinuzUrl="${LinuxMirror}/dists/${DIST}/main/installer-${VER}/current/images/netboot/debian-installer/${VER}/linux"
	}
	echo -ne "[${yellow}Mirror${plain}] $InitrdUrl\n\t $VmLinuzUrl\n"
	wget --tries=2 --timeout=30 -qO '/tmp/initrd.img' "$InitrdUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'initrd.img' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	wget --tries=2 --timeout=30 -qO '/tmp/vmlinuz' "$VmLinuzUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'vmlinuz' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	MirrorHost="$(echo "$LinuxMirror" | awk -F'://|/' '{print $2}')"
	MirrorFolder="$(echo "$LinuxMirror" | awk -F''${MirrorHost}'' '{print $2}')/"
	[ -n "$MirrorFolder" ] || MirrorFolder="/"
elif [[ "$linux_relese" == 'alpinelinux' ]]; then
	InitrdUrl="${LinuxMirror}/${DIST}/releases/${VER}/netboot/${InitrdName}"
	VmLinuzUrl="${LinuxMirror}/${DIST}/releases/${VER}/netboot/${VmLinuzName}"
	ModLoopUrl="${LinuxMirror}/${DIST}/releases/${VER}/netboot/${ModLoopName}"
	echo -ne "[${yellow}Mirror${plain}] $InitrdUrl\n\t $VmLinuzUrl\n"
	wget --tries=2 --timeout=30 -qO '/tmp/initrd.img' "$InitrdUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download '$InitrdName' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	wget --tries=2 --timeout=30 -qO '/tmp/vmlinuz' "$VmLinuzUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download '$VmLinuzName' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
elif [[ "$linux_relese" == 'centos' ]] && [[ "$RedHatSeries" -le "7" ]]; then
	InitrdUrl="${LinuxMirror}/${DIST}/os/${VER}/images/pxeboot/initrd.img"
	VmLinuzUrl="${LinuxMirror}/${DIST}/os/${VER}/images/pxeboot/vmlinuz"
	echo -ne "[${yellow}Mirror${plain}] $InitrdUrl\n\t $VmLinuzUrl\n"
	wget --tries=2 --timeout=30 -qO '/tmp/initrd.img' "$InitrdUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'initrd.img' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	wget --tries=2 --timeout=30 -qO '/tmp/vmlinuz' "$VmLinuzUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'vmlinuz' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
elif [[ "$linux_relese" == 'centos' && "$RedHatSeries" -ge "8" ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]]; then
	InitrdUrl="${LinuxMirror}/${DIST}/BaseOS/${VER}/os/images/pxeboot/initrd.img"
	VmLinuzUrl="${LinuxMirror}/${DIST}/BaseOS/${VER}/os/images/pxeboot/vmlinuz"
	echo -ne "[${yellow}Mirror${plain}] $InitrdUrl\n\t $VmLinuzUrl\n"
	wget --tries=2 --timeout=30 -qO '/tmp/initrd.img' "$InitrdUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'initrd.img' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	wget --tries=2 --timeout=30 -qO '/tmp/vmlinuz' "$VmLinuzUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'vmlinuz' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
elif [[ "$linux_relese" == 'fedora' ]]; then
	InitrdUrl="${LinuxMirror}/releases/${DIST}/Server/${VER}/os/images/pxeboot/initrd.img"
	VmLinuzUrl="${LinuxMirror}/releases/${DIST}/Server/${VER}/os/images/pxeboot/vmlinuz"
	echo -ne "[${yellow}Mirror${plain}] $InitrdUrl\n\t $VmLinuzUrl\n"
	wget --tries=2 --timeout=30 -qO '/tmp/initrd.img' "$InitrdUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'initrd.img' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
	wget --tries=2 --timeout=30 -qO '/tmp/vmlinuz' "$VmLinuzUrl"
	[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download 'vmlinuz' for ${yellow}$linux_relese${plain} failed! \n" && exit 1
else
	bash $0 error
	exit 1
fi

if [[ "$IncFirmware" == '1' ]]; then
	if [[ "$linux_relese" == 'debian' ]]; then
		if [[ "$IsCN" == "cn" ]]; then
			wget --no-check-certificate -qO '/tmp/firmware.cpio.gz' "https://mirrors.ustc.edu.cn/debian-cdimage/unofficial/non-free/firmware/${DIST}/current/firmware.cpio.gz"
			[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download firmware for ${red}$linux_relese${plain} failed! \n" && exit 1
		else
			wget --no-check-certificate -qO '/tmp/firmware.cpio.gz' "http://cdimage.debian.org/cdimage/unofficial/non-free/firmware/${DIST}/current/firmware.cpio.gz"
			[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download firmware for ${red}$linux_relese${plain} failed! \n" && exit 1
		fi
		if [[ "$ddMode" == '1' ]]; then
			vKernel_udeb=$(wget --no-check-certificate -qO- "http://$LinuxMirror/dists/$DIST/main/installer-$VER/current/images/udeb.list" | grep '^acpi-modules' | head -n1 | grep -o '[0-9]\{1,2\}.[0-9]\{1,2\}.[0-9]\{1,2\}-[0-9]\{1,2\}' | head -n1)
			[[ -z "vKernel_udeb" ]] && vKernel_udeb="6.1.0-11"
		fi
	elif [[ "$linux_relese" == 'kali' ]]; then
		if [[ "$IsCN" == "cn" ]]; then
			wget --no-check-certificate -qO /root/kaliFirmwareCheck 'https://mirrors.tuna.tsinghua.edu.cn/kali/pool/non-free/f/firmware-nonfree/?C=S&O=D'
			kaliFirmwareName=$(grep "href=\"firmware-nonfree" /root/kaliFirmwareCheck | head -n 1 | awk -F'\">' '/tar.xz/{print $3}' | cut -d'<' -f1 | cut -d'/' -f2)
			wget --no-check-certificate -qO '/tmp/kali_firmware.tar.xz' "https://mirrors.tuna.tsinghua.edu.cn/kali/pool/non-free/f/firmware-nonfree/$kaliFirmwareName"
			[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download firmware for ${red}$linux_relese${plain} failed! \n" && exit 1
			rm -rf /root/kaliFirmwareCheck
		else
			wget --no-check-certificate -qO /root/kaliFirmwareCheck 'https://mirrors.ocf.berkeley.edu/kali/pool/non-free/f/firmware-nonfree/?C=S&O=D'
			kaliFirmwareName=$(grep "href=\"firmware-nonfree" /root/kaliFirmwareCheck | head -n 1 | awk -F'\">' '/tar.xz/{print $3}' | cut -d'<' -f1 | cut -d'/' -f2)
			wget --no-check-certificate -qO '/tmp/kali_firmware.tar.xz' "https://mirrors.ocf.berkeley.edu/kali/pool/non-free/f/firmware-nonfree/$kaliFirmwareName"
			[[ $? -ne '0' ]] && echo -ne "\n[${red}Error${plain}] Download firmware for ${red}$linux_relese${plain} failed! \n" && exit 1
			rm -rf /root/kaliFirmwareCheck
		fi
		decompressedKaliFirmwareDir=$(echo $kaliFirmwareName | cut -d'.' -f 1 | sed 's/_/-/g')
	fi
fi

# Resize "/tmp" to avoid too low space to contain netboot kernel, base measure is "MB".
tmpDirAvail=$(df -TBM | grep "/tmp\|/dev/shm" | head -n 1 | awk '{print $5}' | tr -cd "[0-9]")
[[ "$tmpDirAvail" -lt "1024" ]] && mount -o remount,size=1G,noexec,nosuid,nodev,noatime tmpfs /tmp 2>/dev/null

[[ -d /tmp/boot ]] && rm -rf /tmp/boot
mkdir -p /tmp/boot
cd /tmp/boot

if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'ubuntu' ]] || [[ "$linux_relese" == 'kali' ]] || [[ "$linux_relese" == 'alpinelinux' ]]; then
	COMPTYPE="gzip"
elif [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
	COMPTYPE="$(file ../initrd.img | grep -o ':.*compressed data' | cut -d' ' -f2 | sed -r 's/(.*)/\L\1/' | head -n1)"
	[[ -z "$COMPTYPE" ]] && echo "Detect compressed type fail." && exit 1
fi
CompDected='0'
for COMP in $(echo -en 'gzip\nlzma\nxz'); do
	if [[ "$COMPTYPE" == "$COMP" ]]; then
		CompDected='1'
		if [[ "$COMPTYPE" == 'gzip' ]]; then
			NewIMG="initrd.img.gz"
		else
			NewIMG="initrd.img.$COMPTYPE"
		fi
		mv -f "/tmp/initrd.img" "/tmp/$NewIMG"
		break
	fi
done
[[ "$CompDected" != '1' ]] && echo "Detect compressed type not support." && exit 1
[[ "$COMPTYPE" == 'lzma' ]] && UNCOMP='xz --format=lzma --decompress'
[[ "$COMPTYPE" == 'xz' ]] && UNCOMP='xz --decompress'
[[ "$COMPTYPE" == 'gzip' ]] && UNCOMP='gzip -d'
if ! ( set -o pipefail; $UNCOMP <"/tmp/$NewIMG" | cpio --extract --make-directories --preserve-modification-time >/dev/null 2>&1 ); then
    echo 'Unable to extract the installer initramfs.' >&2
    exit 1
fi

if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]] || [[ "$linux_relese" == 'ubuntu' ]]; then
	DebianPreseedProcess
	if [[ "$loaderMode" != "0" ]] && [[ "$setNet" == '0' ]]; then
		sed -i '/netcfg\/disable_autoconfig/d' /tmp/boot/preseed.cfg
		sed -i '/netcfg\/dhcp_options/d' /tmp/boot/preseed.cfg
		sed -i '/netcfg\/get_.*/d' /tmp/boot/preseed.cfg
		sed -i '/netcfg\/confirm_static/d' /tmp/boot/preseed.cfg
	fi
	# Debian 8 and former or Raid mode don't support xfs.
	[[ "$DebianDistNum" -le "8" || -n "$setRaid" ]] && sed -i '/d-i\ partman\/default_filesystem string xfs/d' /tmp/boot/preseed.cfg
	if [[ "$linux_relese" == 'debian' ]] || [[ "$linux_relese" == 'kali' ]]; then
		sed -i '/user-setup\/allow-password-weak/d' /tmp/boot/preseed.cfg
		sed -i '/user-setup\/encrypt-home/d' /tmp/boot/preseed.cfg
		sed -i '/pkgsel\/update-policy/d' /tmp/boot/preseed.cfg
		sed -i 's/umount\ \/media.*true\;\ //g' /tmp/boot/preseed.cfg
		[[ -f '/tmp/firmware.cpio.gz' ]] && gzip -d </tmp/firmware.cpio.gz | cpio --extract --verbose --make-directories --no-absolute-filenames >>/dev/null 2>&1
		# Uncompressed hardware drivers size of Kali firmware non-free such as "firmware-nonfree_20230210.orig.tar.xz" is almost 800MB,
		# if the physical memory of server is below 3GB, I suggested that not load parameter "-firmware".
		[[ -f '/tmp/kali_firmware.tar.xz' ]] && {
			tar -Jxvf '/tmp/kali_firmware.tar.xz' -C /tmp/
			mv /tmp/$decompressedKaliFirmwareDir/* '/tmp/boot/lib/firmware/'
		}
	fi
	# Ubuntu 20.04 and below does't support xfs, force grub-efi installation to the removable media path may cause grub install failed, low memory mode.
	if [[ "$linux_relese" == 'ubuntu' ]]; then
		sed -i '/d-i\ partman\/default_filesystem string xfs/d' /tmp/boot/preseed.cfg
		sed -i '/d-i\ grub-installer\/force-efi-extra-removable/d' /tmp/boot/preseed.cfg
		sed -i '/d-i\ lowmem\/low note/d' /tmp/boot/preseed.cfg
	fi
	# Kali preseed.cfg reference:
	# https://github.com/iesplin/kali-preseed/blob/master/preseed/core-minimal.cfg
	#
	# Kali metapackages reference:
	# https://www.kali.org/docs/general-use/metapackages/
	if [[ "$linux_relese" == 'kali' ]]; then
		sed -i 's/first multiselect minimal/first multiselect standard/g' /tmp/boot/preseed.cfg
		sed -i 's/upgrade select none/upgrade select full-upgrade/g' /tmp/boot/preseed.cfg
		sed -i 's/include string openssh-server/include string kali-linux-core openssh-server/g' /tmp/boot/preseed.cfg
		sed -i 's/d-i grub-installer\/with_other_os boolean true//g' /tmp/boot/preseed.cfg
	fi
	# Disable get security updates for those versions of Debian which were 'EOL'(9 and former in 2023.07) and Kali.
	if [[ "$linux_relese" == 'kali' ]]; then
		sed -ri 's/services-select multiselect security, updates/services-select multiselect updates/g' /tmp/boot/preseed.cfg
		sed -i '/d-i\ apt-setup\/security_host string/d' /tmp/boot/preseed.cfg
	elif [[ "$linux_relese" == 'debian' && "$DebianDistNum" -le "9" ]]; then
		sed -ri 's/services-select multiselect security, updates/services-select multiselect/g' /tmp/boot/preseed.cfg
		sed -ri 's/enable-source-repositories boolean true/enable-source-repositories boolean false/g' /tmp/boot/preseed.cfg
		sed -i '/d-i\ apt-setup\/security_host string/d' /tmp/boot/preseed.cfg
	fi
	# Static network environment doesn't support ntp clock setup.
	if [[ "$Network4Config" == "isStatic" ]] || [[ "$Network6Config" == "isStatic" ]]; then
		sed -i 's/ntp boolean true/ntp boolean false/g' /tmp/boot/preseed.cfg
		sed -i '/d-i\ clock-setup\/ntp-server string ntp.nict.jp/d' /tmp/boot/preseed.cfg
	fi
	# If network adapter is not redirected, delete this setting to new system.
	[[ "$setInterfaceName" == "0" ]] && sed -i 's/net.ifnames=0 biosdevname=0//g' /tmp/boot/preseed.cfg
	# If user not setting disable IPv6 or network is IPv6 or bio-stack, "ipv6.disable=1" should be deleted.
	[[ "$setIPv6" == "1" ]] && sed -i 's/ipv6.disable=1//g' /tmp/boot/preseed.cfg

	[[ "$ddMode" == '1' ]] && {
		WinNoDHCP() {
			echo -ne "for\0040\0057f\0040\0042tokens\00753\0052\0042\0040\0045\0045i\0040in\0040\0050\0047netsh\0040interface\0040show\0040interface\0040\0136\0174more\0040\00533\0040\0136\0174findstr\0040\0057I\0040\0057R\0040\0042本地\0056\0052\0040以太\0056\0052\0040Local\0056\0052\0040Ethernet\0042\0047\0051\0040do\0040\0050set\0040EthName\0075\0045\0045j\0051\r\nnetsh\0040\0055c\0040interface\0040ip\0040set\0040address\0040name\0075\0042\0045EthName\0045\0042\0040source\0075static\0040address\0075$IPv4\0040mask\0075$MASK\0040gateway\0075$GATE\r\nnetsh\0040\0055c\0040interface\0040ip\0040add\0040dnsservers\0040name\0075\0042\0045EthName\0045\0042\0040address\00758\00568\00568\00568\0040index\00751\0040validate\0075no\r\n\r\n" >>'/tmp/boot/net.tmp'
		}
		WinRDP() {
			echo -ne "netsh\0040firewall\0040set\0040portopening\0040protocol\0075ALL\0040port\0075$WinRemote\0040name\0075RDP\0040mode\0075ENABLE\0040scope\0075ALL\0040profile\0075ALL\r\nnetsh\0040firewall\0040set\0040portopening\0040protocol\0075ALL\0040port\0075$WinRemote\0040name\0075RDP\0040mode\0075ENABLE\0040scope\0075ALL\0040profile\0075CURRENT\r\nreg\0040add\0040\0042HKLM\0134SYSTEM\0134CurrentControlSet\0134Control\0134Network\0134NewNetworkWindowOff\0042\0040\0057f\r\nreg\0040add\0040\0042HKLM\0134SYSTEM\0134CurrentControlSet\0134Control\0134Terminal\0040Server\0042\0040\0057v\0040fDenyTSConnections\0040\0057t\0040reg\0137dword\0040\0057d\00400\0040\0057f\r\nreg\0040add\0040\0042HKLM\0134SYSTEM\0134CurrentControlSet\0134Control\0134Terminal\0040Server\0134Wds\0134rdpwd\0134Tds\0134tcp\0042\0040\0057v\0040PortNumber\0040\0057t\0040reg\0137dword\0040\0057d\0040$WinRemote\0040\0057f\r\nreg\0040add\0040\0042HKLM\0134SYSTEM\0134CurrentControlSet\0134Control\0134Terminal\0040Server\0134WinStations\0134RDP\0055Tcp\0042\0040\0057v\0040PortNumber\0040\0057t\0040reg\0137dword\0040\0057d\0040$WinRemote\0040\0057f\r\nreg\0040add\0040\0042HKLM\0134SYSTEM\0134CurrentControlSet\0134Control\0134Terminal\0040Server\0134WinStations\0134RDP\0055Tcp\0042\0040\0057v\0040UserAuthentication\0040\0057t\0040reg\0137dword\0040\0057d\00400\0040\0057f\r\nFOR\0040\0057F\0040\0042tokens\00752\0040delims\0075\0072\0042\0040\0045\0045i\0040in\0040\0050\0047SC\0040QUERYEX\0040TermService\0040\0136\0174FINDSTR\0040\0057I\0040\0042PID\0042\0047\0051\0040do\0040TASKKILL\0040\0057F\0040\0057PID\0040\0045\0045i\r\nFOR\0040\0057F\0040\0042tokens\00752\0040delims\0075\0072\0042\0040\0045\0045i\0040in\0040\0050\0047SC\0040QUERYEX\0040UmRdpService\0040\0136\0174FINDSTR\0040\0057I\0040\0042PID\0042\0047\0051\0040do\0040TASKKILL\0040\0057F\0040\0057PID\0040\0045\0045i\r\nSC\0040START\0040TermService\r\n\r\n" >>'/tmp/boot/net.tmp'
		}
		echo -ne "\0100ECHO\0040OFF\r\n\r\ncd\0056\0076\0045WINDIR\0045\0134GetAdmin\r\nif\0040exist\0040\0045WINDIR\0045\0134GetAdmin\0040\0050del\0040\0057f\0040\0057q\0040\0042\0045WINDIR\0045\0134GetAdmin\0042\0051\0040else\0040\0050\r\necho\0040CreateObject\0136\0050\0042Shell\0056Application\0042\0136\0051\0056ShellExecute\0040\0042\0045\0176s0\0042\0054\0040\0042\0045\0052\0042\0054\0040\0042\0042\0054\0040\0042runas\0042\0054\00401\0040\0076\0076\0040\0042\0045temp\0045\0134Admin\0056vbs\0042\r\n\0042\0045temp\0045\0134Admin\0056vbs\0042\r\ndel\0040\0057f\0040\0057q\0040\0042\0045temp\0045\0134Admin\0056vbs\0042\r\nexit\0040\0057b\00402\0051\r\n\r\n" >'/tmp/boot/net.tmp'
		[[ "$setNet" == '1' ]] && WinNoDHCP
		[[ "$setNet" == '0' ]] && [[ "$AutoNet" == '0' ]] && WinNoDHCP
		[[ "$setRDP" == '1' ]] && [[ -n "$WinRemote" ]] && WinRDP
		echo -ne "ECHO\0040SELECT\0040VOLUME\0075\0045\0045SystemDrive\0045\0045\0040\0076\0040\0042\0045SystemDrive\0045\0134diskpart\0056extend\0042\r\nECHO\0040EXTEND\0040\0076\0076\0040\0042\0045SystemDrive\0045\0134diskpart\0056extend\0042\r\nSTART\0040/WAIT\0040DISKPART\0040\0057S\0040\0042\0045SystemDrive\0045\0134diskpart\0056extend\0042\r\nDEL\0040\0057f\0040\0057q\0040\0042\0045SystemDrive\0045\0134diskpart\0056extend\0042\r\n\r\n" >>'/tmp/boot/net.tmp'
		echo -ne "cd\0040\0057d\0040\0042\0045ProgramData\0045\0057Microsoft\0057Windows\0057Start\0040Menu\0057Programs\0057Startup\0042\r\ndel\0040\0057f\0040\0057q\0040net\0056bat\r\n\r\n\r\n" >>'/tmp/boot/net.tmp'
		iconv -f 'UTF-8' -t 'GBK' '/tmp/boot/net.tmp' -o '/tmp/boot/net.bat'
		rm -rf '/tmp/boot/net.tmp'
	}
	[[ "$ddMode" == '0' ]] && {
		sed -i '/anna-install/d' /tmp/boot/preseed.cfg
	}
	# Commands of "d-i preseed/early_command" in "preseed.cfg" can only appear at one time, otherwise if there are two or more "preseed/early_command" in one preseed,
	# Debian installer can only execute one of them instead of running all of them because soft hack for irregular IPv4 configs and dd Windows will all using "preseed/early_command".
	[[ "$BurnIrregularIpv4Status" == "1" ]] && {
		sed -i '/early_command string anna-install/d' /tmp/boot/preseed.cfg
	}
elif [[ "$linux_relese" == 'alpinelinux' ]]; then
	alpineArchitecture="$VER"
    if [[ "$setAutoConfig" == 1 ]]; then
        mkdir -p /tmp/boot/usr/lib/installnet || exit 1
        unpackInstallNetAlpinePayload /tmp/boot/usr/lib/installnet || exit 1
    fi
	# Enable IPv6
	echo "ipv6" >>/tmp/boot/etc/modules
	if [[ "$setAutoConfig" == "1" ]]; then
		AlpineInitLineNum=$(grep -E -n '^exec (/bin/busybox )?switch_root' /tmp/boot/init | cut -d: -f1)
		if [[ ! "$AlpineInitLineNum" =~ ^[1-9][0-9]*$ || "$AlpineInitLineNum" -le 1 ]]; then
			echo 'Alpine initramfs no longer has the expected switch_root handoff.' >&2
			exit 1
		fi
		AlpineInitLineNum=$((AlpineInitLineNum - 1))
		payloadDir=/usr/lib/installnet
		if [[ "$IsCN" == cn ]]; then
			alpineDnsName=resolv_cn.conf
			ubuntuMirror=mirrors.ustc.edu.cn
			ubuntuPorts=mirrors.tuna.tsinghua.edu.cn
			ubuntuSecurityMirror=mirrors.ustc.edu.cn
		else
			alpineDnsName=resolv.conf
			ubuntuMirror=archive.ubuntu.com
			ubuntuPorts=ports.ubuntu.com
			ubuntuSecurityMirror=security.ubuntu.com
		fi
		alpineInstallOrDdAdditionalFiles "$payloadDir/Alpine/alpineInit.sh" "$payloadDir/Alpine/network/$alpineDnsName" "$payloadDir/Alpine/motd.sh" "$ubuntuMirror" "$ubuntuPorts" "$payloadDir/Ubuntu/ubuntuInit.sh" "$payloadDir/Windows/windowsInit.sh" "$payloadDir/Windows/SetupComplete.bat" "$payloadDir/RedHat/RHELinit.sh" "$ubuntuSecurityMirror"
		# Cloud init configurate documents and resources:
		# Ubuntu cloud images:
		# https://cloud-images.ubuntu.com/daily/server/
		# customize Ubuntu cloud images by our own:
		# https://bleatingsheep.org/2022/03/14/%E7%94%A8-Ubuntu-Cloud-Images-%E5%88%B6%E4%BD%9C%E8%87%AA%E5%B7%B1%E7%9A%84%E4%BA%91%E9%95%9C%E5%83%8F%EF%BC%88%E9%85%8D%E7%BD%AE-cloud-init-%E7%9A%84-NoCloud-%E6%95%B0%E6%8D%AE%E6%BA%90%EF%BC%89/
		# documents from Redhat:
		# https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_cloud-init_for_rhel_8/configuring-cloud-init_cloud-content
		# network configuration:
		# https://cloudinit.readthedocs.io/en/latest/reference/network-config-format-v2.html
		# valid "*.yaml" format regulations for netplan samples:
		# https://qiita.com/zen3/items/757f96cbe522a9ad397d
		# netplan will deperate the "gateway4" and "gateway6", use "routes" to replace it.
		# https://rohhie.net/ubuntu22-04-netplan-gateway4-has-been-deprecated/
		# enable netplan configuration permanently to prevent to be changed by cloud init during rebooting from the new OS
		# https://askubuntu.com/questions/1051655/convert-etc-network-interfaces-to-netplan
		# disable cloud init service when next restart
		# https://cloudinit.readthedocs.io/en/latest/howto/disable_cloud_init.html
		alpineNetcfgMirrorCn="$payloadDir/Alpine/network/"
		alpineNetcfgMirror="$payloadDir/Alpine/network/"
		[[ "$targetRelese" == 'Ubuntu' ]] && {
			ubuntuCloudinitMirrorCn="$payloadDir/Ubuntu/CloudInit/"
			ubuntuCloudinitMirror="$payloadDir/Ubuntu/CloudInit/"
		}
		[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && {
			rhelCloudinitMirrorCn="$payloadDir/RedHat/CloudInit/"
			rhelCloudinitMirror="$payloadDir/RedHat/CloudInit/"
		}
		if [[ "$IPStackType" == "IPv4Stack" ]]; then
			if [[ "$Network4Config" == "isDHCP" ]]; then
				if [[ "$IsCN" == "cn" ]]; then
					AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_dhcp_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""dhcp_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirrorCn""dhcp_interfaces.cfg"
				else
					AlpineNetworkConf="$alpineNetcfgMirror""ipv4_dhcp_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirror""dhcp_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirror""dhcp_interfaces.cfg"
				fi
			elif [[ "$Network4Config" == "isStatic" ]]; then
				if [[ "$IsCN" == "cn" ]]; then
					AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_static_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""ipv4_static_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirrorCn""ipv4_static_interfaces.cfg"
				else
					AlpineNetworkConf="$alpineNetcfgMirror""ipv4_static_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirror""ipv4_static_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirror""ipv4_static_interfaces.cfg"
				fi
			fi
			networkAdapter="$interface4"
		elif [[ "$IPStackType" == "BiStack" ]]; then
			# To let Alpine Linux support IPv6 automatic config, we must install dhcpcd.
			if [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
				[[ "$IsCN" == "cn" ]] && AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_ipv6_dhcp_interfaces" || AlpineNetworkConf="$alpineNetcfgMirror""ipv4_ipv6_dhcp_interfaces"
			elif [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isStatic" ]]; then
				[[ "$IsCN" == "cn" ]] && AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_dhcp_ipv6_static_interfaces" || AlpineNetworkConf="$alpineNetcfgMirror""ipv4_dhcp_ipv6_static_interfaces"
			elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
				[[ "$IsCN" == "cn" ]] && AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_static_ipv6_dhcp_interfaces" || AlpineNetworkConf="$alpineNetcfgMirror""ipv4_static_ipv6_dhcp_interfaces"
			elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isStatic" ]]; then
				[[ "$IsCN" == "cn" ]] && AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_ipv6_static_interfaces" || AlpineNetworkConf="$alpineNetcfgMirror""ipv4_ipv6_static_interfaces"
			fi
			[[ "$iAddrNum" -ge "2" || "$i6AddrNum" -ge "2" ]] && {
				[[ "$IsCN" == "cn" ]] && AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv4_static_interfaces" || AlpineNetworkConf="$alpineNetcfgMirror""ipv4_static_interfaces"
			}
			[[ "$targetRelese" == 'Ubuntu' ]] && {
				if [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""dhcp_interfaces.cfg" || cloudInitUrl="$ubuntuCloudinitMirror""dhcp_interfaces.cfg"
				elif [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isStatic" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""ipv4_dhcp_ipv6_static_interfaces.cfg" || cloudInitUrl="$ubuntuCloudinitMirror""ipv4_dhcp_ipv6_static_interfaces.cfg"
				elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""ipv4_static_ipv6_dhcp_interfaces.cfg" || cloudInitUrl="$ubuntuCloudinitMirror""ipv4_static_ipv6_dhcp_interfaces.cfg"
				elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isStatic" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""ipv4_static_ipv6_static_interfaces.cfg" || cloudInitUrl="$ubuntuCloudinitMirror""ipv4_static_ipv6_static_interfaces.cfg"
				fi
			}
			[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && {
				if [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$rhelCloudinitMirrorCn""dhcp_interfaces.cfg" || cloudInitUrl="$rhelCloudinitMirror""dhcp_interfaces.cfg"
				elif [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isStatic" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$rhelCloudinitMirrorCn""ipv4_dhcp_ipv6_static_interfaces.cfg" || cloudInitUrl="$rhelCloudinitMirror""ipv4_dhcp_ipv6_static_interfaces.cfg"
				elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$rhelCloudinitMirrorCn""ipv4_static_ipv6_dhcp_interfaces.cfg" || cloudInitUrl="$rhelCloudinitMirror""ipv4_static_ipv6_dhcp_interfaces.cfg"
				elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isStatic" ]]; then
					[[ "$IsCN" == "cn" ]] && cloudInitUrl="$rhelCloudinitMirrorCn""ipv4_static_ipv6_static_interfaces.cfg" || cloudInitUrl="$rhelCloudinitMirror""ipv4_static_ipv6_static_interfaces.cfg"
				fi
			}
			networkAdapter="$interface4"
		elif [[ "$IPStackType" == "IPv6Stack" ]]; then
			if [[ "$Network6Config" == "isDHCP" ]]; then
				if [[ "$IsCN" == "cn" ]]; then
					AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv6_dhcp_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""dhcp_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirrorCn""dhcp_interfaces.cfg"
				else
					AlpineNetworkConf="$alpineNetcfgMirror""ipv6_dhcp_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirror""dhcp_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirror""dhcp_interfaces.cfg"
				fi
			elif [[ "$Network6Config" == "isStatic" ]]; then
				if [[ "$IsCN" == "cn" ]]; then
					AlpineNetworkConf="$alpineNetcfgMirrorCn""ipv6_static_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirrorCn""ipv6_static_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirrorCn""ipv6_static_interfaces.cfg"
				else
					AlpineNetworkConf="$alpineNetcfgMirror""ipv6_static_interfaces"
					[[ "$targetRelese" == 'Ubuntu' ]] && cloudInitUrl="$ubuntuCloudinitMirror""ipv6_static_interfaces.cfg"
					[[ "$targetRelese" == 'AlmaLinux' || "$targetRelese" == 'Rocky' ]] && cloudInitUrl="$rhelCloudinitMirror""ipv6_static_interfaces.cfg"
				fi
			fi
			networkAdapter="$interface6"
		fi
		if [[ "$IPStackType" == "BiStack" || "$IPStackType" == "IPv4Stack" ]]; then
			# Soft hack of irregular IPv4 configs.
			# Reserved empty variables for engineering debugging, if you are not known them well, don't uncomment with them!
			# BurnIrregularIpv4Status='1'
			# ipPrefix=""
			# ipMask=""
			[[ "$BurnIrregularIpv4Status" == "1" ]] && {
				actualIp4Gate="$GATE"
				# To add the following soft hacking commands in function "configure_ip()" of the initial file which is dedicated for AlpineLinux can let network service execute immediately at netboot kernel starting,
				# it has a similar effect with "d-i preseed/early_command" in the file "preseed.cfg" of Debian series.
				# A valid anchor is a comment of "# manual configuration" in this function.
				sed -i '/manual configuration/a\\t\tip link set dev '$interface4' up\n\t\tip addr add '$IPv4'/'$ipPrefix' dev '$interface4'\n\t\tip route add '$actualIp4Gate' dev '$interface4'\n\t\tip route add default via '$actualIp4Gate' dev '$interface4' onlink\n\t\techo '\''nameserver '$ipDNS1''\'' > /etc/resolv.conf\n\t\techo '\''nameserver '$ipDNS2''\'' >> /etc/resolv.conf' /tmp/boot/init
			}
		elif [[ "$IPStackType" == "IPv6Stack" ]]; then
			# Attention:
			# Configure networking in pure IPv6 or irregular IPv4 environment so that to let AlpineLinux netboot kernel to support to connect to the public network was not recognized by official at current(date 2023.08).
			# This is only belonged to an appertain of my ingenuity in this earth. I'm glad to introduce to you without any reservation that how I was accomplished to dealing with it.
			# By using "ip link set IPv6 network adaper", "ip -6 add IPv6 address and subnet", "ip -6 route add..." are similar with handling irregular IPv4s.
			# For pure IPv6 stack, static network configure method, we need to generate a nonexistent IPv4 configurations to make a cheat to let AlpineLinux to initiate network service.
			# For pure IPv6 stack, dhcp network configure method, in most of these environments, upstream networking topology may also has a IPv4 dhcp configuration but server won't get any public IPv4 address acrossing IPv4 route,
			# so we need to add IPv6 hijack commands after IPv4 dhcp configure method context after comment of "# automatic configuration" in function of "configure_ip()".
			# About deciding to write which different contents of "ip=..." in grub section, "ip=dhcp" is for IPv6 automatic method, for IPv6 manual method is like "ip=172.25.255.72:::255.255.255.0::eth0:::", no matter for menuentry of grub1 or grub2 format are all applicable.
			# All of these deceptions of above are only for let AlpineLinux netboot kernel to creating IPv6 network successfully during a temporary AlpineLinux environment in RAM
			# when installed as a formal AlpineLinux or Ubuntu or Windows, the networking configure files will be all rewritten so that the "fakeIpv4 ", etc. have no negative impacts to these finally installed target systems.
			if [[ "$Network6Config" == "isStatic" ]]; then
				fakeIpv4="172.25.255.72"
				fakeIpMask="255.255.255.0"
				hackIpv6Context="manual configuration"
			elif [[ "$Network6Config" == "isDHCP" ]]; then
				hackIpv6Context="automatic configuration"
			fi
			sed -i '/'"$hackIpv6Context"'/a\\t\tdepmod\n\t\tmodprobe ipv6\n\t\tip link set dev '$interface6' up\n\t\tip -6 addr add '$ip6Addr'/'$actualIp6Prefix' dev '$interface6'\n\t\tip -6 route add '$ip6Gate' dev '$interface6'\n\t\tip -6 route add default via '$ip6Gate' dev '$interface6' onlink\n\t\techo '\''nameserver '$ip6DNS1''\'' > /etc/resolv.conf\n\t\techo '\''nameserver '$ip6DNS2''\'' >> /etc/resolv.conf' /tmp/boot/init
		fi
		writeMultipleIpv4Addresses "$iAddrNum"
		writeMultipleIpv6Addresses "$i6AddrNum"
		if [[ "$setMotd" == "1" ]]; then
			ModifyMOTD=$(echo -e "rm -rf \$sysroot/etc/motd
cp ${AlpineMotd} \$sysroot/etc/profile.d/motd.sh
chmod a+x \$sysroot/etc/profile.d/motd.sh")
		else
			ModifyMOTD=""
		fi
		if [[ -z "$targetRelese" ]]; then
			NetcfgTemplate=$(echo -e "cp ${AlpineNetworkConf} \$sysroot/etc/network/tmp_interfaces")
		else
			NetcfgTemplate=""
		fi
		# All the following steps are processed in the temporary Alpine Linux.
		cat <<EOF | sed -i "${AlpineInitLineNum}r /dev/stdin" /tmp/boot/init
# Download an apposite network configure template and is used for replacing IP details in late stages, only for Alpine Linux.
${NetcfgTemplate}

# Configure temporary nameservers.
rm -rf \$sysroot/etc/resolv.conf
cp "${AlpineDnsFile}" "\$sysroot/etc/resolv.conf" || exit 1
mkdir -p "\$sysroot/usr/lib/installnet" || exit 1
cp -R /usr/lib/installnet/. "\$sysroot/usr/lib/installnet/" || exit 1

# Creat a file to storage various prerequisite initial configs.
( umask 077; : > "\$sysroot/root/alpine.config" ) || exit 1

# To determine CPU architecture.
echo "alpineArchitecture  "${alpineArchitecture} >> \$sysroot/root/alpine.config
echo "ubuntuArchitecture  "${ubuntuArchitecture} >> \$sysroot/root/alpine.config
echo "rhelArchitecture  "${rhelArchitecture} >> \$sysroot/root/alpine.config

# To determine main hard drive.
echo "IncDisk  "${IncDisk} >> \$sysroot/root/alpine.config

# To determine mirror, only for Alpine Linux.
echo "LinuxMirror  "${LinuxMirror} >> \$sysroot/root/alpine.config

# To determine the release of Alpine Linux.
echo "alpineVer  "${DIST} >> \$sysroot/root/alpine.config

# To determine the distribution and release of Redhat series or Ubuntu for target system.
echo "ubuntuDigital  "${ubuntuDigital} >> \$sysroot/root/alpine.config
echo "targetRelese  "${targetRelese} >> \$sysroot/root/alpine.config
echo "RedHatSeries  "${RedHatSeries} >> \$sysroot/root/alpine.config

# To determine the mirror of software for target system.
echo "targetLinuxMirror  "${targetLinuxMirror} >> \$sysroot/root/alpine.config

# To determine the mirror of security for target system.
echo "targetLinuxSecurityMirror  "${targetLinuxSecurityMirror} >> \$sysroot/root/alpine.config

# To determine timezone.
echo "TimeZone  "${TimeZone} >> \$sysroot/root/alpine.config

# To determine root password.
printf '%s\\n' 'rootPasswordHash  ${myPASSWORD}' >> \$sysroot/root/alpine.config

# To determine ssh port.
echo "sshPORT  "${sshPORT} >> \$sysroot/root/alpine.config

# To determine the name of network adapter.
echo "networkAdapter  "${networkAdapter} >> \$sysroot/root/alpine.config

# To determine the configuration method of IPv4 network is static or dhcp.
echo "Network4Config  "${Network4Config} >> \$sysroot/root/alpine.config

# To determine the details of IPv4 static.
echo "IPv4  "${IPv4} >> \$sysroot/root/alpine.config
echo "MASK  "${MASK} >> \$sysroot/root/alpine.config
echo "ipPrefix  "${ipPrefix} >> \$sysroot/root/alpine.config
echo "actualIp4Prefix  "${actualIp4Prefix} >> \$sysroot/root/alpine.config
echo "actualIp4Subnet  "${actualIp4Subnet} >> \$sysroot/root/alpine.config
echo "GATE  "${GATE} >> \$sysroot/root/alpine.config
echo "actualIp4Gate  "${actualIp4Gate} >> \$sysroot/root/alpine.config
echo "BurnIrregularIpv4Status  "${BurnIrregularIpv4Status} >> \$sysroot/root/alpine.config
echo "ipDNS1  "${ipDNS1} >> \$sysroot/root/alpine.config
echo "ipDNS2  "${ipDNS2} >> \$sysroot/root/alpine.config
echo "iAddrNum  "${iAddrNum} >> \$sysroot/root/alpine.config
echo "writeIpsCmd  "'''${writeIpsCmd}''' >> \$sysroot/root/alpine.config

# To determine the configuration method of IPv6 network is static or dhcp.
echo "Network6Config  "${Network6Config} >> \$sysroot/root/alpine.config

# To determine the details of IPv6 static.
echo "ip6Addr  "${ip6Addr} >> \$sysroot/root/alpine.config
echo "ip6Mask  "${ip6Mask} >> \$sysroot/root/alpine.config
echo "actualIp6Prefix  "${actualIp6Prefix} >> \$sysroot/root/alpine.config
echo "ip6Gate  "${ip6Gate} >> \$sysroot/root/alpine.config
echo "ip6DNS1  "${ip6DNS1} >> \$sysroot/root/alpine.config
echo "ip6DNS2  "${ip6DNS2} >> \$sysroot/root/alpine.config
echo "i6AddrNum  "${i6AddrNum} >> \$sysroot/root/alpine.config
echo "writeIp6sCmd  "'''${writeIp6sCmd}''' >> \$sysroot/root/alpine.config

# To determine whether to disable IPv6 modules.
echo "setIPv6  "${setIPv6} >> \$sysroot/root/alpine.config

# To determine hostname.
echo "HostName  "${HostName} >> \$sysroot/root/alpine.config

# To determine whether in a virtual or physical hardware.
echo "virtualizationStatus  "${virtualizationStatus} >> \$sysroot/root/alpine.config

# To determine console display for Linux kernel.
echo "serialConsolePropertiesForGrub  "${serialConsolePropertiesForGrub} >> \$sysroot/root/alpine.config

# To determine whether to configure fail2ban.
echo "setFail2banStatus  "${setFail2banStatus} >> \$sysroot/root/alpine.config

# Add customized motd.
${ModifyMOTD}

# To determine whether to delete motd for target system.
echo "setMotd  "${setMotd} >> \$sysroot/root/alpine.config

# To determine whether to enable low memory mode so that reduce preconditioning components to make sure installation succeed on 768MB and lower.
echo "lowMemMode  "${lowMemMode} >> \$sysroot/root/alpine.config

# To determine the url of dd image.
printf '%s\n' $(quoteDdConfigValue "DDURL  $DDURL") >> "\$sysroot/root/alpine.config"

# To determine decompress method for dd package.
printf '%s\n' $(quoteDdConfigValue "DEC_CMD  $DEC_CMD") >> "\$sysroot/root/alpine.config"

# The official Ubuntu image is downloaded and hash-checked before it is converted.
printf '%s\\n' 'installnetUbuntuFormat  ${installnetUbuntuFormat:-}' 'ubuntuImageSha  ${ubuntuImageSha:-}' >> "\$sysroot/root/alpine.config"

# To determine the url of Linux Cloud-init file.
echo "cloudInitUrl  "${cloudInitUrl} >> \$sysroot/root/alpine.config

# To determine the url of Windows cmd init file.
echo "windowsStaticConfigCmd  "${windowsStaticConfigCmd} >> \$sysroot/root/alpine.config

# Download initial program.
cp "${AlpineInitFile}" "\$sysroot/etc/local.d/${AlpineInitFileName}" || exit 1

# Set initial program to execute automatically.
chmod a+x \$sysroot/etc/local.d/${AlpineInitFileName}
ln -s /etc/init.d/local \$sysroot/etc/runlevels/default/
EOF
	fi
elif [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]] || [[ "$linux_relese" == 'fedora' ]]; then
	AuthMethod="authselect --useshadow --passalgo sha512"
	SetTimeZone="timezone --utc ${TimeZone}"
	if [[ "$linux_relese" == 'centos' ]] || [[ "$linux_relese" == 'rockylinux' ]] || [[ "$linux_relese" == 'almalinux' ]]; then
		if [[ "$RedHatSeries" -ge "8" ]]; then
			RedHatUrl="url --url=${LinuxMirror}/${DIST}/BaseOS/${VER}/os/"
			RepoAppStream="repo --name=\"AppStream\" --baseurl=${LinuxMirror}/${DIST}/AppStream/${VER}/os/"
			[[ "$linux_relese" != 'centos' ]] && RepoExtras="repo --name=\"extras\" --baseurl=${LinuxMirror}/${DIST}/extras/${VER}/os/"
		elif [[ "$linux_relese" == 'centos' ]] && [[ "$RedHatSeries" -le "7" ]]; then
			RedHatUrl="url --url=${LinuxMirror}/${DIST}/os/${VER}/"
			RepoUpdates="repo --name=\"updates\" --baseurl=${LinuxMirror}/${DIST}/updates/${VER}/"
			AuthMethod="auth --useshadow --passalgo=sha512"
			SetTimeZone="timezone --isUtc ${TimeZone}"
		fi
		InstallEpel="dnf install epel-release -y"
	elif [[ "$linux_relese" == 'fedora' ]]; then
		RedHatUrl="url --url=${LinuxMirror}/releases/${DIST}/Server/${VER}/os/"
		# Must configure additional repos for Fedora.
		# Reference: https://bugzilla.redhat.com/show_bug.cgi?id=1773111
		if [[ "$IsCN" == "cn" ]]; then
			RepoUpdates="repo --name=\"updates\" --baseurl=https://mirrors.bfsu.edu.cn/fedora/updates/${DIST}/Everything/${VER}/"
			RepoEverything="repo --name=\"Everything\" --baseurl=https://mirrors.ustc.edu.cn/fedora/releases/${DIST}/Everything/${VER}/os/"
		else
			RepoUpdates="repo --name=\"updates\" --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=updates-released-f${DIST}&arch=${VER}"
			RepoEverything="repo --name=\"Everything\" --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=fedora-${DIST}&arch=${VER}"
		fi
	fi
	# Reference: https://mirrors.ustc.edu.cn/help/rocky.html
	#            https://mirrors.ustc.edu.cn/help/fedora.html
	#            https://mirrors.ustc.edu.cn/help/epel.html
	[[ "$IsCN" == "cn" ]] && {
		if [[ "$linux_relese" == 'rockylinux' ]]; then
			BaseUrl="dl.rockylinux.org/\$contentdir"
			TargetCnUrl="mirrors.ustc.edu.cn/rocky"
			[[ "$RedHatSeries" -le "8" ]] && ReposProperties="Rocky" || ReposProperties="rocky"
		elif [[ "$linux_relese" == 'fedora' ]]; then
			BaseUrl="download.example/pub/fedora/linux"
			TargetCnUrl="mirrors.tuna.tsinghua.edu.cn/fedora"
			ReposProperties="fedora"
		fi
		ReplaceReposToCn="sed -e 's|^metalink=|#metalink=|g' \
-e 's|^mirrorlist=|#mirrorlist=|g' \
-e 's|^#baseurl=http://$BaseUrl|baseurl=https://$TargetCnUrl|g' \
-i.bak \
/etc/yum.repos.d/$ReposProperties*.repo"
		ReplaceEpelToCn="sed -e 's|^metalink=|#metalink=|g' \
-e 's|^#baseurl=https\?://download.fedoraproject.org/pub/epel/|baseurl=http://mirror.nju.edu.cn/epel/|g' \
-e 's|^#baseurl=https\?://download.example/pub/epel/|baseurl=http://mirror.nju.edu.cn/epel/|g' \
-i.bak \
/etc/yum.repos.d/epel*.repo"
		[[ "$linux_relese" == 'centos' || "$linux_relese" == 'almalinux' ]] && ReplaceReposToCn=""
		RestoreRepoCiscoOpenH26x="sed -ri 's|^#metalink=|metalink=|g' /etc/yum.repos.d/epel-cisco*.repo"
		[[ "$linux_relese" == 'fedora' ]] && {
			ReplaceEpelToCn=""
			RestoreRepoCiscoOpenH26x="sed -ri 's|^#metalink=|metalink=|g' /etc/yum.repos.d/$ReposProperties-cisco*.repo"
		}
	}
	# If network adapter is redirected, the "eth0" is default.
	# --bootproto="a value" is exclusive to IPv4, --bootproto=dhcp is IPv4 DHCP, --bootproto=static is IPv4 Static.
	# --ipv6="a vaild IPv6 address/netmask bits" is for IPv6 static, and then --ipv6gateway="a valid IPv6 gateway" is necessary, --ipv6=auto is for IPv6 DHCP.
	# For IPv6 only network environment, no matter dhcp or static, IPv4 configuration must be disabled(--noipv4),
	# in this situation, CentOS 7 doesn't accept any IPv4 DNS value.
	# Reference: https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/system_design_guide/kickstart-commands-and-options-reference_system-design-guide#network_kickstart-commands-for-network-configuration
	writeMultipleIpv4Addresses "$iAddrNum" "" '/etc/NetworkManager/system-connections/'$interface'.nmconnection'
	writeMultipleIpv6Addresses "$i6AddrNum" "" '/etc/NetworkManager/system-connections/'$interface'.nmconnection'
	if [[ "$IPStackType" == "IPv4Stack" ]]; then
		if [[ "$Network4Config" == "isDHCP" ]]; then
			NetConfigManually="network --device=$interface --bootproto=dhcp --ipv6=auto --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
		elif [[ "$Network4Config" == "isStatic" ]]; then
			NetConfigManually="network --device=$interface --bootproto=static --ip=$IPv4 --netmask=$actualIp4Subnet --gateway=$GATE --ipv6=auto --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
		fi
	elif [[ "$IPStackType" == "BiStack" ]]; then
		if [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
			NetConfigManually="network --device=$interface --bootproto=dhcp --ipv6=auto --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
		elif [[ "$Network4Config" == "isDHCP" ]] && [[ "$Network6Config" == "isStatic" ]]; then
			NetConfigManually="network --device=$interface --bootproto=dhcp --ipv6=$ip6Addr/$actualIp6Prefix --ipv6gateway=$ip6Gate --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
			# By adding multiple IPv6 addresses is only support these servers which are configurated in IPv4 networking in temporary environment of anaconda during the installation at current.
			[[ "$i6AddrNum" -ge "2" ]] && NetConfigManually="network --device=$interface --bootproto=dhcp --nameserver=$ipDNS --hostname=$HostName --onboot=on"
		elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isDHCP" ]]; then
			NetConfigManually="network --device=$interface --bootproto=static --ip=$IPv4 --netmask=$actualIp4Subnet --gateway=$GATE --ipv6=auto --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
		elif [[ "$Network4Config" == "isStatic" ]] && [[ "$Network6Config" == "isStatic" ]]; then
			NetConfigManually="network --device=$interface --bootproto=static --ip=$IPv4 --netmask=$actualIp4Subnet --gateway=$GATE --ipv6=$ip6Addr/$actualIp6Prefix --ipv6gateway=$ip6Gate --nameserver=$ipDNS,$ip6DNS --hostname=$HostName --onboot=on"
			[[ "$i6AddrNum" -ge "2" ]] && NetConfigManually="network --device=$interface --bootproto=static --ip=$IPv4 --netmask=$actualIp4Subnet --gateway=$GATE --nameserver=$ipDNS --hostname=$HostName --onboot=on"
		fi
	elif [[ "$IPStackType" == "IPv6Stack" ]]; then
		if [[ "$Network6Config" == "isDHCP" ]]; then
			NetConfigManually="network --device=$interface --bootproto=dhcp --ipv6=auto --nameserver=$ip6DNS --hostname=$HostName --onboot=on --activate --noipv4"
		elif [[ "$Network6Config" == "isStatic" ]]; then
			NetConfigManually="network --device=$interface --bootproto=dhcp --ipv6=$ip6Addr/$actualIp6Prefix --ipv6gateway=$ip6Gate --nameserver=$ip6DNS --hostname=$HostName --onboot=on --activate --noipv4"
		fi
	fi
	cat >/tmp/boot/ks.cfg <<EOF
# platform x86, AMD64, or Intel EM64T, or ARM aarch64

# Firewall configuration
firewall --enabled --ssh

# Use network installation and configure temporary mirrors
${RedHatUrl}
${RepoAppStream}
${RepoExtras}
${RepoUpdates}
${RepoEverything}

# Root password
rootpw --iscrypted ${myPASSWORD}

# System authorization information
${AuthMethod}

# Disable system configuration
firstboot --disable

# System language
lang en_US

# Keyboard layouts
keyboard us

# SELinux configuration
selinux --disabled

# Kdump configuration
%addon com_redhat_kdump --disable
%end

# Use text install
text

# unsupported_hardware
# vnc
# dont't config display manager
skipx

# System Timezone
${SetTimeZone}

# Network Configuration
${NetConfigManually}

# System bootloader configuration
bootloader --location=mbr --boot-drive=${ksIncDisk} --append="rhgb quiet crashkernel=0 net.ifnames=0 biosdevname=0 ipv6.disable=1 ${serialConsolePropertiesForGrub}"

# Scope Anaconda probing and clearing to the planned disks
${ignoreDisk}
zerombr
${clearPart}

# Disk partitioning information
${FormatDisk}

# Reboot after installation
reboot

%packages --ignoremissing
@^minimal-environment
%end

# Enable services
# services --enabled=

# All modified command should only be executed between %post and %end location!
%post --interpreter=/bin/bash

# Config mirrors for servers in mainland of China to avoid of executing yum/dnf too slow
${ReplaceReposToCn}

# Install and config dnf and epel
yum install dnf -y
${InstallEpel}
${ReplaceEpelToCn}
${RestoreRepoCiscoOpenH26x}
dnf install fail2ban -y
dnf install bind-utils curl file lrzsz net-tools vim wget xz -y

# Disable selinux
sed -ri "/^#?SELINUX=.*/c\SELINUX=disabled" /etc/selinux/config

# Allow password login
sed -ri "/^#?PermitRootLogin.*/c\PermitRootLogin yes" /etc/ssh/sshd_config
sed -ri "/^#?PasswordAuthentication.*/c\PasswordAuthentication yes" /etc/ssh/sshd_config
# Change ssh port
sed -ri "/^#?Port.*/c\Port ${sshPORT}" /etc/ssh/sshd_config
# Enable ssh service
systemctl enable sshd
systemctl restart sshd

# Add new ssh port for firewalld
sed -i '6i \ \ <port port="${sshPORT}" protocol="tcp"/>' /etc/firewalld/zones/public.xml
sed -i '7i \ \ <port port="${sshPORT}" protocol="udp"/>' /etc/firewalld/zones/public.xml
# Allowance of IPv4 and IPv6 access
echo -e "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<direct>\n  <rule ipv=\"ipv4\" table=\"filter\" chain=\"INPUT\" priority=\"0\">-p icmp --icmp-type 32 -j DROP</rule>\n  <rule ipv=\"ipv4\" table=\"filter\" chain=\"INPUT\" priority=\"1\">-p icmp -j ACCEPT</rule>\n  <rule ipv=\"ipv6\" table=\"filter\" chain=\"INPUT\" priority=\"0\">-p icmpv6 --icmpv6-type 128 -j DROP</rule>\n  <rule ipv=\"ipv6\" table=\"filter\" chain=\"INPUT\" priority=\"1\">-p icmpv6 -j ACCEPT</rule>\n</direct>" > /etc/firewalld/direct.xml
# Reload firewalld service
firewall-cmd --reload

# Generate Fail2Ban config
touch /etc/fail2ban/jail.d/local.conf
echo -ne "[DEFAULT]\nbanaction = firewallcmd-ipset\nbackend = systemd\n\n[sshd]\nenabled = true" > /etc/fail2ban/jail.d/local.conf
# Allow Fail2Ban to access logs
touch /var/log/fail2ban.log
sed -i -E 's/^(logtarget =).*/\1 \/var\/log\/fail2ban.log/' /etc/fail2ban/fail2ban.conf
# Enable Fail2Ban service
systemctl enable fail2ban
systemctl restart fail2ban

# Add multiple IPv4 addresses
${deleteOriginalIpv4Coning}
${addIpv4AddrsForRedhat}

# Add multiple IPv6 addresses
${deleteOriginalIpv6Coning}
${setIpv6ConfigMethodForRedhat}
${addIpv6AddrsForRedhat}

# Clean logs and kickstart files
rm -rf /root/anaconda-ks.cfg
rm -rf /root/install.*log
rm -rf /root/original-ks.cfg

%end

EOF
	# If network adapter is not redirected, delete this setting to new system.
	[[ "$setInterfaceName" == "0" ]] && sed -i 's/ net.ifnames=0 biosdevname=0//g' /tmp/boot/ks.cfg
	# Support to add --setipv6 "0" to disable IPv6 modules permanently.
	[[ "$setIPv6" == "1" ]] && sed -i 's/ipv6.disable=1//g' /tmp/boot/ks.cfg
	# Support to disable fail2ban manually.
	[[ "$setFail2banStatus" == "0" ]] && sed -i "/fail2ban/d" /tmp/boot/ks.cfg

	[[ "$UNKNOWHW" == '1' ]] && sed -i 's/^unsupported_hardware/#unsupported_hardware/g' /tmp/boot/ks.cfg
	[[ "$(echo "$DIST" | grep -o '^[0-9]\{1\}')" == '5' ]] && sed -i '0,/^%end/s//#%end/' /tmp/boot/ks.cfg
fi

# find . | cpio -H newc --create --verbose | gzip -1 > /tmp/initrd.img
if ! ( set -o pipefail; find . | cpio -o -H newc | gzip -1 >/tmp/initrd.img ); then
    printf '%s\n' 'Failed to repack the installer initramfs.' >&2
    exit 1
fi

if [[ "$loaderMode" == "1" ]]; then
	if ! installnetExportLoader kernel /tmp/vmlinuz /tmp/initrd.img; then
		printf '%s\n' 'Loader export failed. Check the kernel and initrd or available space.' >&2
		exit 1
	fi
	printf '%s\n' 'Loader export complete.'
else
	if ! installnetPrepareGrub kernel /tmp/vmlinuz /tmp/initrd.img; then
		printf '%s\n' 'Boot preparation failed. Review the errors before rebooting.' >&2
		exit 1
	fi
	printf '%s\n' 'Installer boot is prepared. Reboot when ready.'
fi
exit 0
