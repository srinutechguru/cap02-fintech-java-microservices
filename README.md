What This Project Is & Real-Time Use Cases
What it does: Compiles a Java 17 Jakarta EE 10 WAR (cap02-fintech-java.war) via Maven, enforces SonarQube SAST & Quality Gates, publishes versioned artifacts to Nexus 3 Maven Releases, supports dual deployment (Path A: local Homebrew Tomcat :8088 | Path B: multi-stage Tomcat 10.1 Docker image srinutechguru/cap02-fintech-java:v1.0.0), scans with Trivy, and promotes across 6 Terraform-provisioned Kubernetes environments (dev → prod).

Real-Time Use Cases:

Online payment gateways and banking transaction status portals.

Legacy Java monolith/WAR-to-EKS modernization projects.

Regulated FinTech release trains requiring full artifact traceability from Git commit → Maven WAR → Nexus → Docker Hub → EKS.

Local (feature branch -> main) ──▶ GitHub (srinutechguru/cap02-fintech-java-microservices)
                                            │
                                            ▼ (Webhook / Poll)
                              Jenkins Controller (:8080)
  ┌─────────────────────────────────────────┼─────────────────────────────────────────┐
  │ 1. Checkout & mvn clean package (WAR)   │ 2. SonarQube SAST (:9000) + Quality Gate│
  │ 3. Upload WAR to Nexus Maven (:8081)    │ 4. Multi-Stage Docker Build + Trivy     │
  │ 5. Push to Docker Hub (srinutechguru/*) │ 6. Kustomize (dev→qa→perf→uat→pre-prod→ │
  │                                         │    prod) + ArgoCD ApplicationSet        │
  └─────────────────────────────────────────┴─────────────────────────────────────────┘
                                            │
        ┌───────────────────────────────────┴───────────────────────────────────┐
        ▼                                                                       ▼
Method 1: Local Mac mini (OrbStack + KinD CKA)            Method 2: AWS Cloud (Terraform IaC)
  ├── Terraform (kubernetes provider: 6 namespaces)         ├── Terraform (VPC + EKS 1.31)
  ├── Local Tomcat (:8088) WAR deployment                   ├── AWS ALB Ingress (Public Subnets)
  └── KinD CKA Pod (Tomcat 10.1 container :8080)            └── EKS Managed Node Group (Private)


cap02-fintech-java-microservices/
├── terraform/
│   ├── method1-local-kind/
│   │   ├── versions.tf
│   │   ├── main.tf
│   │   └── outputs.tf
│   └── method2-aws-eks/
│       ├── versions.tf
│       ├── variables.tf
│       ├── vpc-eks-tomcat.tf
│       └── outputs.tf
├── src/
│   └── main/
│       ├── java/com/srinutechguru/fintech/
│       │   ├── HealthServlet.java
│       │   └── PaymentStatusServlet.java
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           └── index.jsp
├── k8s/
│   ├── base/
│   │   ├── kustomization.yaml
│   │   └── app.yaml
│   └── overlays/
│       ├── dev/kustomization.yaml
│       ├── qa/kustomization.yaml
│       ├── perf/
│       │   ├── kustomization.yaml
│       │   └── hpa.yaml
│       ├── uat/kustomization.yaml
│       ├── pre-prod/
│       │   ├── kustomization.yaml
│       │   └── pdb.yaml
│       └── prod/
│           ├── kustomization.yaml
│           ├── hpa.yaml
│           ├── pdb.yaml
│           └── ingress-alb.yaml
├── argocd/
│   └── applicationset.yaml
├── scripts/
│   ├── build-and-load.sh
│   ├── promote.sh
│   ├── validate.sh
│   └── autofix.sh
├── docs/
│   ├── local_instructions_execution_validation.txt
│   ├── aws_terraform_execution_validation.txt
│   ├── jenkins_instructions_execution_validation.txt
│   └── jenkins.gitops_instructions_execution_validation.txt
├── pom.xml
├── Dockerfile
├── .env.example
├── .gitignore
├── .gitignore.example
├── Jenkinsfile
├── Jenkinsfile.gitops
└── README.md


# cap02-fintech-java-microservices

Production-grade **FinTech Java 17 Maven WAR + Tomcat 10.1 Release Platform** supporting **dual deployment** (local Homebrew Tomcat `:8088` + containerized Tomcat 10.1 on Kubernetes), provisioned with **Terraform** (both **Method 1: Local KinD `cka`** and **Method 2: AWS EKS 1.31**), **Kustomize 6-environment overlays (`dev` → `prod`)**, **ArgoCD `ApplicationSet`**, and **Jenkins dual CI/CD pipelines**.

## Endpoints
- `GET /` — FinTech Payments Portal UI (`index.jsp`)
- `GET /health` — JSON health probe for Kubernetes readiness/liveness
- `GET /api/payments/status` — Environment-aware payment gateway status API

## Quick Start (Method 1: Local KinD)
```bash
cp .env.example .env
chmod +x scripts/*.sh
./scripts/autofix.sh
./scripts/validate.sh
cd terraform/method1-local-kind && terraform init && terraform apply -auto-approve && cd ../..
./scripts/build-and-load.sh v1.0.0
kubectl apply -k k8s/overlays/dev
