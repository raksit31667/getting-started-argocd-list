#!/bin/bash

set -uo pipefail

# Delete the Ingress/SVC
kubectl delete -n argocd applicationset game-2048
echo "Deleting ingress/svc for game-2048, takes a few minutes for Load Balancer to be deleted"
kubectl delete -n argocd svc argo-cd-argocd-server

terraform destroy -target="module.eks_blueprints_addons_test" -auto-approve
terraform destroy -target="module.eks_test" -auto-approve
terraform destroy -target="module.vpc_test" -auto-approve
terraform destroy -target="module.eks_blueprints_addons_devops" -auto-approve
terraform destroy -target="module.eks_devops" -auto-approve
terraform destroy -target="module.vpc_devops" -auto-approve
terraform destroy -auto-approve
