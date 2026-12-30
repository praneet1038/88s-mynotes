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

# 4 ways to configure credentials with vault.yaml

## Vault
ansible-vault create vault.yaml
ansible-vault view vault.yaml
ansible-vault edit vault.yaml
cat vault.yaml

### 1. from prompt - ask vault password
ansible-playbook roboshop.yaml -e component=mysql --ask-vault-password

### 2. store password in a file. 
#### a. create vault password file .mysql_vault_pass in ~/.ansible 
touch ~/.ansible/.mysql_vault_pass 
echo "password" > ~/.ansible/.mysql_vault_pass 
#### b. configure path to this file in ansible.cf
vault_password_file = ~/.ansible/.mysql_vault_pass

### 3. store password as securestring in aws parameter store
### create secret parameter in parameter store (systems manager)
![alt text](image-1.png) 

### 4. store password in aws secret manager
![alt text](image-2.png)

![alt text](image-3.png)

## Parallel execution

Self study - ansible-tower (gui), ansible-galaxy (optional)

Create 17 15 frontend AWS ec2 instances
Verify - check ec2 instance inventory with ansible-inventory command:
`ansible-inventory -i frontend.aws-ec2.yaml --list`
By default ansible connects to 5 servers called forks.  
forks is configured in ansible.cfg

serial: 5 (configured in roboshop.yaml playbook)
Executes complete playbook on 5 servers at a time

### connecting to a node from ansible based on private key
##### manual ssh failed from ansible to connect to node server
the key type should be RSA and not ED25519 because
 [] ED is not FIPS COMPLIANT and FIPS mode has been enabled in OpenSSH. This is why OpenSSH couldn't identify presented key file as a valid key and skipped it to report that a valid key wasn't found
 [] SSH ED25519 key was generated 
 [] This key would have worked if FIPS mode was disabled and OpenSSH version > 7.0, Pubkeyacceptedalgorithm accepts ssh-ed25519, server ssd allows it
 [] Best practice for AWS + RHEL + FIPS - Use RSA 4096
 [] Troubleshooting - if ssh -i key user@host fails, ansible will fail  
 [] create a user for ansible












