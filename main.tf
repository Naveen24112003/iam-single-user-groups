# 1. Create IAM User - Alice

resource "aws_iam_user" "alice" {
  name = var.iam_username
  tags = {
    ManagedBy = "Terraform"
  }
}

# 2. Create IAM Group - Developers

resource "aws_iam_group" "developers" {
  name = var.group_name
}

# 3. Attach ReadOnlyAccess Policy to Developers Group

resource "aws_iam_group_policy_attachment" "developers_policy" {
  for_each   = toset(var.group_policy_arn)
  group      = aws_iam_group.developers.name
  policy_arn = each.value
}

# 4. Add Alice to Developers Group

resource "aws_iam_user_group_membership" "alice_membership" {
  user = aws_iam_user.alice.name
  groups = [
    aws_iam_group.developers.name
  ]
}

# 5. Generate AWS Console Login Password

resource "aws_iam_user_login_profile" "alice_login" {
  user                    = aws_iam_user.alice.name
  password_length         = 16
  password_reset_required = true
  lifecycle {
    ignore_changes = [password_reset_required, password_length]
  }
}

# 6. Allow Alice to Change Her Own Password

resource "aws_iam_group_policy_attachment" "developers_password_change" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
}
