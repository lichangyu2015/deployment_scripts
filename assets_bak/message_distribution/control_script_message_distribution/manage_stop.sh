#!/bin/bash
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

### function ###
function log_msg()
{
    color=${1}
    log_info=${2}
    printf "${color}[MSG] %-25s %-15s${normal}\n" ${EXE_NAME} ${log_info}
}
cd ../server_message_distribution/bin
EXE_NAME="message_distribution"
show_time=`date '+%Y-%m-%d %H:%M:%S'`
show_log=',message_distribution,stop'

pids=$(ps -ef | grep -w ${EXE_NAME} | grep -v grep |grep -v "gdb"|grep -v ".*[.]sh" | awk '{print $2}')
for pid in ${pids}
do
     kill -9 ${pid}
done

cd ../log
touch dfitc_message_distribution.log
echo ${show_time}${show_log} >> dfitc_message_distribution.log

log_msg ${red} "stopped"

