variable "instances" {
  description = "Map of instance_name => instance_type"
  type        = map(string)
  default = {
    web1 = "t2.micro"
    web2 = "t3.micro"
    web3 = "t2.small"
  }
}
