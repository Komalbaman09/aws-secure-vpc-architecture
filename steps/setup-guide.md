# AWS Secure VPC Architecture Setup Guide

## Step 1: Create a VPC

1. Open AWS Console.
2. Go to VPC Dashboard.
3. Click Create VPC.
4. Name: Secure-VPC
5. CIDR Block: 10.0.0.0/16

## Step 2: Create Public Subnet

1. Go to Subnets.
2. Click Create Subnet.
3. Name: Public-Subnet
4. CIDR Block: 10.0.1.0/24

## Step 3: Create Private Subnet

1. Click Create Subnet.
2. Name: Private-Subnet
3. CIDR Block: 10.0.2.0/24

## Step 4: Create Internet Gateway

1. Create Internet Gateway.
2. Name: Secure-IGW.
3. Attach it to Secure-VPC.

## Step 5: Create Route Table

1. Create Route Table.
2. Add Route:

   * Destination: 0.0.0.0/0
   * Target: Internet Gateway
3. Associate Route Table with Public Subnet.

## Step 6: Create Security Group

Inbound Rules:

* SSH (22) from My IP
* HTTP (80) from Anywhere
* HTTPS (443) from Anywhere

## Step 7: Launch EC2 Instance

1. Launch Amazon Linux 2 Instance.
2. Select Public Subnet.
3. Enable Auto-Assign Public IP.
4. Attach Security Group.

## Step 8: Connect to EC2

Use SSH:

ssh -i key.pem ec2-user@PUBLIC-IP

## Step 9: Verify Web Server

Open:

http://PUBLIC-IP

You should see the test webpage.
