output "vpc-id" {
    value = aws_vpc.main.id
}

output "IGW-id" {
    value = aws_internet_gateway.main.id
}

output "subnet_public" {
    type = list(string)
    value = aws_subnet.public[*].id
}


output "subnet_public_rt" {
    value = aws_route_table.public_RT.id
}

output "subnet_private_rt" {
    value = aws_route_table.private_RT.id
}

output "subnet_database-rt" {
    value = aws_route_table.database_RT.id
}

