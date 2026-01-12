#!/bin/sh  

source ./var_define.sh

#------------------------------------------------------------------------------  
# function name: CheckProcess  
# parameter: process name
# check special process information.
#------------------------------------------------------------------------------
CheckProcess() #name
{
    # check input para.
    if [ "$1" = "" ];
    then  
        echo "CheckProcess input para is empty." 
    fi  

    PROCESS_NUM=`ps -ef | grep "$1" | grep -v "grep" | wc -l` 

    echo "$1 's process num: $PROCESS_NUM."
}


#------------------------------------------------------------------------------  
# function name: CheckPortConn  
# parameter: port no
# check special port information.
#------------------------------------------------------------------------------ 
CheckPortConn() #port
{
    # check input para.
    if [ "$1" = "" ];
    then  
        echo "CheckPortConn input para is empty." 
    fi  

    CONN_NUM=`netstat -tn 2>/dev/null | grep "ESTABLISHED"| awk '{print $4}' | grep :$1 | wc -l` 

    echo "port<$1> 's connect num: $CONN_NUM."
}


#------------------------------------------------------------------------------  
# function name: CheckListen  
# parameter: port no
# check special port listen information.
#------------------------------------------------------------------------------ 
CheckListen() #port
{
    # check input para.
    if [ "$1" = "" ];
    then
        echo "CheckListen input para is empty."
    fi  

    LISTEN_INFO=`netstat -ant | grep $1 | grep "LISTEN"| awk '{print $4}'` 

    echo "port<$1> listen information: <$LISTEN_INFO>."
}


#------------------------------------------------------------------------------  
# function name: check_svr_2_quot  
# parameter: void
# check quot level2 server's status.
#------------------------------------------------------------------------------ 
check_svr_2_quot(){
    CheckProcess $real_quot_name

    CheckPortConn $real_quot_lsn_port1
    CheckPortConn $real_quot_lsn_port2
    CheckPortConn $real_quot_lsn_port3
    CheckPortConn $real_quot_lsn_port4

    CheckListen $real_quot_lsn_port1
    CheckListen $real_quot_lsn_port2
    CheckListen $real_quot_lsn_port3
    CheckListen $real_quot_lsn_port4
}


#------------------------------------------------------------------------------  
# function name: check_svr_2_proxy  
# parameter: void
# check proxy level2 server's status.
#------------------------------------------------------------------------------ 
check_svr_2_proxy(){
    CheckProcess  $proxy_name
    CheckPortConn $proxy_lsn_port_tcp
    CheckPortConn $proxy_lsn_port_ws
    CheckPortConn $proxy_lsn_port_wss

    CheckListen $proxy_lsn_port_tcp
    CheckListen $proxy_lsn_port_ws
    CheckListen $proxy_lsn_port_wss
}


#------------------------------------------------------------------------------  
# function name: collector1  
# parameter: void
# check collector server's status.
#------------------------------------------------------------------------------ 
check_collector1(){
    CheckProcess  $collect_lev1_name
    CheckPortConn $collect_lev1_lsn_port_tcp
    CheckListen   $collect_lev1_lsn_port_tcp
}


#------------------------------------------------------------------------------  
# function name: collector  
# parameter: void
# check collector server's status.
#------------------------------------------------------------------------------ 
check_collector2(){
    CheckProcess  $collect_lev2_name
    CheckPortConn $collect_lev2_lsn_port_tcp
    CheckListen   $collect_lev2_lsn_port_tcp
}


#------------------------------------------------------------------------------  
# function name: contract_manage  
# parameter: void
# check proxy level2 server's status.
#------------------------------------------------------------------------------ 
check_contract_manage(){
    CheckProcess  $contract_manage_name
    CheckPortConn $contract_manage_lsn_port_tcp
    CheckListen   $contract_manage_lsn_port_ws
}


#------------------------------------------------------------------------------
# function name: check_hist_quot
# parameter: void
# check hist server's status
#------------------------------------------------------------------------------
check_hist_quot(){
    CheckProcess  $historical_quot_name
    CheckPortConn $historical_quot_lsn_port
    CheckListen   $historical_quot_lsn_port
}
#------------------------------------------------------------------------------
# function name: check_quot_load
# parameter: void
# check quot load's status
#------------------------------------------------------------------------------
check_quot_load() {
    CheckProcess $quot_load_name
}

#------------------------------------------------------------------------------
# function name: check_info
# parameter: void
# check info server's status
#------------------------------------------------------------------------------
check_info() {
    CheckProcess  $info_name
    CheckPortConn $info_lsn_port_http
    CheckListen   $info_lsn_port_http
}


#------------------------------------------------------------------------------
# function name: check_info_mng
# parameter: void
# check info_manage server's status
#------------------------------------------------------------------------------
check_info_mng() {
    CheckProcess  $info_mng_name
    CheckPortConn $info_lsn_mng_port_http
    CheckListen   $info_lsn_mng_port_http
}


#------------------------------------------------------------------------------
# function name: check_all_2_svr  
# parameter: void
# check all level2 server's status.
#------------------------------------------------------------------------------
check_all_2_svr(){
    check_collector2
    check_contract_manage
    check_svr_2_quot
    check_hist_quot
    check_svr_2_proxy
    check_quot_load
    check_info
    check_info_mng
}


#-----------------------------------------------------------------------------
# function name: show_usage
# parameter: void
# show all operate choice
#-----------------------------------------------------------------------------
show_usage() {
    echo "Usage: check.sh command:"
    echo "check.sh [all | real | proxy | contract | collector1 | collector2 | hist_quot | quot | INFO | info_mng | all]"
    echo "eg: check.sh quot"
    echo "eg: check.sh all"
}


#------------------------------------------------------------------------------
# function name: check_main  
# parameter: void
# all check list.
#------------------------------------------------------------------------------
check_main() #para
{
    if [[ -n $1 ]];
    then
        case $1 in
            real)       check_svr_2_quot;break;;
            proxy)      check_svr_2_proxy;break;;
            contract)   check_contract_manage;break;;
            collector2) check_collector2;break;;
            collector1) check_collector1;break;;
            hist_quot)  check_hist_quot;break;;
            quot)       check_quot_load;break;;
            INFO)       check_info;break;;
            info_mng)   check_info_mng;break;;
            all)        check_all_2_svr;break;;
            *) show_usage;;
        esac
    else 
        show_usage;
    fi    
}


#entry here.
check_main $1


#end line.