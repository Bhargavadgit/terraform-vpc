variable "project" {
    type = string
}

variable "environment" {
    type = string
}

variable "vpc_tags" {
    type = map
    default = {}
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}

variable "igw_tags" {
    type = map
    default = {}
}

variable "public_subnet_tags" {
    type = map
    default = {}
}

variable "public_subnet_cidrs" {
    type = list 
    default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_az_names" {
    type = list 
    default = ["us-east-1a", "us-east-1b"]
}

variable "private_subnet_tags" {
    type = map
    default = {}
}

variable "private_subnet_cidrs" {
    type = list 
    default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "private_az_names" {
    type = list 
    default = ["us-east-1a", "us-east-1b"]
}   

variable "database_subnet_tags" {
    type = map
    default = {}
}

variable "database_subnet_cidrs" {
    type = list 
    default = ["10.0.21.0/24", "10.0.22.0/24"]
}

variable "database_az_names" {
    type = list 
    default = ["us-east-1a", "us-east-1b"]
}   

variable "pub_RT_tags" {
   type = map
    default = {} 
}  

variable "pri_RT_tags" {
   type = map
    default = {} 
}  



variable "db_RT_tags" {
   type = map
    default = {} 
}