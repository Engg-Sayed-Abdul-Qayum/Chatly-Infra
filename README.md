<div align="center">

# ☁️ Chatly-Infra

### Modular AWS Infrastructure as Code & Ubuntu DevOps Server Automation

![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=flat-square&logo=terraform&logoColor=white) ![AWS](https://img.shields.io/badge/AWS-232F3E?style=flat-square&logo=amazonwebservices) ![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white) ![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=flat-square&logo=jenkins&logoColor=white) ![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=flat-square&logo=kubernetes&logoColor=white) ![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white)

![Chatly infrastructure banner](docs/assets/chatly-infra-hero-4k.jpg)

**AWS foundation • Reusable Terraform modules • Automated server setup**

[Infrastructure](#-infrastructure-architecture) · [Workflow](#-automation-workflow) · [Terraform modules](#-terraform-modules) · [Server scripts](#-server-bootstrap-scripts) · [Getting started](#-getting-started) · [Folder structure](#-repository-structure)

</div>

## 🎯 Project Overview

- **Purpose:** Prepare AWS infrastructure and Ubuntu hosts for the [Chatly messaging application](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Messaging).
- **Infrastructure:** Terraform provisions networking, compute, IAM, ECR and S3 resources.
- **Server bootstrap:** Bash scripts install/configure Docker, Jenkins, AWS CLI, Node.js, and optionally kind + kubectl.
- **Current main.tf:** Declares **two EC2 instances** using the shared EC2 module: `Chatly-Server` and `Chatly-K8s`.
- **Scope:** Infrastructure and tooling setup; this repository does **not** contain the application Kubernetes Deployment/Service manifests or Jenkins application pipelines.

## 🏗️ Infrastructure Architecture

![Terraform AWS infrastructure architecture](docs/assets/terraform-architecture-4k.png)

- **VPC:** `120.0.0.0/16` with a public (`120.0.1.0/24`) and named private (`120.0.2.0/24`) subnet.
- **Compute:** Two EC2 instances in the **public subnet**, sharing a key pair, security group and IAM instance profile.
- **ECR:** `chatly-ecr-repo` stores container images; the instance role has ECR **read-only** permission.
- **S3:** Module declares `chatly-s3-bucket`; Terraform backend separately targets `hm-project-bucket`.
- **AWS region:** `us-east-1` by default.

<details><summary>View expandable dependency diagram</summary>

```mermaid
flowchart LR
  ROOT[Root Terraform] --> VPC[VPC + subnets + routes + IGW]
  ROOT --> SG[Security Group]
  ROOT --> KEY[SSH Key Pair]
  ROOT --> IAM[IAM Role + Instance Profile]
  ROOT --> ECR[Amazon ECR]
  ROOT --> S3[S3 Bucket Module]
  VPC --> EC2A[EC2 Chatly-Server]
  VPC --> EC2B[EC2 Chatly-K8s]
  SG --> EC2A & EC2B
  KEY --> EC2A & EC2B
  IAM --> EC2A & EC2B
  EC2A & EC2B -.read images.-> ECR
  BACKEND[S3 State Backend: hm-project-bucket] -.state.-> ROOT
```

</details>

## 🔄 Automation Workflow

![Animated Chatly infrastructure workflow](docs/assets/infra-workflow.gif)

- **1 — Configure:** Review AWS credentials, Terraform provider, variables and state backend.
- **2 — Plan:** `terraform init` → `terraform validate` → `terraform plan`.
- **3 — Provision:** After review, `terraform apply` requests AWS resources.
- **4 — Bootstrap:** Run appropriate scripts **after inspecting/fixing them** on each Ubuntu EC2 server.
- **5 — Verify:** Confirm AWS resources, service status, tool versions and Kubernetes tooling where required.

> The animation is a conceptual sequence, not evidence that these steps ran successfully on a live server.

## 🧱 Terraform Modules

| Module | Resources / Responsibility |
|---|---|
| [`Modules/VPC/`](Modules/VPC/) | VPC, two subnets, internet gateway, route tables and associations |
| [`Modules/EC2/`](Modules/EC2/) | EC2 instance, public IP, user data and 20 GiB gp3 root volume |
| [`Modules/EC2/Key-Pair/`](Modules/EC2/Key-Pair/) | Generates RSA SSH key; creates AWS key pair and local PEM file |
| [`Modules/EC2/Security-Group/`](Modules/EC2/Security-Group/) | Defines inbound SSH, HTTP, HTTPS, Jenkins and outbound rules |
| [`Modules/IAM/`](Modules/IAM/) | EC2-assumable IAM role, ECR ReadOnly policy, instance profile |
| [`Modules/ECR/`](Modules/ECR/) | Container repository with mutable tags and scan-on-push setting |
| [`Modules/S3/`](Modules/S3/) | S3 bucket, object, versioning and public-access-block configuration |

**Terraform file conventions:** `main.tf` defines resources; `variables.tf` configures inputs; `output.tf` exposes values to calling modules.

## 🖥️ Server Bootstrap Scripts

### General Ubuntu host — [`Server/SetUp/`](Server/SetUp/)

- `Jenkins.sh` — installs Java 21 and Jenkins; invokes the Ubuntu setup script (case mismatch noted below).
- `ubuntu.sh` — changes the Ubuntu user password interactively, adds sudo privileges, invokes Docker setup.
- `Docker.sh` — installs Docker Engine, Buildx and Compose; enables the service.
- `Jenkins-Docker.sh` — adds the Jenkins user to the Docker group; verifies access.
- `AWS-CLI.sh` — intends to install AWS CLI v2; invokes Node.js setup.
- `NodeJs.sh` — installs Node.js 24 and checks installed tooling and Jenkins access.

### Kubernetes-oriented host — [`Server/k8s/`](Server/k8s/)

- `Jenkins.sh` → `Ubuntu.sh` → `Docker.sh` → `Jenkins-Docker.sh` → `AWS-CLI.sh` → `Kind.sh` → `NodeJs.sh` **(intended script chain)**.
- `Kind.sh` — installs/verifies **kind** and **kubectl**; it does **not** create a Kubernetes cluster.
- `NodeJs.sh` — installs Node.js 24 and checks Java, Jenkins, Docker, AWS CLI, kind and kubectl.
- **Execution caution:** Several scripts use relative `./` calls and undefined `log`/`warn` functions; the current chain is not guaranteed to work unchanged.

## ⚡ Getting Started

**Prerequisites:** AWS credentials/permissions, Terraform, Ubuntu EC2 access and reviewed scripts.

```bash
# Clone and inspect
 git clone https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Infra.git
 cd Chatly-Infra

# Inspect configuration before executing a plan
 terraform fmt -check -recursive
 terraform init
 terraform validate
 terraform plan

# Only after reviewing the plan and fixing prerequisites:
# terraform apply
```

- **State backend:** `terraform.tf` points to an existing `hm-project-bucket` S3 bucket. It must be available before `terraform init`; it is **not** automatically bootstrapped by the separately defined S3 module.
- **Credentials:** Use appropriately scoped AWS authentication; do not commit access keys, Terraform state or `.pem` files.
- **Do not execute shell setup scripts blindly** on production servers; review permissions, URLs, paths and defaults first.

## ⚠️ Before Deploying

- **Security group:** SSH (`22`) and Jenkins (`8080`) are open to `0.0.0.0/0` by default. Restrict to trusted IPs or secure access methods before use.
- **Password:** `Server/k8s/Ubuntu.sh` sets a fixed weak Ubuntu password. Remove this behavior and use SSH keys / secure identity management.
- **Subnet routing:** The so-called private subnet also routes `0.0.0.0/0` through the internet gateway. Rework its routing for genuinely private workloads.
- **S3 state:** Backend bucket `hm-project-bucket` differs from the declared S3 module's `chatly-s3-bucket`; confirm bootstrap, encryption and access controls.
- **Bash correctness:** `Server/SetUp/AWS-CLI.sh` references missing `common.sh`; `Jenkins.sh` references `Ubuntu.sh` while the file is `ubuntu.sh`; Kubernetes scripts include unbound logging functions and working-directory-dependent calls.
- **Privileges:** Docker-group membership effectively grants powerful host access. Avoid unnecessary Jenkins/controller-side Docker privileges.

## 🔗 Related Project

- [Chatly-Messaging — application, Docker and Jenkins pipelines](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Messaging)
- [Chatly Jenkins CI/CD documentation](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Messaging/tree/main/Jenkins)

## 👨‍💻 Author

**Engg. Sayed Abdul Qayum** — DevOps Engineer | Cloud Infrastructure | Automation

<p align="left"><a href="https://www.linkedin.com/in/sayed-abdul-qayum/"><img src="https://cdn-icons-png.flaticon.com/512/145/145807.png" alt="LinkedIn" width="42" height="42"/></a> &nbsp; <a href="https://github.com/Engg-Sayed-Abdul-Qayum"><img src="https://cdn-icons-png.flaticon.com/512/733/733553.png" alt="GitHub" width="42" height="42"/></a> &nbsp; <a href="https://mail.google.com/mail/?view=cm&fs=1&to=Engg.syedabdulqayum@gmail.com"><img src="https://cdn-icons-png.flaticon.com/512/5968/5968534.png" alt="Email" width="42" height="42"/></a></p>

## 📁 Repository Structure

```text
Chatly-Infra/
├── .gitignore                        # Ignore state, keys, plans, local secrets
├── main.tf                           # Root module orchestration, 2 EC2 instances
├── provider.tf                       # AWS region and provider
├── terraform.tf                      # Required providers and S3 state backend
├── variables.tf                      # Default AWS region
├── Modules/
│   ├── VPC/                          # Network, subnets, routes, internet gateway
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── output.tf
│   ├── EC2/                          # EC2 resources and outputs
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── output.tf
│   │   ├── Key-Pair/                 # TLS key, AWS key pair, local PEM
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── output.tf
│   │   └── Security-Group/           # Shared network-access rules
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── output.tf
│   ├── ECR/                          # Container image registry
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── output.tf
│   ├── IAM/                          # EC2 role, ECR read access, profile
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── output.tf
│   └── S3/                           # Bucket, object, versioning
│       ├── main.tf
│       ├── variables.tf
│       └── output.tf
└── Server/
    ├── SetUp/                        # General Jenkins / Docker host setup
    │   ├── AWS-CLI.sh
    │   ├── Docker.sh
    │   ├── Jenkins-Docker.sh
    │   ├── Jenkins.sh
    │   ├── NodeJs.sh
    │   └── ubuntu.sh
    └── k8s/                          # kind/kubectl-capable host setup
        ├── AWS-CLI.sh
        ├── Docker.sh
        ├── Jenkins-Docker.sh
        ├── Jenkins.sh
        ├── Kind.sh
        ├── NodeJs.sh
        └── Ubuntu.sh
```

---
---

## 📌 Repository Status

![Status](https://img.shields.io/badge/Status-Active_Development-2ea44f?style=flat-square)

- Focus: CI automation and reproducible builds.
- Next: Testing, security scanning and deployment verification.
- ⭐ Stars, feedback and contributions are welcome.

---

## 🔗 Explore the complete project

- **Application repository:** [Chatly-Messaging](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Messaging)
- **Terraform infrastructure:** [Chatly-Infra](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Infra)
- **Kubernetes delivery:** [Chatly-Deployment](https://github.com/Engg-Sayed-Abdul-Qayum/Chatly-Deployment)

---
---

## ⭐ Support & Feedback

If you find this repository useful, consider giving it a star. Suggestions, technical feedback and ideas for improvement are welcome.

<div align="center">

**Learn. Automate. Improve. Repeat. 🚀**

*Building reliable software delivery workflows, one pipeline at a time.*

</div>
