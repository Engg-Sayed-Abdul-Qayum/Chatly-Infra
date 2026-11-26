variable "IAM-Name" {
  description = "This is the Name of IAM Role"
  type = string
  default = "Chatly-IAM"
}

variable "Statement-Effect" {
  description = "This is the Statement Effect variable"
  type = string
  default = "Allow"
}

variable "IAM-Profile" {
  description = "This is the IAM Instance Profile Name"
  type = string
  default = "Chatly-Instance-Profile"
}