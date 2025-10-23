variable "dynamodb_table_name" {
  type = string
  default = "Terra-Test-table-by-Mahshin"
  description = "This is table name for Dynamodb"
}

variable "ami_id" {
  default = "ami-0ffd8e96d1336b6ac"
  type = string
  description = "This is the ami id for ec2(ubuntu)"
}