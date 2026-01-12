#!/bin/sh  

#set system and lib env.
ulimit -c unlimited
ulimit -n 65535
export GOTRACEBACK=crash
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:../../share/lib

fip_path="/home/dfitc/xone-mtp/server_mini"

#varieable define.
#dir define.
mproxy_dir=$fip_path/mproxy/bin
quot_load_dir=$fip_path/quot_load/bin

miniinfo_dir=$fip_path/miniinfo/bin
info_dir=$fip_path/info/bin
info_mng_dir=$fip_path/minimanage/bin
user_dir=$fip_path/user/bin
login_dir=$fip_path/login/bin
anls_dir=$fip_path/anls/bin
collection_dir=$fip_path/collection/bin

#name define.

multi_proxy_name=xproxy
proxy_name=xproxy

mini_name=miniinfo
info_name=info
info_mng_name=minimanage
user_name=user
login_name=login
anls_name=anls
collection_name=collection

#end line.
