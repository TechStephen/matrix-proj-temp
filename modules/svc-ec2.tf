module "ec2" {
  source        = "./ec2"
  subnet_id     = module.network.subnet_id
  instance_type = var.instance_type
}
