resource "aws_vpc" "main" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = merge(
    var.vpc_tags,
    local.common_tags
  )
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = merge (
    var.igw_tags,
    local.common_tags
  )
}

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnet_cidrs[count.index]
  availability_zone = var.public_az_names[count.index]

  tags = merge (
    var.public_subnet_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-public-${split("-",var.private_az_names[count.index])[2]}"
    }
  )
}

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.private_az_names[count.index]

  tags = merge (
    var.private_subnet_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-Private-${split("-",var.private_az_names[count.index])[2]}"
    }
  )
}

resource "aws_subnet" "database" {
  count = length(var.database_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.database_subnet_cidrs[count.index]
  availability_zone = var.database_az_names[count.index]

  tags = merge (
    var.database_subnet_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-database-${split("-",var.private_az_names[count.index])[2]}"
    }
  )
}

resource "aws_db_subnet_group" "db_subnet" {
  name       = "db_subnet"
  subnet_ids = aws_subnet.database[*].id

  tags = local.common_tags
}

resource "aws_route_table" "public_RT" {
  vpc_id = aws_vpc.main.id

  tags = merge (
    var.pub_RT_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-public_route_table"
    }
  )
}

resource "aws_route_table" "private_RT" {
  vpc_id = aws_vpc.main.id

  tags = merge (
    var.pri_RT_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-private_route_table"
    }
  )
}

resource "aws_route_table" "database_RT" {
  vpc_id = aws_vpc.main.id

  tags = merge (
    var.db_RT_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-database_route_table"
    }
  )
}