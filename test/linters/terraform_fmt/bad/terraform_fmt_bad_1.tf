resource "aws_instance" "instanceWithVpc" {
  ami           = "some-id"
  instance_type = "t2.micro"

  monitoring    = true
  ebs_optimized = true

  vpc_security_group_ids = ["sg-12345678901234567"]
  subnet_id              = "subnet-12345678901234567"

  metadata_options {
    http_endpoint = "disabled"
  }

  tags = {
    Name      = "HelloWorld"
    yor_trace = "5e340fd9-9915-46df-9d9e-becd8084226c"
  }
}
