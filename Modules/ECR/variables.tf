variable "ECR-Name" {
    type = string
    default = "chatly-ecr-repo"
}

variable "Mutability-tag" {
  type = string
  default = "MUTABLE"
}

variable "push" {
  type = string
  default = "true"
}