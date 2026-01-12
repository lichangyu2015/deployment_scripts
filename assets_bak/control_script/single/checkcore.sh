#!/bin/bash
source ./var_define.sh
#find files contains a keyword
keyword=core

#echo -e "\nPlease input your specified path:"
dir=$fip_path/collector_level2/bin
#判断该路径是否存在，并且是目录，不存在输出提示
test ! -d $dir && echo -e "The $dir is not exist in your system.\n\n" && exit 0

echo -e "\n---------------You find files are:---------------\n"

#统计文件个数
file_count=0
#递归查看所有目录，即最深路径，不显示空行
file_list=`ls -R $dir 2> /dev/null | grep -v '^$'`
for file_name in $file_list
do
    temp=`echo $file_name | sed 's/:.*$//g'`
    if [ "$file_name" != "$temp" ]; then
        cur_dir=$temp
        #echo "-"$cur_dir 
    else
        temp=`echo $file_name|awk -F"." '{print $1}'`
        #echo "--"$cur_dir/$file_name 
        if [ "$temp" == "$keyword" ]; then
            echo $cur_dir/$file_name
            let file_count++
        fi
    fi
done
   if [ $file_count -gt 0 ];
   then
     echo "[...$dir have core file....]"
   else
     echo "[...$dir is OK....]"
   fi
#echo -e "\n-------------------------------------------------"
#echo -e "\n\nFiles Total: $file_count"
#echo -e "\nFind Finished!\n"


#proxy
dir=$fip_path/proxy/bin
test ! -d $dir && echo -e "The $dir is not exist in your system.\n\n" && exit 0

echo -e "\n---------------You find files are:---------------\n"

file_count=0
file_list=`ls -R $dir 2> /dev/null | grep -v '^$'`
for file_name in $file_list
do
    temp=`echo $file_name | sed 's/:.*$//g'`
    if [ "$file_name" != "$temp" ]; then
        cur_dir=$temp
        #echo "-"$cur_dir 
    else
        temp=`echo $file_name|awk -F"." '{print $1}'`
        if [ "$temp" == "$keyword" ]; then
            echo $cur_dir/$file_name
            let file_count++
        fi
    fi
done
   if [ $file_count -gt 0 ];
   then
     echo "[...$dir have core file....]"
   else
     echo "[...$dir is OK....]"
  fi


#contract_namage
dir=$fip_path/contract_manage/bin
test ! -d $dir && echo -e "The $dir is not exist in your system.\n\n" && exit 0

echo -e "\n---------------You find files are:---------------\n"

file_count=0
file_list=`ls -R $dir 2> /dev/null | grep -v '^$'`
for file_name in $file_list
do
    temp=`echo $file_name | sed 's/:.*$//g'`
    if [ "$file_name" != "$temp" ]; then
        cur_dir=$temp
        #echo "-"$cur_dir 
    else
        temp=`echo $file_name|awk -F"." '{print $1}'`
        #echo "--"$cur_dir/$file_name 
        if [ "$temp" == "$keyword" ]; then
            echo $cur_dir/$file_name
            let file_count++
        fi
    fi
done
   if [ $file_count -gt 0 ];
   then
     echo "[...$dir have core file....]"
   else
     echo "[...$dir is OK....]"
  fi


#real_quot
dir=$fip_path/real_quot/bin
test ! -d $dir && echo -e "The $dir is not exist in your system.\n\n" && exit 0

echo -e "\n---------------You find files are:---------------\n"

file_count=0
file_list=`ls -R $dir 2> /dev/null | grep -v '^$'`
for file_name in $file_list
do
    temp=`echo $file_name | sed 's/:.*$//g'`
    if [ "$file_name" != "$temp" ]; then
        cur_dir=$temp
        #echo "-"$cur_dir 
    else
        temp=`echo $file_name|awk -F"." '{print $1}'`
        #echo "--"$cur_dir/$file_name 
        if [ "$temp" == "$keyword" ]; then
            echo $cur_dir/$file_name
            let file_count++
        fi
    fi
done
   if [ $file_count -gt 0 ];
   then
     echo "[...$dir have core file....]"
   else
     echo "[...$dir is OK....]"
  fi


#historical_quot
dir=$fip_path/historical_quot/bin
test ! -d $dir && echo -e "The $dir is not exist in your system.\n\n" && exit 0

echo -e "\n---------------You find files are:---------------\n"

file_count=0
file_list=`ls -R $dir 2> /dev/null | grep -v '^$'`
for file_name in $file_list
do
    temp=`echo $file_name | sed 's/:.*$//g'`
    if [ "$file_name" != "$temp" ]; then
        cur_dir=$temp
        #echo "-"$cur_dir 
    else
        temp=`echo $file_name|awk -F"." '{print $1}'`
        #echo "--"$cur_dir/$file_name 
        if [ "$temp" == "$keyword" ]; then
            echo $cur_dir/$file_name
            let file_count++
        fi
    fi
done
   if [ $file_count -gt 0 ];
   then
     echo "[...$dir have core file....]"
   else
     echo "[...$dir is OK....]"
  fi