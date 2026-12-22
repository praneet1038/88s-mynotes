## Ansible configuration settings - 4 paths to configure ansible
1. ANSIBLE_CONFIG (env variable)
2. ansible.cf (in current dir)
3. ~./.ansible.cfg (in home dir)
4. /etc/ansble/ansible.cfg

export ANSIBLE_CONFIG/

## create dns records before running ansible role playbooks
` ansible-playbook -i localhost, ../ansible-roboshop/roboshop.yaml -e 'instances=["mongodb","catalogue"]'`

## Ansible roles dir structure


## execute demo roles task
`ansible-playbook main.yaml`
```sh
ansible-playbook roboshop.yaml -e component=mongodb
ansible-playbook roboshop.yaml -e component=catalogue
ansible-playbook roboshop.yaml -e component=redis
ansible-playbook roboshop.yaml -e component=user
ansible-playbook roboshop.yaml -e component=cart
ansible-playbook roboshop.yaml -e component=mysql
ansible-playbook roboshop.yaml -e component=shipping
ansible-playbook roboshop.yaml -e component=rabbitmq
ansible-playbook roboshop.yaml -e component=payment
ansible-playbook roboshop.yaml -e component=frontend

```
## get verbose log for the executed command

ansible-playbook -vv 

## more detailed log of the executed commands
ansible-playbook -vvv

## import role vs include role

`ansible-playbook import-vs-include.yaml`

## tags applied to import_role vs include_role - tasks with specific tags will be executed
`ansible-playbook roboshop.yaml -e component=payment -t deployment`

import_role - tag is cascaded to sub tasks
include_role - tag does not cascade to sub tasks

## aws_ec2 dynamic inventory plugin - get inventory of aws resources/assets

ansible-inventory -i frontend.aws-ec2.yaml --list

## Vault
ansible-vault create vault.yaml
ansible-vault view vault.yaml
ansible-vault edit vault.yaml
cat vault.yaml
### ask password
ansible-playbook roboshop.yaml -e component=mysql --ask-vault-password

### create vault password file .mysql_vault_pass in ~/.ansible 
touch ~/.ansible/.mysql_vault_pass 
echo "password" > ~/.ansible/.mysql_vault_pass 

### create parameter in parameter store (systems manager)
![alt text](image-1.png) 



