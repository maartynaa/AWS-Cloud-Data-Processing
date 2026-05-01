resource "aws_ssm_parameter" "processed_bucket" {
  name  = "/datalake/processed_bucket"
  type  = "String"
  value = "datalake-processed-${var.account_number}-${var.student_initials}-${var.student_index_no}"

  tags = {
    Environment = "DEV"
  }
}