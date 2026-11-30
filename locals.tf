locals {
    common_name = "${var.project}-${var.environment}"
    common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
    }
    Name = local.common_name
}


# string
# number
# boolean
# map
# list
