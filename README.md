# songkim-cicd-helm

Helm chart that installs **songkim-cicd** (git + CI + OCI registry + CD in one binary) on the cluster it will deploy to.

```sh
helm install cicd . -n cicd --create-namespace \
  --set image.repository=<registry>/songkim-cicd \
  --set token=$(openssl rand -hex 24)

kubectl -n cicd port-forward svc/cicd 8080:8080        # http://localhost:8080
kubectl -n cicd exec cicd-0 -- cat /data/initial-admin-password
```

| value | default | |
|---|---|---|
| `image.repository` / `image.tag` | `docker.io/kimc1992/songkim-cicd` / appVersion (`0.1.0`) | where you pushed the image |
| `token` or `existingSecret` | — | login token for scripts and the cluster (required) |
| `service.clusterIP` | `10.43.0.50` | fixed, inside your service CIDR; nodes pull images from it |
| `service.nodePort` | empty | set (30000-32767) to also open it on every node |
| `networkPolicy.nodeCIDR` | `192.168.0.0/16` | your node network; must not cover the pod CIDR |
| `rbac.clusterAdmin` | `true` | cicd applies whatever the kustomize repos say |
| `persistence.size` | `20Gi` | git repos, registry blobs, SQLite |

Nodes must allow plain-HTTP pulls from `http://<clusterIP>:8080` (containerd `hosts.toml` or k3s `registries.yaml`).
Same install as plain manifests: `songkim-cicd-kustomize`.
