## setup control node (ansible + inventory)
### on control node
`dnf install ansible -y`

Install dependencies for aws
`pip install botocore boto3`
### inventory.ini
Logically organized list of managed nodes 

# Before running next command aws must be configured
### setup managed nodes with roboshop.yaml
`ansible-playbook -i localhost, roboshop.yaml`
`ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","user"]'`
`ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","user"]' --check`
`ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"]'`
### delete all instances
`ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"] action=delete'`

### output
![alt text](image-1.png)

### delete rout53 records & ec2-instances when action=delete
`ansible-playbook -i localhost, roboshop.yaml -e "action=delete"`
roboshop.yaml
![alt text](image-4.png)
![alt text](image-3.png)

### Execute playbook interactively with --step (step mode)
ansible-playbook playbook.yaml --step
### Execute playbook at a specific task (start at task )
ansible-playbook playbook.yaml --start-at-task="check catalogue database in mongodbcheck catalogue database in mongodb"


### install mongodb
mongodb.yaml
`ansible-playbook -i inventory.ini mongodb.yaml`

### verify mongodb installation from ansible ec2 instance
#### connect to local mongodb host on default port 
`mongosh`  
OR
`mongosh "mongodb://localhost:27017" `
systemctl status mongodb-org
### check whether mongodb is reachable on default port 
telnet mongodb-dev.jirawiser.online 27017

### check whether mongodb is listening on port 27017
netstat -lntp | grep ':27017'

### output
![alt text](image.png)

### install catalogue
catalgoue.yaml

![alt text](image-2.png)

### verify catalogue installation from ansible ec2 instance
dnf list installed nodejs
systemctl status catalogue

### check whether nodejs is listening on port 8080
netstat -lntp
### curl healthcheck locally; expected output - app: OK, mongod: OK
curl http://localhost:8080/health


### curl healthcheck from ansible ec2 instance; expected output - app: OK, mongod: OK
curl http://catalogue-dev.jirawiser.online:8080/health

### deploy redis
redis.yaml
### check whether edis is reachable on default port 
telnet redis-dev.jirawiser.online 6379

### verify mysql installation, port 3306
telnet mysql-dev.jirawiser.online 3306
mysql 

## error when aws nameservers weren't updated in the domain. Update nameservers to fix the following error.  
### Switch nameservers to aws DNS must be managed by AWS
fatal: [mongodb-dev.jirawiser.online]: UNREACHABLE! => {"changed": false, "msg": "Failed to connect to the host via ssh: Warning: Permanently added 'mongodb-dev.jirawiser.online' (ECDSA) to the list of known hosts.\r\nec2-user@mongodb-dev.jirawiser.online: Permission denied (publickey,gssapi-keyex,gssapi-with-mic,password).", "unreachable": true}

## shipping playbook - error with missing dependencies
 
failed: [shipping-dev.jirawiser.online] (item=/app/db/schema.sql) => {"ansible_loop_var": "item", "changed": false, "item": "/                          app/db/schema.sql", "msg": "A MySQL module is required: for Python 2.7 either PyMySQL, or MySQL-python, or for Python 3.X mysq                          lclient or PyMySQL. Consider setting ansible_python_interpreter to use the intended Python version."}
failed: [shipping-dev.jirawiser.online] (item=/app/db/app-user.sql) => {"ansible_loop_var": "item", "changed": false, "item":                           "/app/db/app-user.sql", "msg": "A MySQL module is required: for Python 2.7 either PyMySQL, or MySQL-python, or for Python 3.X                           mysqlclient or PyMySQL. Consider setting ansible_python_interpreter to use the intended Python version."}
failed: [shipping-dev.jirawiser.online] (item=/app/db/master-data.sql) => {"ansible_loop_var": "item", "changed": false, "item                          ": "/app/db/master-data.sql", "msg": "A MySQL module is required: for Python 2.7 either PyMySQL, or MySQL-python, or for Pytho                          n 3.X mysqlclient or PyMySQL. Consider setting ansible_python_interpreter to use the intended Python version."}



