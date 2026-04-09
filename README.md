# devops-scripts

Bash and Python automation scripts for DevOps and SRE workflows.

## Scripts

### stack_health.sh
Checks the health of a Docker Compose stack (Nginx + PostgreSQL).
Verifies both containers are running and Nginx is responding on port 8080.
Prints timestamped [OK] / [WARN] status for each check.

Usage:
  bash stack_health.sh
