# AWS VPC Peering Project Using Terraform

## 📌 Project Summary

This project demonstrates how to provision a complete **AWS VPC Peering architecture using Terraform**.

By building this project, I learned how to design and connect two isolated AWS network environments and enable secure private communication between applications deployed in separate VPCs.

Two applications are deployed:

- **Vote App** → Hosted in **Vote App VPC** (Region: us-east-1)  
- **Result App** → Hosted in **Result App VPC** (Region: us-west-2)  

Both applications run on separate EC2 instances inside different VPCs and communicate using **private IPs through VPC Peering**.

---

## 🛠 Tech Stack Used

- AWS (VPC, EC2, Subnets, Route Tables, Internet Gateway, Security Groups)  
- Terraform (Infrastructure as Code)  
- Bash (Shell scripting for SSH key generation)  
- Ubuntu Linux  

---

## 🏗 Architecture

```
+--------------------------------------------+       +--------------------------------------------+
|           Vote App VPC (us-east-1)         |       |           Result App VPC (us-west-2)       |
|               CIDR: 10.0.0.0/16            |       |               CIDR: 10.1.0.0/16            |
|                                            |       |                                            |
|   +------------------------------------+   |       |   +------------------------------------+   |
|   | Subnet: 10.0.1.0/24                |   |       |   | Subnet: 10.1.1.0/24                |   |
|   | +--------------------------------+ |   |       |   | +--------------------------------+ |   |
|   | | EC2 Instance                   | |   |       |   | | EC2 Instance                   | |   |
|   | | Private IP: 10.0.1.x           | |   |       |   | | Private IP: 10.1.1.x           | |   |
|   | | Application: Vote App          | |   |       |   | | Application: Result App        | |   |
|   | +--------------------------------+ |   |       |   | +--------------------------------+ |   |
|   +------------------------------------+   |       |   +------------------------------------+   |
|                                            |       |                                            |
|   Internet Gateway                         |       |   Internet Gateway                         |
|   Route Table -> Subnet -> EC2             |       |   Route Table -> Subnet -> EC2             |
+------------------------+-------------------+       +------------------------+-------------------+
                         |                                                |
                         +------------------ VPC Peering -----------------+


```

---

## 🚀 Provisioning Steps

### 1️⃣ Generate SSH Keys

```bash
chmod +x keypair.sh
./keypair.sh
```

This script generates the required SSH key pairs for EC2 instances.

---

### 2️⃣ Initialize Terraform

```bash
terraform init
```

---

### 3️⃣ Review Terraform Plan

```bash
terraform plan
```

---

### 4️⃣ Apply Infrastructure

```bash
terraform apply
```

---

## 🎯 What I Learned

Through this project, I gained hands-on experience in:

- Designing multi-VPC architecture across regions (Vote App VPC in `us-east-1` & Result App VPC in `us-west-2`)  
- Deploying applications (Vote App & Result App) in separate VPCs  
- Implementing VPC Peering for private cross-VPC communication  
- Configuring route tables for controlled traffic flow  
- Managing Security Groups for secure connectivity  
- Understanding private vs public IP communication  
- Troubleshooting inter-VPC connectivity issues (ICMP testing)  
- Automating infrastructure provisioning using Terraform  
- Using shell scripting to automate SSH key generation (`keypair.sh`)  
- Structuring Infrastructure as Code in a clean and maintainable way  

This project demonstrates practical knowledge of AWS networking fundamentals and Infrastructure as Code (IaC) implementation.

---

---

## 🙌 Closing Thoughts

This project gave me hands-on exposure to real-world **AWS networking and DevOps workflows**, including VPC design, cross-VPC communication, and infrastructure automation with Terraform.  

I’m continuously improving this setup and learning ways to integrate **cloud-native best practices** and scalable architecture patterns in future projects.  

---

⭐ *If you liked this project or found it interesting, feel free to **star it on GitHub**!*

