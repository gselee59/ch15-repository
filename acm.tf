
# 12. acm.tf - 이미 발급된 인증서 조회
data "aws_acm_certificate" "cert" {
  domain      = "88lab.shop"           # 중요 : ACM 콘솔에 표시된 도메인과 똑같이
  statuses    = ["ISSUED"]
  most_recent = true
}

# HTTPS 리스너
resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.web-lb.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn   = data.aws_acm_certificate.cert.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.terraform-prd-tg.arn
  }
}