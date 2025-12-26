locals {
  alb_subnets = [
    for az, subnets in {
      for s in data.aws_subnet.public :
      s.availability_zone => s.id...
    } : subnets[0]
  ]
}
