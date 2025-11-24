# Variables
enviroment       = "dev"
business_context = "pipeline-proj"

# EC2 Variables
instance_type = "t2.nano"

# Network Variables
cidr_block  = "10.0.0.0/16"
subnet_cidr = ["10.0.0.1/24", "10.0.0.2/24"]

# S3 Variables

# Account assuming Variables (needed to assume cross-account roles - different for each environment)
account_id = "123456789012"
