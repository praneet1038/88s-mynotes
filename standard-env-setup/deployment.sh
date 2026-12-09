# commands to execute in sequence 

# Prerequisite - create an aws ec2 instance to clone github repo and install ansible   

aws-ec2-run ansible

# 1 - start rhel-dev container from windows

curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/1-run-rheldev-container-on-windows.sh' | bash

# 2 - intial setup of ec2 instance, ansible installation, aws configure

curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/2-initial-setup.sh' | bash

# change branch to roles repo
curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/2-initial-setup.sh' | bash

# 3 - aws configure on ec2 instance

aws configure

# Roboshop playbooks
## 4 - run roboshop playbook to create ec2 - instances for each roboshop service 
ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"]'

## DEPLOYMENT
## 5 - Deploy mongodb - run mongodb playbook
ansible-playbook -i inventory.ini mongodb.yaml

## 6 - Deploy catalogue app - run catalogue playbook
ansible-playbook -i inventory.ini catalogue.yaml

## 7 - Deploy redis - run redis playbook
ansible-playbook -i inventory.ini redis.yaml

## 8 - Deploy user app - run user playbook
ansible-playbook -i inventory.ini user.yaml

## 9 - Deploy cart app - run cart playbook
ansible-playbook -i inventory.ini cart.yaml

## 10 - Deploy mysql - run mysql playbook
ansible-playbook -i inventory.ini mysql.yaml

ansible-playbook -i inventory.ini mongodb.yaml catalogue.yaml redis.yaml user.yaml cart.yaml mysql.yaml shipping.yaml rabbitmq.yaml payment.yaml frontend.yaml

## 11 - Deploy shipping app - run shipping playbook
ansible-playbook -i inventory.ini shipping.yaml

## 12 - Deploy rabbitmq - run rabbitmq playbook
ansible-playbook -i inventory.ini rabbitmq.yaml

## 13 - Deploy payment app - run payment playbook
ansible-playbook -i inventory.ini payment.yaml

## DELETE ALL (instances & route 53)

ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"] action=delete'


