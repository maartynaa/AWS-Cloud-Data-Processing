resource "aws_kinesis_stream" "cryptostock_stream" {
  name             = "cryptostock-${var.account_number}-${var.student_initials}-${var.student_index_no}"
  shard_count      = 1
  retention_period = 24
  enforce_consumer_deletion = true //powoduje, usunięcie najpierw wszystkich zarejestrowanych consumerów Kinesis, zanim usunie sam stream. 

  shard_level_metrics = [
    "IncomingBytes",
    "OutgoingBytes",
    "IncomingRecords",
    "OutgoingRecords"
  ]

    tags = {
        Purpose = "UAM Cloud Data Processing"
        Environment = "DEV"
        Owner = var.student_full_name
    }
}