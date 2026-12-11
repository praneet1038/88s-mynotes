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

