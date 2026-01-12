#! /bin/sh
source ./var_define.sh


#================================================================
# function name: delete_all_log
# parameter: void
# delete all files under aimed path
#================================================================
delete_all_log()
{
    rm -rf $fip_path/collector_level1/log/*
    rm -rf $fip_path/collector_level2/log/*
    rm -rf $fip_path/contract_manage/log/*
    rm -rf $fip_path/historical_quot/log/*
    rm -rf $fip_path/proxy/log/*
    rm -rf $fip_path/real_quot/log/*
}


#=================================================================
# function name: delete_all_debug_info
# parameter: void
# delete all named files under aimed path
#=================================================================
delete_all_debug_info()
{
    rm -rf $fip_path/collector_level1/bin/debug_info_*
    rm -rf $fip_path/collector_level2/bin/debug_info_*
    rm -rf $fip_path/contract_manage/bin/debug_info_*
    rm -rf $fip_path/historical_quot/bin/debug_info_*
    rm -rf $fip_path/proxy/bin/debug_info_*
    rm -rf $fip_path/real_quot/bin/debug_info_*
}


#=================================================================
# function name: delete_date_log
# parameter: $1 file-name
# delete all named files under aimed path
#=================================================================
delete_date_log()
{
    echo $1
    rm -rf $fip_path/collector_level1/log/$1
    rm -rf $fip_path/collector_level2/log/$1
    rm -rf $fip_path/contract_manage/log/$1
    rm -rf $fip_path/historical_quot/log/$1
    rm -rf $fip_path/proxy/log/$1
    rm -rf $fip_path/real_quot/log/$1
}

dellog_main()
{
    if [[ -n $1 ]];
    then
        total="*$1*"
        delete_date_log $total
    else
        delete_all_log
        delete_all_debug_info
    fi
}

#entry here
echo $1
dellog_main $1
#endline
