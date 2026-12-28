# ECS Fargate service with Terraform

The same architecture as the console walkthrough, built from six reusable modules:

```
Internet -> ALB (public subnets) -> target group (ip) -> Fargate tasks (private subnets)
Tasks -> NAT gateway -> ECR / CloudWatch Logs
```

## Layout

```
ecs-terraform/
├── envs/
│   └── dev/                 # root module: run terraform here
│       ├── versions.tf      # Terraform + AWS provider versions
│       ├── providers.tf     # AWS region and default tags
│       ├── backend.tf       # where state is stored (local by default)
│       ├── variables.tf     # inputs for this environment
│       ├── terraform.tfvars # your values for those inputs
│       ├── main.tf          # calls the six modules and wires them
│       └── outputs.tf       # app_url and other useful values
└── modules/
    ├── network/             # VPC, subnets, IGW, NAT, route tables
    ├── security-groups/     # ALB SG, ECS task SG
    ├── iam/                 # task execution role, task role
    ├── alb/                 # ALB, ip target group, HTTP listener
    ├── ecs-cluster/         # Fargate cluster + capacity providers
    └── ecs-service/         # log group, task definition, service, auto scaling
```

## Run it

Prerequisites: Terraform >= 1.5 and AWS credentials (`aws configure` or `aws sso login`).

```bash
cd envs/dev
terraform init        # download the AWS provider, load modules
terraform fmt -recursive ../..
terraform validate    # syntax and type checks
terraform plan        # preview: "Plan: 36 to add, 0 to change, 0 to destroy"
terraform apply       # type "yes" to create
terraform output app_url
```

Tasks take 1-3 minutes to become healthy after apply. Then open `app_url`.

## Clean up

```bash
terraform destroy     # deletes everything in the right order
```

## Cost

About $0.10/hour in us-east-1 while running (2 small Fargate tasks, ALB, one NAT gateway).
Set `enable_nat_gateway = false` in `terraform.tfvars` to drop the NAT gateway; tasks then
run in public subnets with public IPs.
