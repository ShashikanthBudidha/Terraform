provider "aws" {
    region = "ap-south-1"
    shared_credentials_files = ["~/.aws/credentials"]
    profile = "tuto"

}

resource "aws_vpc" "crm_pvc_net" {   
    cidr_block = var.cidr_block
    instance_tenancy = "default"
    enable_dns_support = true
    enable_dns_hostnames = true
    tags = {
        Name         = var.aws_vpc_name
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
  
}

resource "aws_internet_gateway" "crm_pvc_igw" {
    vpc_id = aws_vpc.crm_pvc_net.id
    tags = {
        Name         = var.aws_vpc_name
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}

resource "aws_subnet" "crm_vpc_redis_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_redis_sn_1
    availability_zone = "ap-south-1a"
  
}

resource "aws_subnet" "crm_vpc_redis_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_redis_sn_2
    availability_zone = "ap-south-1b" 
}

resource "aws_subnet" "crm_vpc_app_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_app_sn_1
    availability_zone = "ap-south-1a"
  
}

resource "aws_subnet" "crm_vpc_app_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_app_sn_2
    availability_zone = "ap-south-1b" 
  
}

resource "aws_subnet" "crm_vpc_nginx_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_nginx_sn_1
    availability_zone = "ap-south-1a"
  
}

resource "aws_subnet" "crm_vpc_nginx_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_nginx_sn_2
    availability_zone = "ap-south-1b" 
  
}

resource "aws_subnet" "crm_vpc_bastion_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_bastion_sn_1
    availability_zone = "ap-south-1a"

}

resource "aws_subnet" "crm_vpc_bastion_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_bastion_sn_2
    availability_zone = "ap-south-1b"
}
resource "aws_subnet" "crm_vpc_nat_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_nat_sn_1
    availability_zone = "ap-south-1a"
}

resource "aws_subnet" "crm_vpc_nat_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_nat_sn_2
    availability_zone = "ap-south-1b"
}

resource "aws_subnet" "crm_vpc_loadbalancer_sn_1" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_loadbalancer_sn_1
    availability_zone = "ap-south-1a"  
}

resource "aws_subnet" "crm_vpc_loadbalancer_sn_2" {
    vpc_id = aws_vpc.crm_pvc_net.id
    cidr_block = var.crm_vpc_loadbalancer_sn_2
    availability_zone = "ap-south-1b"  
}

resource "aws_eip" "crm_vpc_nat_eip" {
    tags = {
        Name         = "crm_vpc_nat_eip"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}

resource "aws_nat_gateway" "crm_vpc_nat_gw" {
    allocation_id = aws_eip.crm_vpc_nat_eip.id
    subnet_id = aws_subnet.crm_vpc_nat_sn_2.id
    tags = {
        Name         = "crm_vpc_nat_gw"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
  
}

resource "aws_route_table" "crm_vpc_public_rt" {
    vpc_id = aws_vpc.crm_pvc_net.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.crm_pvc_igw.id
    }
    tags = {
        Name         = "crm_vpc_public_rt"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
    }

}
resource "aws_route_table_association" "crm_vpc_public_rt_association_1" {
  subnet_id      = aws_subnet.crm_vpc_bastion_sn_1.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table_association" "crm_vpc_public_rt_association_2" {
  subnet_id      = aws_subnet.crm_vpc_bastion_sn_2.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table_association" "crm_vpc_public_rt_association_3" {
  subnet_id      = aws_subnet.crm_vpc_loadbalancer_sn_1.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table_association" "crm_vpc_public_rt_association_4" {
  subnet_id      = aws_subnet.crm_vpc_loadbalancer_sn_2.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table_association" "crm_vpc_public_rt_association_5" {
  subnet_id      = aws_subnet.crm_vpc_nat_sn_1.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table_association" "crm_vpc_public_rt_association_6" {
  subnet_id      = aws_subnet.crm_vpc_nat_sn_2.id
  route_table_id = aws_route_table.crm_vpc_public_rt.id
}

resource "aws_route_table" "crm_vpc_private_rt" {
    vpc_id = aws_vpc.crm_pvc_net.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.crm_vpc_nat_gw.id
    }
    tags = {
        Name         = "crm_vpc_private_rt"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
    }

}
resource "aws_route_table_association" "crm_vpc_private_rt_association_1" {
  subnet_id      = aws_subnet.crm_vpc_redis_sn_1.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}
resource "aws_route_table_association" "crm_vpc_private_rt_association_2" {
  subnet_id      = aws_subnet.crm_vpc_redis_sn_2.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}
resource "aws_route_table_association" "crm_vpc_private_rt_association_3" {
  subnet_id      = aws_subnet.crm_vpc_app_sn_1.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}
resource "aws_route_table_association" "crm_vpc_private_rt_association_4" {
  subnet_id      = aws_subnet.crm_vpc_app_sn_2.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}
resource "aws_route_table_association" "crm_vpc_private_rt_association_5" {
  subnet_id      = aws_subnet.crm_vpc_nginx_sn_1.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}
resource "aws_route_table_association" "crm_vpc_private_rt_association_6" {
  subnet_id      = aws_subnet.crm_vpc_nginx_sn_2.id
  route_table_id = aws_route_table.crm_vpc_private_rt.id
}

