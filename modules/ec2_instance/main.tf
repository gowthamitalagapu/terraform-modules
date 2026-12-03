provider "aws" {
  region = "us-east-1"
}


resource "aws_instance" "example" {
    ami = var.ami_value
    instance_type = var.instance_type_value
    subnet_id = var.subnet_id_value
    associate_public_ip_address = true

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami_value = "ami-02fffd5f990bcc920"
  instance_type_value = "t2.micro"
  subnet_id_value = "subnet-09af9cd56ee810073"

}
