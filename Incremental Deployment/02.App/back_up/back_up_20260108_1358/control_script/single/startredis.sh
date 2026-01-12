ls_date=`date +%Y%m%d.%H.%M.%S`

/usr/bin/redis-server /etc/redis.conf &
/usr/bin/redis-server /etc/redis.conf.6380 &
/usr/bin/redis-server /etc/redis.conf.6381 & 
