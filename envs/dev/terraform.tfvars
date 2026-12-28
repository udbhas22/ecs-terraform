# Your values for this environment. Anything not set here uses the default
# from variables.tf.

aws_region  = "us-east-1"
project     = "demo"
environment = "dev"

# Set to false to save ~$0.045/h: no NAT, tasks get public IPs instead.
enable_nat_gateway = true

container_image   = "public.ecr.aws/nginx/nginx:latest"
container_port    = 80
health_check_path = "/"

desired_count = 2
min_capacity  = 2
max_capacity  = 4
