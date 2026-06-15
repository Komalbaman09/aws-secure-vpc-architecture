# AWS Secure VPC Architecture with Bastion Host

## Project Overview

This project demonstrates the design and implementation of a secure AWS networking architecture using Amazon VPC. The architecture follows cloud security best practices by placing sensitive resources in a private subnet while providing controlled administrative access through a Bastion Host.

The project includes:

* Custom Amazon VPC
* Public and Private Subnets
* Internet Gateway
* NAT Gateway
* Bastion Host EC2 Instance
* Private EC2 Instance
* Route Tables
* Security Groups
* Secure SSH Access

---

## Architecture Diagram

![Architecture Diagram](architecture/architecture-diagram.png)

---

## Architecture Components

### Amazon VPC

A custom VPC was created to isolate network resources and provide complete control over networking configurations.

**CIDR Block:** `11.0.0.0/16`

### Public Subnet

The public subnet hosts internet-facing resources.

**CIDR Block:** `11.0.1.0/24`

Resources:

* Bastion Host
* NAT Gateway

### Private Subnet

The private subnet hosts internal resources that should not be directly accessible from the internet.

**CIDR Block:** `11.0.2.0/24`

Resources:

* Private EC2 Server

### Internet Gateway

An Internet Gateway is attached to the VPC to provide internet access for resources in the public subnet.

### NAT Gateway

A NAT Gateway is deployed in the public subnet to allow outbound internet access for resources located in the private subnet without exposing them to inbound internet traffic.

### Bastion Host

The Bastion Host acts as a secure entry point into the private network.

Features:

* Located in Public Subnet
* Has Public IP Address
* Accepts SSH connections from trusted IPs only

### Private Server

The Private EC2 instance hosts sensitive workloads.

Features:

* Located in Private Subnet
* No Public IP Address
* Accessible only through Bastion Host

---

## Security Architecture

### Security Group - Bastion Host

Inbound Rules:

* SSH (Port 22) from My IP

Outbound Rules:

* Allow All Traffic

### Security Group - Private Server

Inbound Rules:

* SSH (Port 22) from Bastion Host Security Group

Outbound Rules:

* Allow All Traffic

---

## Network Flow

1. User connects to Bastion Host using SSH.
2. Bastion Host authenticates the user.
3. User SSHs from Bastion Host to Private EC2.
4. Private EC2 remains inaccessible from the public internet.
5. NAT Gateway provides outbound internet access for updates and package installation.

---

## Project Screenshots

### VPC

![VPC](screenshots/vpc.png)

### Public Subnet

![Public Subnet](screenshots/public-subnet.png)

### Private Subnet

![Private Subnet](screenshots/private-subnet.png)

### Bastion Host

![Bastion Host](screenshots/bastion-host.png)

### Private Server

![Private Server](screenshots/private-server.png)

### NAT Gateway

![NAT Gateway](screenshots/nat-gateway.png)

### Security Groups

![Security Groups](screenshots/security-groups.png)

### Bastion to Private Server SSH

![SSH Access](screenshots/private-server-access-via-bastion.png)

---

## Deployment Steps

1. Create a custom VPC.
2. Create Public and Private Subnets.
3. Attach an Internet Gateway.
4. Create Route Tables.
5. Create a NAT Gateway.
6. Launch Bastion Host in Public Subnet.
7. Launch Private Server in Private Subnet.
8. Configure Security Groups.
9. Connect to Bastion Host using SSH.
10. Access Private Server through Bastion Host.

Detailed deployment guide:

[Setup Guide](steps/setup-guide.md)

---

## Key Security Benefits

* No direct public access to private resources.
* Controlled administrative access through Bastion Host.
* Network segmentation using public and private subnets.
* Secure outbound internet connectivity using NAT Gateway.
* Security Group-based traffic filtering.

---

## Lessons Learned

Through this project I gained practical experience with:

* AWS Networking
* Amazon VPC
* Public and Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* SSH Access Management
* Cloud Security Best Practices

---

## Future Improvements

* Multi-AZ High Availability Architecture
* Infrastructure as Code using Terraform
* AWS Systems Manager Session Manager
* VPC Endpoints
* CloudWatch Monitoring
* AWS Config Compliance Checks

---

## Technologies Used

* Amazon EC2
* Amazon VPC
* Internet Gateway
* NAT Gateway
* Security Groups
* Route Tables
* SSH

---

## Author

Komal Baman

BCA (Cloud & Security)

AWS Cloud Security Enthusiast
