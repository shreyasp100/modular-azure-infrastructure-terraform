## Modular Azure Infrastructure Provisioning with Terraform

### Project Overview
This project demonstrates automated provisioning of a multi-tier Azure infrastructure using Terraform and reusable infrastructure modules.

The infrastructure is organized into five reusable modules: **Network**, **Compute**, **Load Balancer**, **Database**, and **Security**.

The objective is to create scalable, maintainable, and secure Azure infrastructure using Infrastructure as Code (IaC).

---

### Technologies Used
- Terraform
- Microsoft Azure
- Azure Virtual Network
- Network Security Groups (NSGs)
- Azure Virtual Machines
- Azure Load Balancer
- Azure SQL Database
- Azure Key Vault
- Azure Blob Storage
- Git and GitHub

---

### Architecture
The project follows a modular architecture:

```text
Terraform Root Module
          |
          +---------------+---------------+
          |               |               |
       Network          Compute       Load Balancer
          |               |               |
         VNet            VMs          Traffic Routing
          |
        Subnets

          +---------------+---------------+
                          |
                 Database Module
                          |
                    Azure SQL

                          |
                   Security Module
                          |
                    Azure Key Vault
                    Network Security