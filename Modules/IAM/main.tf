# Create IAM Role for EC2
resource "aws_iam_role" "Chatly_ecr_role" {

  name = var.IAM-Name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = var.Statement-Effect
        Action = "sts:AssumeRole"

        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# Attach ECR Read-Only Policy
resource "aws_iam_role_policy_attachment" "ecr_read_only" {

  role = aws_iam_role.Chatly_ecr_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

# Create IAM Instance Profile
resource "aws_iam_instance_profile" "ec2_profile" {

  name = var.IAM-Profile

  role = aws_iam_role.Chatly_ecr_role.name
}