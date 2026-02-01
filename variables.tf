#IF we wont keep default then it is mandatory
variable "vpc_cidr" {
    type = string
    description = "please provide vpc cidr" 
}

variable "project_name" {
    type = string
}

variable "environment" {
    type = string
}

# if user want to add any extra tags they override it because we give default equal to empty
variable "vpc_tags" {
    type = map
    default = {}  
}

variable "igw_tags" {
    type = map
    default = {} 
}

variable "public_subnet_cidrs" {
    type = list
}

variable "public_subnet_tags" {
    type = map
    default = {}
}

variable "private_subnet_cidrs" {
    type = list
}

variable "private_subnet_tags" {
    type = map
    default = {}
}

variable "database_subnet_cidrs" {
    type = list
}

variable "database_subnet_tags" {
    type = map
    default = {}
}

variable "public_route_table_tags" {
    type = map
    default = {}
}

variable "private_route_table_tags" {
    type = map
    default = {}
}

variable "database_route_table_tags" {
    type = map
    default = {}
}
variable "eip_tags" {
    type = map
    default = {}
}

variable "nat_gateway_tags" {
    type = map
    default = {}
}

variable "is_peering_required" {
    type = bool
    default = true
}