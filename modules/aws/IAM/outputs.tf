output "secret_access_key" {
  value     = aws_iam_access_key.tuto_user_key.secret
}
output "access_key_id" {
  value     = aws_iam_access_key.tuto_user_key.id
}
