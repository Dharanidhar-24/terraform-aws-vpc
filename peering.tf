resource "aws_vpc_peering_connection" "default" {
    count = var.is_peering_required ? 1 : 0
    peer_vpc_id = data.aws_vpc.default.id #acceptor
    vpc_id = aws_vpc.main.id #requestor

    accepter {
      allow_remote_vpc_dns_resolution = true
    }

    requester {
      allow_remote_vpc_dns_resolution = true
    }

    auto_accept = true # it works only when both are in same account

    tags = merge(
        var.vpc_tags,
        local.common_tags,
        {
            Name = "${local.common_name_suffix}-default"
        }
    ) 
}

resource "aws_route" "public_peering" {
    count = var.is_peering_required ? 1 : 0
    route_table_id = aws_route_table.public.id
    destination_cidr_block = data.aws_vpc.default.cidr_block # destination cidr need to be provide
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id # vpc id
}

resource "aws_route" "default_peering" {
    count = var.is_peering_required ? 1 : 0
    route_table_id = data.aws_route_table.main.id
    destination_cidr_block = var.vpc_cidr # destination cidr need to be provide
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id # vpc id (here we are using count it will be list so to refer we need to use count.index only)
}