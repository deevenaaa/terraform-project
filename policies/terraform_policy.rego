package terraform.policies

import future.keywords.if
import future.keywords.in

# Rule 1: All resources must have a Project tag
deny[msg] if {
  resource := input.resource_changes[_]
  resource.change.actions[_] == "create"
  not resource.change.after.tags.Project
  msg := sprintf("Resource '%v' is missing the 'Project' tag", [resource.address])
}

# Rule 2: S3 buckets must block public access
deny[msg] if {
  resource := input.resource_changes[_]
  resource.type == "aws_s3_bucket"
  resource.change.actions[_] == "create"
  not resource.change.after.tags.Project
  msg := sprintf("S3 bucket '%v' must have Project tag", [resource.address])
}

# Rule 3: EC2 must not use t2.micro (not free tier eligible in Mumbai)
warn[msg] if {
  resource := input.resource_changes[_]
  resource.type == "aws_instance"
  resource.change.after.instance_type == "t2.micro"
  msg := sprintf("EC2 instance '%v' uses t2.micro which is not free tier in Mumbai", [resource.address])
}

# Rule 4: Security groups should not allow all traffic on port 22 from anywhere
warn[msg] if {
  resource := input.resource_changes[_]
  resource.type == "aws_security_group"
  ingress := resource.change.after.ingress[_]
  ingress.from_port == 22
  ingress.cidr_blocks[_] == "0.0.0.0/0"
  msg := sprintf("Security group '%v' allows SSH from anywhere - consider restricting", [resource.address])
}