#!bin/bash

netstat -lntp

systemctl status service.name

journalctl -u service.name

ping mongodb-dev.jirawiser.online
# curl healthcheck 

ping catalogue-dev.jirawiser.online
# curl healthcheck 


