# Food Truck Infra

The FOOD TRUCK that carries ALL of Flavortown! AWS infrastructure managed with Terraform.

Food Truck Infra is the Terraform codebase that provisions and manages all of Flavortown's cloud infrastructure on AWS. From the VPC that connects everything to the EKS cluster that runs our services to the RDS database that stores our data — it's all defined as code right here.

## Modules

### Networking
VPC with public and private subnets across 3 availability zones. All services run in private subnets with public subnets used for load balancers and NAT gateways.

### Database
PostgreSQL 16 on RDS with auto-scaling storage. The single source of truth for all Flavortown data.

### Kubernetes
EKS cluster for running our containerized services. All component services (Kitchen API, Grill Master, etc.) run as deployments in this cluster.

## Environments

We run three environments: development, staging, and production. Each gets its own VPC, database, and EKS cluster. Infrastructure changes are promoted through environments via PR-based workflows.

## State Management

Terraform state is stored in S3 with DynamoDB locking. State is segmented by environment to prevent cross-environment conflicts.
