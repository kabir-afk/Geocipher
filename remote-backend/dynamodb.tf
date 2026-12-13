resource "aws_dynamodb_table" "state_locking" {
  name = "StateLockingTable"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockId"

  attribute {
    name = "LockId"
    type = "S"
  }

  tags = {
    Name        = "StateLockingTable"
  }
}
