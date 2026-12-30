# 8. Auto Scaling 
resource "aws_launch_template" "as_conf" {
  name_prefix     = "terraform-lc-backend-"
  image_id        = "ami-0cf9372f49658108b"        #ami 찾아서 입력
  instance_type   = "t3.micro"            
  key_name        = "20261109.key"             #본인 키페어 파일로 수정             
  vpc_security_group_ids = [aws_security_group.terraform-sg-bastion.id]

  user_data = base64encode(<<-EOF
              #!/bin/bash
              sudo dnf -y update
              sudo dnf -y install nginx
              sudo systemctl enable --now nginx
              EOF
              )
}

resource "aws_autoscaling_group" "terraform-prd-asg" {
  name                 = "terraform-prd-asg"
  launch_template {                 
    id      = aws_launch_template.as_conf.id
    version = "$Latest"   
  }
  vpc_zone_identifier  = [aws_subnet.terraform-pub-subnet-2a.id, aws_subnet.terraform-pub-subnet-2c.id]
  min_size             = 2      
  max_size             = 4     
  desired_capacity     = 3       
  health_check_type    = "ELB"  
  target_group_arns    = [aws_lb_target_group.terraform-prd-tg.arn]

  lifecycle {
    create_before_destroy = true
  }
}