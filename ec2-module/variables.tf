variable "instance_type" {
    type = string
    default = "t2.micro" 
    validation {
      condition     = contains(["t2.micro","t2.small","t2.medium"],var.instance_type)
      error_message = "Instance type forbiden"
    }
}

variable "ami_id" {
    type    = string
}
variable "inst_role" {
   type = string  
}

variable inst_sec_grp {
   type = string
}

variable "vol_size" {
  type = number
}

variable "inst_key_name" {
  type = string
}

variable "inst_name" { 
  type = string
}