resource "aws_security_group" "crm_vpc_loadbalancer_sg" {
    vpc_id = aws_vpc.crm_pvc_net.id
    name = "crm-vpc-loadbalancer-sg"
    description = "Security group for CRM VPC"
    tags = {
        Name         = "crm-vpc-loadbalancer-sg"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}

resource "aws_vpc_security_group_ingress_rule" "crm_vpc_loadbalancer_sg_ingress" {
    security_group_id = aws_security_group.crm_vpc_loadbalancer_sg.id
    ip_protocol       = "tcp"
    from_port         = 80
    to_port           = 80
    cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_vpc_security_group_egress_rule" "crm_vpc_loadbalancer_sg_egress" {
    security_group_id = aws_security_group.crm_vpc_loadbalancer_sg.id
    ip_protocol       = "-1"
    cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_security_group" "crm_vpc_bastion_sg" {
    vpc_id = aws_vpc.crm_pvc_net.id
    name = "crm-vpc-bastion-sg"
    description = "Security group for CRM VPC Bastion Host"
    tags = {
        Name         = "crm-vpc-bastion-sg"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}

resource "aws_vpc_security_group_ingress_rule" "crm_vpc_bastion_sg_ingress" {
    security_group_id = aws_security_group.crm_vpc_bastion_sg.id
    ip_protocol       = "tcp"
    from_port         = 22
    to_port           = 22
    cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_vpc_security_group_egress_rule" "crm_vpc_bastion_sg_egress" {
    security_group_id = aws_security_group.crm_vpc_bastion_sg.id
    ip_protocol       = "-1"
    cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_security_group" "crm_vpc_nat_sg" {
    vpc_id = aws_vpc.crm_pvc_net.id
    name = "crm-vpc-nat-sg"
    description = "Security group for CRM VPC NAT Gateway"
    tags = {
        Name         = "crm-vpc-nat-sg"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}
resource "aws_vpc_security_group_ingress_rule" "crm_vpc_nat_sg_ingress" {
    security_group_id = aws_security_group.crm_vpc_nat_sg.id
    ip_protocol       = "tcp"
    from_port         = 80
    to_port           = 80
    cidr_ipv4         = "12.1.0.0/16"
}

resource "aws_vpc_security_group_egress_rule" "crm_vpc_nat_sg_egress" {
    security_group_id = aws_security_group.crm_vpc_nat_sg.id
    ip_protocol       = "-1"
    cidr_ipv4         = "0.0.0.0/0"

}
resource "aws_security_group" "crm_vpc_nginx_sg" {
    vpc_id = aws_vpc.crm_pvc_net.id
    name = "crm-vpc-nginx-sg"
    description = "Security group for CRM VPC Nginx"
    tags = {
        Name         = "crm-vpc-nginx-sg"
        environment  = var.environment
        organization = "sloopstash"
        region       = "ap-south-1"
        stack       = "crm"
    }
}

resource "aws_vpc_security_group_ingress_rule" "crm_vpc_nginx_sg_ingress" {
    security_group_id = aws_security_group.crm_vpc_nginx_sg.id
    ip_protocol       = "tcp"
    from_port         = 80
    to_port           = 80
    referenced_security_group_id = aws_security_group.crm_vpc_loadbalancer_sg.id
}

resource "aws_vpc_security_group_ingress_rule" "nginx_ssh" {
  security_group_id              = aws_security_group.crm_vpc_nginx_sg.id
  ip_protocol                    = "tcp"
  from_port                      = 22
  to_port                        = 22
  referenced_security_group_id   = aws_security_group.crm_vpc_bastion_sg.id
}

resource "aws_vpc_security_group_egress_rule" "crm_vpc_nginx_sg_egress" {
    security_group_id = aws_security_group.crm_vpc_nginx_sg.id
    ip_protocol       = "-1"
    cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_security_group" "crm_vpc_app_sg" {
  name        = "crm-vpc-app-sg"
  description = "CRM VPC App security group."
  vpc_id      = aws_vpc.crm_pvc_net.id
  
  # Inbound Rules
  ingress {
    description      = "Allow TCP 2000 from nginx SG"
    from_port        = 2000
    to_port          = 2000
    protocol         = "tcp"
    security_groups  = [aws_security_group.crm_vpc_nginx_sg.id]
  }

  ingress {
    description      = "Allow TCP 2000 from load balancer SG"
    from_port        = 2000
    to_port          = 2000
    protocol         = "tcp"
    security_groups  = [aws_security_group.crm_vpc_loadbalancer_sg.id]
  }

  ingress {
    description      = "Allow SSH from bastion SG"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    security_groups  = [aws_security_group.crm_vpc_bastion_sg.id]
  }

  # Outbound Rules
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name         = "crm-vpc-app-sg"
    environment  = var.environment
    Stack        = "crm"
    Region       = "ap-south-1"
    Organization = "sloopstash"
  }
}

resource "aws_security_group" "crm_vpc_redis_sg" {
  name        = "crm-vpc-redis-sg"
  description = "CRM VPC Redis security group."
  vpc_id      = aws_vpc.crm_pvc_net.id

  # Inbound Rules
  ingress {
    description     = "Allow TCP 3000 from app SG"
    from_port       = 3000
    to_port         = 3000
    protocol        = "tcp"
    security_groups = [aws_security_group.crm_vpc_app_sg.id]
  }

  ingress {
    description     = "Allow SSH from bastion SG"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.crm_vpc_bastion_sg.id]
  }

  # Outbound Rules
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name         = "crm-vpc-redis-sg"
    environment  = var.environment
    Stack        = "crm"
    Region       = "ap-south-1"
    Organization = "sloopstash"
  }
}


