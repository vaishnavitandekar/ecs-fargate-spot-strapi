locals {
  alb_subnets = values({
    for s in data.aws_subnet.public :
    s.availability_zone => s.id
  })
}
