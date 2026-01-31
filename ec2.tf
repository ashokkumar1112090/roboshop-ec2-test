# module "catalogue" {
#     source = "../terraform-aws-instance"
#     ami_id = "ami-0220d79f3f480ecf5"
#     instance_type = "t3.micro"
#     sg_ids = ["sg-06b1c55811ca2fdb5"]
#     tags = {
#         Name = "modules-demo"
#     }
# }


module "catalogue" {
  source = "../terraform-aws-instance"   #see this path-folder
 ami_id = var.ami_id
    sg_ids = var.sg_ids
    instance_type = var.instance_type
    tags = var.tags
    
}

output "pub_ip" {
    value = module.catalogue.public_ip #dont call module resource here like
                                       # aws_instance.this.public_ip(module)
}

output "priv_ip" {
    value = module.catalogue.private_ip
}

output "id" {
    value = module.catalogue.instance_id
}