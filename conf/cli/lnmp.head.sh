#!/bin/bash
export PATH=$PATH:/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin:~/bin

# Check if user is root
if [ $(id -u) != "0" ]; then
    echo "Error: You must be root to run this script!"
    exit 1
else
    if env |grep -q SUDO; then
        acme_sh_sudo="-f"
    fi
fi

echo "+-------------------------------------------+"
echo "|   NextLNMP 服务器管理工具 by iLang Inc.   |"
echo "+-------------------------------------------+"
echo "|          https://nextlnmp.cn              |"
echo "+-------------------------------------------+"

PHPFPMPIDFILE=/usr/local/php/var/run/php-fpm.pid

# ===== 栈参数（公共函数据此适配，改这里不要改 common.sh）=====
Stack_Web='nginx'
Vhost_Dir='/usr/local/nginx/conf/vhost'
Web_SSL_Dir='/usr/local/nginx/conf/ssl'
Web_Initd='/etc/init.d/nginx'

arg1=$1
arg2=$2


# ===== NextLNMP CLI 公共函数库（由 tools/build-cli.sh 拼装，勿直接编辑生成物）=====
