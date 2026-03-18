provider "local" {}

# variables
variable "filename" {
  description = "Name of the file"
}

variable "message" {
  description = "Content of the file"
}

# resource
resource "local_file" "file" {
  filename = var.filename
  content  = var.message
}

# output
output "file_name" {
  value = local_file.file.filename
}
