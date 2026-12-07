# AWS EC2 Infrastructure Provisioning Using Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) by provisioning and configuring an AWS EC2 instance using Terraform.

The infrastructure is defined and managed through reusable Terraform configuration files, eliminating the need for manual resource creation through the AWS Management Console.

An automated Bash user-data script configures the EC2 instance during its initial launch and installs essential tools required for a traditional DevOps environment.

## Architecture

Terraform
    |
    v
AWS Provider
    |
    v
Default VPC
    |
    v
Security Group
    |
    v
AWS EC2 Instance
(Amazon Linux 2023)
    |
    v
userdata.sh
    |
    +-------------------+-------------------+
    |                   |                   |
    v                   v                   v
   Java               Jenkins             Docker
    |                   |                   |
    v                   v                   v
  Maven                Git               Ansible

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud compute infrastructure |
| Terraform | Infrastructure as Code |
| Amazon Linux 2023 | Server operating system |
| AWS Security Groups | Network access control |
| Bash | Server configuration automation |
| Java 21 | Java runtime environment |
| Jenkins | CI/CD automation |
| Git | Version control |
| Maven | Build automation |
| Docker | Containerization |
| Ansible | Configuration management |

## Infrastructure Provisioning

Terraform provisions and manages the following AWS resources and configurations:

- EC2 instance using the latest compatible Amazon Linux 2023 AMI.
- Security Group with configurable inbound and outbound rules.
- SSH access through a specified public IP address.
- SSH access through AWS EC2 Instance Connect.
- Jenkins web interface access.
- HTTP application access.
- Configurable EC2 instance type and key pair.
- 20 GB gp3 root EBS volume.
- Resource tagging for identification and management.

## Automated Server Configuration

The userdata.sh script automates the initial configuration of the EC2 instance.

During instance initialization, the script:

1. Updates operating system packages.
2. Installs Java 21.
3. Installs Git and Maven.
4. Installs Ansible.
5. Installs Docker and starts the Docker service.
6. Configures Docker permissions for the EC2 and Jenkins users.
7. Configures the Jenkins package repository.
8. Installs Jenkins and starts the Jenkins service.

Installation logs are maintained at:

/var/log/userdata-setup.log

## Repository Structure

terraform-aws-ec2-provisioning/
|
|-- provider.tf
|-- main.tf
|-- variables.tf
|-- outputs.tf
|-- userdata.sh
|-- terraform.tfvars.example
|-- .terraform.lock.hcl
|-- .gitignore
|-- README.md

### File Descriptions

| File | Description |
|---|---|
| provider.tf | Configures the Terraform AWS provider. |
| main.tf | Defines AWS data sources, Security Group and EC2 instance. |
| variables.tf | Defines configurable infrastructure variables. |
| outputs.tf | Displays EC2 instance details and service URLs. |
| userdata.sh | Automates initial server configuration and software installation. |
| terraform.tfvars.example | Provides an example of required variable values. |
| .terraform.lock.hcl | Locks provider dependency versions. |
| .gitignore | Excludes Terraform state, local configuration and temporary files. |

## Prerequisites

Before deploying this project, ensure you have:

- An AWS account.
- Terraform installed.
- AWS CLI configured with appropriate permissions.
- An existing EC2 key pair.
- An existing default VPC in the selected AWS region.

## Deployment Instructions

### 1. Clone the Repository

git clone https://github.com/DharmikDevops/terraform-aws-ec2-provisioning.git

cd terraform-aws-ec2-provisioning

### 2. Configure Variables

Create your local variables file:

cp terraform.tfvars.example terraform.tfvars

Update terraform.tfvars with your configuration:

key_name              = "YOUR_EC2_KEY_PAIR_NAME"
allowed_ssh_cidr      = "YOUR_PUBLIC_IP/32"
allowed_jenkins_cidr  = "YOUR_PUBLIC_IP/32"

### 3. Initialize Terraform

terraform init

### 4. Validate Configuration

terraform validate

### 5. Review Infrastructure Changes

terraform plan

### 6. Provision AWS Infrastructure

terraform apply

Review and approve the proposed infrastructure changes.

## Terraform Outputs

After successful provisioning, Terraform provides:

| Output | Description |
|---|---|
| instance_id | EC2 instance identifier |
| public_ip | Public IP address |
| public_dns | Public DNS hostname |
| jenkins_url | Jenkins web interface URL |
| application_url | Application access URL |

Retrieve all outputs using:

terraform output

## Infrastructure Cleanup

To remove the provisioned AWS resources and avoid unnecessary charges:

terraform destroy

Review and confirm the destruction when prompted.

## Key Learning Outcomes

Through this project, I gained practical experience in:

- Implementing Infrastructure as Code using Terraform.
- Provisioning and managing AWS EC2 infrastructure.
- Configuring AWS providers and data sources.
- Managing infrastructure through variables and outputs.
- Configuring AWS Security Groups and network access.
- Automating server initialization using Bash user data.
- Establishing a traditional DevOps environment on AWS.
- Managing the infrastructure lifecycle using Terraform.

## Author

Dharmik Dolia

GitHub: https://github.com/DharmikDevops

LinkedIn: https://linkedin.com/in/dharmik1904

---

Built as a hands-on Infrastructure as Code project to demonstrate AWS infrastructure provisioning and automated DevOps server configuration using Terraform.
