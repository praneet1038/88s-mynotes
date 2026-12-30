#!/bin/bash

set -x 
set -e

components=("mongodb" "catalogue" "redis" "user" "cart" "mysql" "shipping" "rabbitmq" "payment" "frontend")

for component in "${components[@]}"; do
    echo "Deploying....$component..."
    ansible-playbook roboshop.yaml -e component=$component
done    

# curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/ansible-roboshop-roles/ansible-roboshop-roles/deploy.sh' | bash