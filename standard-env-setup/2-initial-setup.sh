#!/bin/bash
# https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/initial-setup.sh
# download the file 
# curl -L -o setup.sh https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/initial-setup.sh
# run the script without downloading file 
# -f — fail on HTTP errors (such as 404) instead of passing the error page along.
# -s — run silently, suppressing the progress meter and error messages.
# -S — show an error message if -s is also used.
# -L — follow redirects. 
# curl -fsSL 'https://raw.githubusercontent.com/praneet1038/88s-mynotes/refs/heads/main/standard-env-setup/2-initial-setup.sh' | bash

# clone repo, install ansible, botocore, boto3

# print all commands before exec

set -x 
set -e

if [ -z "${1:-}" ]; then
    echo "Usage: $0 <branchname>" >&2
    echo "Switching to main branch"
    branchname="main"
else
    branchname="$1"
fi


mkdir -pv source # parents, verbose
cd source
sudo git clone https://github.com/praneet1038/88s-mynotes
# cd "88s-mynotes/$branchname"
sudo git switch "$branchname"

sudo dnf install ansible -y
# prereq python libraries to run ansible 
pip install botocore boto3

# IMPORTANT aws configure 
# wait for user input here
aws configure </dev/tty

pwd







