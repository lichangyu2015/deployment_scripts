ls_date=`date +%Y%m%d.%H.%M.%S`
nsq_addr='/home/fip/server/nsq/'

cd ${nsq_addr}

echo 'start nsqlookupd'
nohup ./nsqlookupd > ${nsq_addr}log/nsqlookupd_${ls_date}.log 2>&1 &

echo 'start nsqd'
nohup ./nsqd --lookupd-tcp-address=127.0.0.1:4160 --data-path=${nsq_addr}  > ${nsq_addr}log/nsqd_${ls_date}.log 2>&1 &

echo 'start nsqadmin'
nohup ./nsqadmin --lookupd-http-address=127.0.0.1:4161 &

cd -
