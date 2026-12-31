terraform {
  required_version = "~> 1.14"
  required_providers {
    opsy = {
      source  = "TechXploreLabs/opsy"
      version = "2.0.3"
    }
  }
}

provider "opsy" {
  local {
    folder_path = "${path.module}/stacks"
  }
}

resource "opsy_seristack" "lesson" {
  for_each = toset([for n in (var.lessons == null ? range(1, 2) : tolist(var.lessons)) : "lesson${n}" ])
  type     = each.key # one file per lesson in stacks/

  vars = merge(
    {
      shots       = tostring(var.shots)
      seed        = tostring(var.seed)
      results_dir = var.results_dir == null ? "${path.module}/results" : var.results_dir
      code_hash   = filesha256("${path.module}/stacks/${each.key}.yaml") # re-run on edits
    },
    lookup(var.lesson_inputs, each.key, {})
  )
}

output "results" {
  value = { for k, r in opsy_seristack.lesson : k => jsondecode(r.output.result_json) }
}
