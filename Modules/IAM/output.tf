output "IAM-Role" {
  value = aws_iam_role.Chatly_ecr_role.name
}

output "IAM-Role-ID" {
  value = aws_iam_role.Chatly_ecr_role.id
}

output "IAM-Policy" {
  value = aws_iam_role_policy_attachment.ecr_read_only.policy_arn
}

output "IAM-Name" {
  value = aws_iam_instance_profile.ec2_profile.name
}
