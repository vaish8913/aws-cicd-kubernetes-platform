
resource "aws_security_group" "ec2" {
  name        = "aws-cicd-platform-ec2-sg"
  description = "Security group for the AWS CI/CD platform EC2 instance"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "aws-cicd-platform-ec2-sg"
  }
}

# Allow public HTTP traffic
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.ec2.id
  description       = "Allow public HTTP application traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# Allow public HTTPS traffic
resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.ec2.id
  description       = "Allow public HTTPS application traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

# Allow outbound traffic for SSM, ECR, package downloads and updates
resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.ec2.id
  description       = "Allow outbound connectivity for platform operations"

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}
