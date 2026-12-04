variable "owner" {
  type        = string
  description = "Owner tag to which the artifacts belong"
  default     = "HC"
}
variable "aws_region" {
  type        = list(string)
  description = "AWS Region for image"
  default     = []
}
variable "aws_instance_type" {
  type        = string
  description = "Instance Type for Image"
  default     = "t3.micro"
}


