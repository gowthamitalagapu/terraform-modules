provider "aws" {
  region = "us-east-1"
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami_value = "ami-02fffd5f990bcc920"
  instance_type_value = "t2.micro"
  subnet_id_value = "subnet-09af9cd56ee810073"
}
