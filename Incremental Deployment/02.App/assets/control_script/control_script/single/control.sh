#! /bin/sh

source ./var_define.sh
ls_date=`date +%Y%m%d.%H.%M.%S`
#------------------------------------------------------------------------------  
# function name: start_special_process  
# parameter: 1:dir 2:exe name
# start special process.
#------------------------------------------------------------------------------ 
start_special_process() #dir #exe_name
{
    cd $1   
    chmod +x $2

    echo "start" $2 "...."
    nohup "./"$2 > debug_info_${ls_date}.txt 2>&1 & 
    sleep 1  
    cd -
}


#------------------------------------------------------------------------------  
# function name: stop_special_process  
# parameter: exe name
# stop special process.
#------------------------------------------------------------------------------ 
stop_special_process() #name
{
    PROCESS=`ps -ef|grep -w $1|grep -v grep|grep -v PPID|awk '{ print $2}'`
    if [[ -z $PROCESS ]];then
        echo "$1 process is not run."
    fi
    for i in $PROCESS
    do
        echo "Kill the $1 process [ $i ]"
        kill -9 $i
    done
}


#------------------------------------------------------------------------------  
# function name: control_2_start  
# parameter: void
# all start control list.
#------------------------------------------------------------------------------ 
control_2_start() #para1 #para2
{
    if [[ -n $1 ]];
    then
        case $2 in
            collector1) start_special_process $collect_lev1_dir $collect_lev1_name;break;;
            collector2) start_special_process $collect_lev2_dir $collect_lev2_name;break;;
            real)       start_special_process $real_quot_dir $real_quot_name;break;;
            hist_quot)  start_special_process $historical_quot_dir $historical_quot_name;break;;
            quot_load)  start_special_process $quot_load_dir $quot_load_name;break;;
            info)       start_special_process $info_dir $info_name;break;;
            mini)       start_special_process $miniinfo_dir $mini_name;break;;
            info_mng)   start_special_process $info_mng_dir $info_mng_name;break;;
            mini_mng)   start_special_process $info_mng_dir $info_mng_name;break;;
            user)       start_special_process $user_dir $user_name;break;;
            login)      start_special_process $login_dir $login_name;break;;
            anls)	start_special_process $anls_dir $anls_name;break;;
            collection) start_special_process $collection_dir $collection_name;break;;
	    info_all)   start_special_process $info_dir $info_name;
                        start_special_process $info_mng_dir $info_mng_name;
                        break;;
            all)  start_special_process $collect_lev2_dir $collect_lev2_name;
                  start_special_process $multi_contract_manage_dir $multi_contract_manage_name;
                  start_special_process $real_quot_dir $real_quot_name;
                  start_special_process $historical_quot_dir $historical_quot_name;
		  start_special_process $multi_proxy_dir $multi_proxy_name;
		  start_special_process $cffe_collect_lev1_dir $cffe_collect_lev1_name;
		  start_special_process $czce_collect_lev1_dir $czce_collect_lev1_name;
                  start_special_process $shfe_collect_lev1_dir $shfe_collect_lev1_name;
                  start_special_process $ine_collect_lev1_dir $ine_collect_lev1_name;
                  start_special_process $cffe_real_quot_dir $cffe_real_quot_name;
                  start_special_process $czce_real_quot_dir $czce_real_quot_name;
                  start_special_process $shfe_real_quot_dir $shfe_real_quot_name;
                  start_special_process $ine_real_quot_dir $ine_real_quot_name;
                  start_special_process $cffe_historical_quot_dir $cffe_historical_quot_name;
                  start_special_process $czce_historical_quot_dir $czce_historical_quot_name;
                  start_special_process $shfe_historical_quot_dir $shfe_historical_quot_name;
                  start_special_process $ine_historical_quot_dir $ine_historical_quot_name;
                  break;;
            *)  show_usage;;
        esac
    else 
          show_usage
    fi    
}


#------------------------------------------------------------------------------  
# function name: control_2_stop  
# parameter: void
# all stop control list.
#------------------------------------------------------------------------------ 
control_2_stop() #para1 #para2
{
    if [[ -n $1 ]];
    then
        case $2 in
            collection) stop_special_process $collection_name;break;;
            mini)       stop_special_process $mini_name;break;;
            mini_mng)   stop_special_process $info_mng_name;break;;
	    all)        stop_special_process $mini_name;
                        stop_special_process $info_mng_name;
                        stop_special_process $collection_name;
                        break;;
            *)     show_usage;;
        esac
    else 
        show_usage
    fi    
}


#------------------------------------------------------------------------------
# function name: control_2_restart
# parameter: void
# all stop control list.
#------------------------------------------------------------------------------
control_2_restart() #para1 #para2
{
    if [[ -n $1 ]];
    then
        case $2 in
            collection) stop_special_process $collection_name;break;;
            mini)       stop_special_process $mini_name;break;;
            mini_mng)   stop_special_process $info_mng_name;break;;
            all)        stop_special_process $mini_name;
                        stop_special_process $info_mng_name;
                        stop_special_process $collection_name;
                        break;;
            *)     show_usage;;
        esac
    else
        show_usage
    fi
}


#-----------------------------------------------------------------------------
# function name: show_usage
# parameter: void
# show all user operate
#-----------------------------------------------------------------------------
show_usage() {
    echo "Usage: control.sh command:"
    echo "control.sh < start | stop > < all | collector2 | collector1 | real | hist_quot | quot_load | info | info_mng | info_all | cffe_collector1 |
czce_collector1 |  shfe_collector1 | ine_collector1 | cffe_real | czce_real | shfe_real | ine_real | cffe_hist | czce_hist | shfe_hist | ine_hist | contract | proxy | user | login | anls>"
    echo "eg: control.sh start quot"
    echo "eg: control.sh stop all"
}


#------------------------------------------------------------------------------
# function name: control_main  
# parameter: void
# all control list.
#------------------------------------------------------------------------------
control_main() #para1 #para2
{
    if [[ -n $1 ]];
    then
        case $1 in
            start) control_2_start $1 $2;break;;
            stop) control_2_stop $1 $2;break;;
            restart) control_2_restart $1 $2;break;;
            *) show_usage;;
        esac
    else 
        show_usage
    fi    
}


#entry here.
echo "this first para is $1"
echo "this second para is $2"
control_main $1 $2


#end line.
