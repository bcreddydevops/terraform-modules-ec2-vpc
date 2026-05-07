variable "project" {
  type    = string
  default = "bcreddydevops"
}

variable "environment" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "ami_id" {
  type    = string
  default = "ami-0c3389a4fa5bddaad"
}