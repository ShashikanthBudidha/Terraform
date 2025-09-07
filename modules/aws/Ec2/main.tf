provider "aws" {
  region                   = "ap-south-1"
  shared_credentials_files = ["~/.aws/credentials"]
  profile                  = "tuto"
}

resource "aws_key_pair" "crm-ec2-key-pair" {
  key_name   = "crm-ec2-key-pair"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDbhdWUYeGo2RoXQtV8DW8EaaJYKNA2w30uhXyFVlLWUtOJ6Nvyesk7l6bv9uiKxTsrHTYltXNXinYzMjjcUBf4SjKSO1LTWTu0gR4dtlolOMHHne38h78IMK8uPYQQWF79qRRwG/2Bjvyt/sT3EcwHVsoogX0pb+BzzaZ1EmvJWUYBEiue0zRN3r490RyTpCy7nF2XRabbsRoCpXMF6lqpG6mvAHZTclY4QkdIJGARnp1AhItqIWFxXBoRhcd9j7iTo3FeLbPBscI+gT6JR1X0MLwX/FSQ0/PWF4Y0mm0KNt9Y9ZkjmrI04BTMLuyUDDhT4Zd8ZMqnRQODMyslSwg/ vagrant@sloopstash-ubuntu-linux-18-04-server"
}

resource "aws_placement_group" "crm-ec2-redis-pg" {
  name     = "crm-ec2-redis-pg"
  strategy = "partition"
  partition_count = 2
    tags = {
        Name        = "crm-ec2-redis-pg"
        Environment = "production"
        Stck        = "crm"
        
    }
}

resource "aws_placement_group" "crm-ec2-app-pg" {
  name     = "crm-ec2-app-pg"
  strategy = "spread"
  spread_level = "rack"
    tags = {
        Name        = "crm-ec2-app-pg"
        Environment = "production"
        Stck        = "crm"
    }
}

resource "aws_placement_group" "crm-ec2-nginx-pg" {
  name     = "crm-ec2-nginx-pg"
  strategy = "spread"
  spread_level = "rack"
    tags = {
        Name        = "crm-ec2-nginx-pg"
        Environment = "production"
        Stck        = "crm"
    }
}

resource "aws_instance" "crm_redis" {
  count = 1

  launch_template {
    name    = "crm-ec2-redis-lt"
 
  }
 
  subnet_id                   = aws_subnet.crm_vpc_redis_sn_1.id
  private_ip                  = " 12.1.2.10"
  associate_public_ip_address = false

  tags = {
    Name         = "crm-ec2-redis-inst-1"
    Environment  = "stg"
    Stack        = "crm"
   
  }
}

resource "aws_instance" "crm_app" {
  count = 1

  launch_template {
    name    = "crm-ec2-app-lt"
    
  }

  subnet_id                   = aws_subnet.crm_vpc_app_sn_1.id
  private_ip                  = "12.1.3.10"

    tags = {
        Name         = "crm-ec2-app-inst-1"
        Environment  = "stg"
        Stack        = "crm"
    }

}

resource "aws_instance" "crm_nginx" {
  count = 1

  launch_template {
    name    = "crm-ec2-nginx-lt"

  }

  subnet_id                   = aws_subnet.crm_vpc_nginx_sn_1.id
  private_ip                  = "12.1.6.10"

    tags = {
        Name         = "crm-ec2-nginx-inst-1"
        Environment  = "stg"
        Stack        = "crm"
    }

}

resource "aws_instance" "crm_bastion" {
  count = 1

  launch_template {
    name    = "crm-ec2-bastion-lt"
 
  }

  subnet_id                   = aws_subnet.crm_vpc_bastion_sn_1.id
  private_ip                  = "12.1.7.10"

  tags = {
      Name         = "crm-ec2-bastion-inst-1"
      Environment  = "stg"
      Stack        = "crm"
  }

}

