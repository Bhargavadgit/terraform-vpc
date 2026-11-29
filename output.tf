output "vpc-id" {
    valve = aws_vpc.main.id
}

output "IGW-id" {
    valve = aws_internet_gateway.main.id
}