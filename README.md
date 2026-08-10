# Capstone Infrastructure Project

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Terraform](https://img.shields.io/badge/Terraform-1.0%2B-purple)
![AWS](https://img.shields.io/badge/AWS-Cloud-orange)

## Project Overview
This project demonstrates the automated, secure deployment of a web server infrastructure on AWS using Terraform. It showcases the ability to provision cloud resources, implement security best practices (least-privilege access), and automate server configuration without manual intervention.

## Technologies Used
- **Cloud Provider:** AWS (Amazon Web Services)
- **Infrastructure as Code (IaC):** Terraform
- **Provisioning:** Automated `user_data` bootstrap scripts
- **Network & Security:** VPC, Subnets, Security Groups (restricted HTTP traffic)
- **Server:** EC2 (Linux-based instance)

## Architecture & Security Summary
The infrastructure is engineered following **Defense-in-Depth** and **Zero Trust** design principles, utilizing Terraform for declarative, reproducible Infrastructure as Code (IaC) deployment on AWS.

### Core Architectural Components
- **Virtual Private Cloud (VPC):** Establishes an isolated cloud network boundary, ensuring all provisioned resources reside within a controlled virtual topology.
- **Strict Security Group Ingress Filtering:** Restricts network exposure by permitting only **HTTP (Port 80)** traffic. Administrative ports (such as SSH Port 22) are entirely omitted from inbound rules, eliminating remote login attack vectors.
- **Automated Bootstrapping (`user_data`):** Bypasses manual interactive configuration. Upon initial boot, the EC2 instance automatically executes a provisioning script to deploy system updates, install web server binaries, and initialize the application environment.
- **Immutable Infrastructure & State Integrity:** Leverages version-controlled Terraform code to manage resource lifecycles, preventing configuration drift and ensuring reproducible deployments across environments.

## Prerequisites
- [Terraform](https://www.terraform.io/) installed locally
- [AWS CLI](https://aws.amazon.com/cli/) installed and configured with appropriate credentials

## Deployment Instructions
Follow these steps to provision the infrastructure:

1. **Initialize the Terraform workspace:**
   ```bash
   terraform init