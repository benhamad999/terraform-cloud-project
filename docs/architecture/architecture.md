\# AWS Infrastructure Architecture



\## 1. Overview



The infrastructure is deployed on Amazon Web Services (AWS) using Terraform.



It is designed across two Availability Zones to improve availability and separate public, application, and database resources.



\## 2. Architecture Diagram



```mermaid

flowchart TB

&#x20;   Internet((Internet))

&#x20;   IGW\[Internet Gateway]



&#x20;   subgraph VPC\["AWS VPC - 10.20.0.0/16"]

&#x20;       subgraph AZ1\["Availability Zone 1"]

&#x20;           PUB1\["Public Subnet"]

&#x20;           APP1\["Private App Subnet"]

&#x20;           DB1\["Private DB Subnet"]

&#x20;       end



&#x20;       subgraph AZ2\["Availability Zone 2"]

&#x20;           PUB2\["Public Subnet"]

&#x20;           APP2\["Private App Subnet"]

&#x20;           DB2\["Private DB Subnet"]

&#x20;       end



&#x20;       ALB\["Application Load Balancer"]

&#x20;       ASG\["EC2 Auto Scaling Group"]

&#x20;       RDS\["RDS PostgreSQL"]

&#x20;       S3\["Amazon S3 Bucket"]

&#x20;   end



&#x20;   Internet --> IGW

&#x20;   IGW --> PUB1

&#x20;   IGW --> PUB2

&#x20;   PUB1 --> ALB

&#x20;   PUB2 --> ALB

&#x20;   ALB --> ASG

&#x20;   ASG --> APP1

&#x20;   ASG --> APP2

&#x20;   APP1 --> RDS

&#x20;   APP2 --> RDS

&#x20;   ASG --> S3

