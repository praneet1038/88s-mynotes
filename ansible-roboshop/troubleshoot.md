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

# shipping module not working
## user cannot confirm order 
Failed to load resource: the server responded with a status of 404 ()
GET http://roboshop-dev.jirawiser.online/shipping 404 (Not Found)
## error was in the syntax of shipping.service 

### incorrect
Environment=CART_ENDPOINT=" {{CART_HOST}} :8080"
Environment=DB_HOST=" {{MYSQL_HOST}} "

### corrected 
Environment=CART_ENDPOINT="{{ CART_HOST }}:8080"
Environment=DB_HOST="{{ MYSQL_HOST }}"

# payment module not working
Error placing order

### incorrect
Environment=CART_HOST=" {{CART_HOST}} "
Environment=CART_PORT=8080
Environment=USER_HOST=" {{USER_HOST}} "
Environment=USER_PORT=8080
Environment=AMQP_HOST=" {{RABBITMQ_HOST}} "
### corrected 
Environment=CART_HOST="{{ CART_HOST }}"
Environment=CART_PORT=8080
Environment=USER_HOST="{{ USER_HOST }}"
Environment=USER_PORT=8080
Environment=AMQP_HOST="{{ RABBITMQ_HOST }}"

![alt text](image-5.png)






