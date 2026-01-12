#!/usr/bin/sh
##############################################
### colors ###
readonly  normal=$'\e[m'
readonly     red=$'\e[1;31m'
readonly   green=$'\e[1;32m'
readonly  yellow=$'\e[1;33m'
readonly    blue=$'\e[1;34m'
readonly  purple=$'\e[1;35m'
readonly    cyan=$'\e[1;36m'
readonly   debug=$'\e[42;37m'
readonly    info=$'\e[46;37m'
readonly    warn=$'\e[43;37m'
readonly   error=$'\e[41;37m'
##############################################

cd ../server_message_distribution/bin
res=0
EXE_NAME=message_distribution
CUR_PATH=`pwd`
time=`date '+%Y%m%d%H%M%S'`
show_time=`date '+%Y-%m-%d %H:%M:%S'`
show_log=',message_distribution,start'
chmod +x ./${EXE_NAME}
nohup ./${EXE_NAME} > ${time}.log 2>&1 &

sleep 0.2

pid=$(/usr/sbin/pidof "${EXE_NAME}")
if [ -n "$pid" ];then
    in_cur_path=`ls -l /proc/$pid/exe | grep -c ${CUR_PATH}`
    if [[ ${in_cur_path} == 1 ]]; then
        echo -e "${cyan}[INF] ${EXE_NAME} runing. pid=${pid}.${normal}"
    else 
        echo -e "${cyan}[INF] ${EXE_NAME} runing other process. pid=${pid}.${normal}"
    fi
	cd ../log
	touch dfitc_message_distribution.log
	echo ${show_time}${show_log} >> dfitc_message_distribution.log
else
    echo -e "${cyan}[INF] ${EXE_NAME} stoped. ${normal}"
fi

res=${?}
exit ${res}


