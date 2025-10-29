resource "aws_iam_instance_profile" "inst_profile" {
  #name = "ec2_instance_profile"
  role = var.inst_role

}

resource "aws_instance" "ec2_instance_default" {
  ami = var.ami_id
  instance_type = var.instance_type
  iam_instance_profile = aws_iam_instance_profile.inst_profile.name
  key_name = var.inst_key_name
  vpc_security_group_ids =  [var.inst_sec_grp]
  root_block_device {
    volume_size = var.vol_size  
    volume_type = "gp3" 
  }
  instance_market_options {
    market_type = "spot"
  }
  tags = {
    iac = "terraform"
    Name = var.inst_name
  }
}