# commands to execute in sequence 

# 1 - start rhel-dev container from windows

curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/ansible-roboshop/standard-env-setup/1-run-rheldev-container-on-windows.sh' | bash

# 2 - intial setup of ec2 instance, ansible installation, aws configure

curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/ansible-roboshop/standard-env-setup/2-initial-setup.sh' | bash

# 3 - aws configure on ec2 instance

aws configure

# Roboshop playbooks
## 4 - run roboshop playbook to create ec2 - instances for each roboshop service 
ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"]'

## delete all instances & route 53 

### delete all instances
ansible-playbook -i localhost, roboshop.yaml -e 'instances=["mongodb","catalogue","redis","user","cart","mysql","shipping","rabbitmq","payment","frontend"] action=delete'

## Deployment
## 5 - Deploy mongodb - run mongodb playbook
ansible-playbook -i inventory.ini mongodb.yaml

## 6 - Deploy catalogue app - run catalogue playbook
ansible-playbook -i inventory.ini catalogue.yaml


## 7 - Deploy redis - run redis playbook
ansible-playbook -i inventory.ini redis.yaml


## 8 - Deploy user app - run user playbook


## 9 - Deploy cart app - run cart playbook


## 10 - Deploy mysql - run mysql playbook


## 11 - Deploy shipping app - run shipping playbook


## 12 - Deploy rabbitmq - run rabbitmq playbook


## 13 - Deploy payment app - run payment playbook




