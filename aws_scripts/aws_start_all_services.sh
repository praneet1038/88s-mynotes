#!/bin/bash

aws ec2 start-instances \
  --instance-ids $(aws ec2 describe-instances \
  --filters Name=instance-state-name,Values=pending,stopping,stopped \
  --query 'Reservations[].Instances[].InstanceId' \
  --output text)
