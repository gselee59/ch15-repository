# 11.route53.tf
# 호스팅 영역 생성
resource "aws_route53_zone" "route53" {
  name = "88lab.shop"                    # 본인 도메인으로 변경
}

# www.본인도메인 → ALB 연결
resource "aws_route53_record" "www" {
  zone_id = aws_route53_zone.route53.zone_id
  name    = "www"
  type    = "A"

  alias {
    name                   = aws_lb.web-lb.dns_name
    zone_id                = aws_lb.web-lb.zone_id
    evaluate_target_health = true
  }
}

# 가비아에 등록할 네임서버 4개 출력
output "name_servers" {
  value = aws_route53_zone.route53.name_servers
}