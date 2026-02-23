# Data source to get available AZs in vote_app region
data "aws_availability_zones" "vote_app" {
  provider = aws.vote_app
  state    = "available"
}

# Data source to get available AZs in result_app region
data "aws_availability_zones" "result_app" {
  provider = aws.result_app
  state    = "available"
}
