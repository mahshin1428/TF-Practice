variable "my-env" {
  description = "this is the enviroment for infra"
  type = string
}

variable "ami_id" {
  description = "This is the ami id foe ec2"
  type = string
}

variable "instance_type" {
  description = "This is the type of instance for EC2"
  type = string
}

variable "instance_count" {
  description = "This is the count of instances"
  type = number
}