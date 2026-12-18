environment = "prod"
region      = "ap-southeast-1"

# Decommission (2026-12-18): the ALB is deleted and the record goes with the stack.
alb_ready = false
cutover   = false

# Off so the decommission destroy can delete the cluster.
cluster_deletion_protection = false

# Break-glass only: true opens the public EKS endpoint to admin_cidrs (account.auto.tfvars).
# Admins use scripts/eks-tunnel.sh.
public_endpoint = false

node_release_version = "1.36.5-20261019"

# Argo CD through Cloudflare Access and a Tunnel (ADR 0009). Turn on only after the
# Zero Trust organization exists and the Cloudflare token has the account permissions
# (modules/admin_access/README.md). The email list is in account.auto.tfvars and a secret.
admin_access_enabled = false
# access_team_name   = "<team>"

# Scheduled night shutdown of the node group (ADR 0011). Creating it does not start it: the
# SSM parameter /portfolio/prod/night-shutdown-enabled holds "false" until it is set by hand
# (modules/night_scheduler/README.md). The site returns 503 for the whole window, which runs
# from Saturday 22:00 to Monday 08:00 because of the off day.
night_shutdown_enabled  = false
night_shutdown_start    = "22:00"
night_shutdown_end      = "08:00"
night_shutdown_off_days = ["Sun"]
