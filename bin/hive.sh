#!/bin/bash

case $1 in
"start")
    echo " --------启动 Metastore-------"
    ssh hadoop102 'nohup /opt/module/hive/hive/bin/hive --service metastore > /dev/null 2>&1 &'
    sleep 3
    
    echo " --------启动 HiveServer2-------"
    ssh hadoop102 'nohup /opt/module/hive/hive/bin/hive --service hiveserver2 > /dev/null 2>&1 &'
    ;;
    
"stop")
    echo " --------停止 HiveServer2-------"
    ssh hadoop102 'ps -ef | grep hiveserver2 | grep -v grep | awk "{print \$2}" | xargs -r kill'
    
    echo " --------停止 Metastore-------"
    ssh hadoop102 'ps -ef | grep metastore | grep -v grep | awk "{print \$2}" | xargs -r kill'
    ;;
    
"status")
    echo " --------Metastore 状态-------"
    ssh hadoop102 'ps aux | grep metastore | grep -v grep'
    echo " --------HiveServer2 状态-------"
    ssh hadoop102 'ps aux | grep hiveserver2 | grep -v grep'
    ;;
    
*)
    echo "Usage: $0 {start|stop|status}"
    exit 1
    ;;
esac