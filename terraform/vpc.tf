resource "aws_vpc_vpc" "three-tier-vpc" {
  cidr_block = "10.0.0.0/16"
}

# Building A (10.0.1.0/24):     Rooms 1-256
# Building B (10.0.2.0/24):     Rooms 1-256
# Building C (10.0.3.0/24):     Rooms 1-256
# Public Subnet

resource "aws_subnet" "three-tier-public-subnet" {
    vpc_id                  = aws_vpc.three-tier-vpc.id
    cidr_block              = "10.0.1.0/24"
    map_public_ip_on_launch = true
    # availability_zone      = "us-east-1a"
}

# Public Subnet: Has a route to an Internet Gateway, allowing direct internet access
resource "aws_internet_gateway" "three-tier-igw" {
    vpc_id = aws_vpc.three-tier-vpc.id
}

# private subnet


# # 4. Private Subnet
# resource "aws_subnet" "private" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = "10.0.2.0/24"
#   availability_zone = "us-east-1a"
