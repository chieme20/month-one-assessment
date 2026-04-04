# TechCorp Cloud Infrastructure - Month 1 Assessment

## 🚀 Project Overview
This project demonstrates a highly available, multi-tier AWS architecture deployed using Terraform. It includes a custom VPC, Public/Private subnets, an Application Load Balancer, and isolated Web and Database instances.

##  Project Structure
- `main.tf`: Core infrastructure logic (VPC, ALB, EC2).
- `variables.tf`: Input variables for regional and IP configuration.
- `outputs.tf`: Key resource information (ALB DNS, Bastion IP).
- `user_data/`: Shell scripts for automated server configuration.
- `evidence/`: Screenshots verifying the successful deployment.

##  Infrastructure Components
- **Networking:** Custom VPC with Public and Private subnets across multiple Availability Zones.
- **Compute:** 1x Bastion Host (Public), 2x Web Servers (Private), 1x Postgres Database (Private).
- **Security:** Security Groups implementing the "Principle of Least Privilege," restricting SSH access to the Bastion host only.
- **Reliability:** Application Load Balancer (ALB) providing high availability and health checks for the web tier.

##  Troubleshooting & Resolution
- **AMI Mapping:** Initially encountered an `InvalidAMIID` error; resolved by implementing a dynamic `aws_ami` data source to automatically fetch the latest Amazon Linux 2 image for the active region.
- **Environment Variables:** Resolved a WSL shell expansion issue by manually passing the administrator's public IP as a Terraform variable to secure the Bastion Security Group.

##  Deployment Evidence
Verification screenshots are located in the `/evidence` folder, including:
1. Terraform Plan Output
2. Terraform Apply Completion
3. Web Access via ALB DNS
4. AWS Console Instance Status
5. Security Group Configuration
6. Database Service Verification