output "crm_pvc_net_id" {
  value = aws_vpc.crm_pvc_net.id
}
output "crm_vpc_bastion_sn_1_id" {
  value = aws_subnet.crm_vpc_bastion_sn_1.id
}
output "crm_vpc_bastion_sn_2_id" {
  value = aws_subnet.crm_vpc_bastion_sn_2.id
}
output "crm_vpc_redis_sn_1_id" {
  value = aws_subnet.crm_vpc_redis_sn_1.id
}
output "crm_vpc_redis_sn_2_id" {
  value = aws_subnet.crm_vpc_redis_sn_2.id
}
output "crm_vpc_app_sn_1_id" {
  value = aws_subnet.crm_vpc_app_sn_1.id
}
output "crm_vpc_app_sn_2_id" {
  value = aws_subnet.crm_vpc_app_sn_2.id
}

