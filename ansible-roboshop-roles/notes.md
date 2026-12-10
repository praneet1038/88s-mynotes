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
`ansible-playbook roboshop.yaml -e component=mongodb`

