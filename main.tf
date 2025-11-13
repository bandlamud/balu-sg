resource "aws_security_group" "main" {
  name        = var.sg_name
  description = var.description
  vpc_id      = var.vpc_id

  tags = merge(
    var.sg_tags,
    local.coman_tags,
    {
        Name = "${local.coman_name_suffix}-${var.sg_name}"
    }
  )
}