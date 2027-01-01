variable "region" {
  description = "AWS Region"
  type        = string
  default     = "eu-north-1"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

variable "my_ip_cidr" {
  description = "Your public IP address with /32 at the end. Only this address can use SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0)) && var.my_ip_cidr != "0.0.0.0/0"
    error_message = "Enter your own IP address in the form x.x.x.x/32, not 0.0.0.0/0."
  }
}

variable "key_name" {
  description = "Name of an EC2 key pair that already exists in the region. Needed for SSH"
  type        = string
  default     = null
}
