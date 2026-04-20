## Assumptions
**Installed**: docker, kind, ctlptl, kubectl, helm

**Free ports**: 5050 (ctlptl-registry), 5500 (Helm repo), 30080 (HTTP), 30888 (Traefik dashboard), 30443 (HTTPS)

**Hosts**: add `127.0.0.1  dashboard.local` to `/etc/hosts`

## Create cluster (1st time)
`PULL_IMAGES=1 ./create-cluster.sh`

## Create cluster (2nd+ time)
`./create-cluster.sh`

## Delete cluster 
`./delete-cluster.sh`

## Pull images on demand
`./pull-images.sh`

## Add/remove Helm repo (e.g., for helm upgrade)
`add-helm-repo.sh` or `remove-helm-repo.sh`

## Dashboard URLS
`http://localhost:30888` - Traefik dashboard

`http://localhost:30080/headlamp/` - Headlamp

`https://dashboard.local:30443` - Kubernetes Dashboard

## Look up dashboard token
`cat token.txt`

## Guides
[kind: Extra Port Mapping](https://kind.sigs.k8s.io/docs/user/configuration/#extra-port-mappings)

[Traefik: IngressRoute](https://doc.traefik.io/traefik/reference/routing-configuration/kubernetes/crd/http/ingressroute/)

[Deploy and Access the Kubernetes Dashboard](https://kubernetes.io/docs/tasks/access-application-cluster/web-ui-dashboard/)

[Headlamp in-cluster installation](https://headlamp.dev/docs/latest/installation/in-cluster/)
