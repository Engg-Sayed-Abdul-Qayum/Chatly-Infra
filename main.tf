module "S3-Bucket" {
  source = "./Modules/S3"
}

module "vpc" {
  source = "./Modules/VPC"
}

module "key-pair" {
  source = "./Modules/EC2/Key-Pair"
}

module "security-group" {
  source    = "./Modules/EC2/Security-Group"
  VPC-SG-ID = module.vpc.VPC-ID
}

module "ecr" {
  source = "./Modules/ECR"
}

module "iam" {
  source = "./Modules/IAM"
}


module "EC2-main" {
  source             = "./Modules/EC2"
  VPC-EC2-ID         = module.vpc.VPC-ID
  Subnet-Public-ID   = module.vpc.Public-Subnet-ID
  ec2-key-name       = module.key-pair.Key-pair-name
  ec2-security-group = module.security-group.SG-ID
  IAM                = module.iam.IAM-Name
}


module "EC2-slave-1" {
  source             = "./Modules/EC2"
  VPC-EC2-ID         = module.vpc.VPC-ID
  Subnet-Public-ID   = module.vpc.Public-Subnet-ID
  ec2-key-name       = module.key-pair.Key-pair-name
  ec2-security-group = module.security-group.SG-ID
  ec2-name           = "Chatly-K8s"
  IAM                = module.iam.IAM-Name
}

# module "EC2-slave-1" {
#   source             = "./Modules/EC2"
#   VPC-EC2-ID         = module.vpc.VPC-ID
#   Subnet-Public-ID   = module.vpc.Public-Subnet-ID
#   ec2-key-name       = module.key-pair.Key-pair-name
#   ec2-security-group = module.security-group.SG-ID
#   ec2-type           = "t2.medium"
#   ec2-name           = "Slave-1"
#   IAM                = module.iam.IAM-Name
# }

# module "EC2-slave-2" {
#   source             = "./Modules/EC2"
#   VPC-EC2-ID         = module.vpc.VPC-ID
#   Subnet-Public-ID   = module.vpc.Public-Subnet-ID
#   ec2-key-name       = module.key-pair.Key-pair-name
#   ec2-security-group = module.security-group.SG-ID
#   ec2-name           = "Slave-2"
#   ec2-type           = "t2.medium"
#   IAM                = module.iam.IAM-Name
# }