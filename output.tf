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


