# Molecule: IAM Group with Membership and Policy Attachment
module "group" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-group-aws.git?ref=v1.1.0"

  context = module.this.context
  path    = var.group_path
}

module "membership" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-group-membership-aws.git?ref=v1.1.0"

  context    = module.this.context
  group_name = module.group.group_name
  user_names = var.user_names

  depends_on = [module.group]
}

module "policy_attachment" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-group-policy-attachment-aws.git?ref=v1.1.0"

  for_each = toset(var.policy_arns)

  context    = module.this.context
  group_name = module.group.group_name
  policy_arn = each.value

  depends_on = [module.group]
}
