#!bin/bash

netstat -lntp

systemctl status service.name

journalctl -u service.name

ping mongodb-dev.jirawiser.online
# curl healthcheck 

ping catalogue-dev.jirawiser.online
# curl healthcheck 

# check whether redis is reachable on default port 
telnet redis-dev.jirawiser.online 6379
telnet user-dev.jirawiser.online 8080

# check logs for errors
less /var/log/messages

