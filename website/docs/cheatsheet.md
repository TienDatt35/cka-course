---
id: cheatsheet
title: Cheat Sheet kubectl
sidebar_label: Cheat Sheet kubectl
---

# Cheat Sheet kubectl cho CKA

## Setup trong phòng thi

```bash
# Alias và autocomplete — làm ngay đầu giờ thi
alias k=kubectl
source <(kubectl completion bash)
complete -F __start_kubectl k
export do="--dry-run=client -o yaml"
export now="--force --grace-period=0"
```

## Tạo resource nhanh (imperative)

```bash
# Pod
k run nginx --image=nginx
k run nginx --image=nginx --dry-run=client -o yaml > pod.yaml

# Deployment
k create deployment myapp --image=nginx --replicas=3
k create deployment myapp --image=nginx $do > deploy.yaml

# Service
k expose deployment myapp --port=80 --target-port=8080
k expose pod nginx --port=80 --type=NodePort

# ConfigMap
k create configmap myconfig --from-literal=key=value
k create configmap myconfig --from-file=config.txt

# Secret
k create secret generic mysecret --from-literal=password=1234
k create secret tls mytls --cert=tls.crt --key=tls.key

# ServiceAccount
k create serviceaccount mysa

# RBAC
k create role myrole --verb=get,list --resource=pods
k create rolebinding myrb --role=myrole --user=myuser
k create clusterrole mycr --verb=get,list --resource=pods
k create clusterrolebinding mycrb --clusterrole=mycr --user=myuser

# HPA
k autoscale deployment myapp --cpu-percent=50 --min=2 --max=10
```

## Xem và debug

```bash
# Xem resource
k get pods -A                        # tất cả namespace
k get pods -o wide                   # thêm node, IP
k get pods --show-labels
k get all -n myns                    # tất cả resource trong namespace

# Describe
k describe pod mypod
k describe node mynode

# Logs
k logs mypod
k logs mypod -c mycontainer          # multi-container
k logs mypod --previous              # container đã crash
k logs mypod --since=1h

# Exec vào container
k exec -it mypod -- bash
k exec -it mypod -c mycontainer -- sh

# Top
k top nodes
k top pods
k top pods --sort-by=cpu
```

## Edit và patch

```bash
# Edit trực tiếp
k edit deployment myapp

# Scale
k scale deployment myapp --replicas=5

# Set image
k set image deployment/myapp nginx=nginx:1.25

# Patch
k patch deployment myapp -p '{"spec":{"replicas":3}}'

# Label
k label pod mypod env=prod
k label node mynode disk=ssd
```

## Rollout

```bash
k rollout status deployment myapp
k rollout history deployment myapp
k rollout undo deployment myapp
k rollout undo deployment myapp --to-revision=2
k rollout restart deployment myapp
```

## Namespace

```bash
k create namespace myns
k get all -n myns
k config set-context --current --namespace=myns   # đổi default namespace
```

## etcd backup & restore

```bash
# Backup
ETCDCTL_API=3 etcdctl snapshot save /tmp/etcd-backup.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key

# Verify
ETCDCTL_API=3 etcdctl snapshot status /tmp/etcd-backup.db

# Restore
ETCDCTL_API=3 etcdctl snapshot restore /tmp/etcd-backup.db \
  --data-dir=/var/lib/etcd-restore
```

## kubeadm upgrade

```bash
# Control plane
kubeadm upgrade plan
kubeadm upgrade apply v1.30.0

# Worker node
kubectl drain mynode --ignore-daemonsets --delete-emptydir-data
# (trên node) apt upgrade kubeadm kubelet kubectl
kubeadm upgrade node
systemctl restart kubelet
kubectl uncordon mynode
```

## Troubleshooting

```bash
# Node không ready
k describe node mynode
systemctl status kubelet
journalctl -u kubelet -f

# Pod lỗi
k describe pod mypod        # xem Events
k logs mypod --previous     # log container đã crash

# Service không reach được
k get endpoints myservice   # xem có endpoint không
k exec -it debug -- curl http://myservice:80

# Verify RBAC
k auth can-i get pods --as=myuser
k auth can-i get pods --as=system:serviceaccount:myns:mysa
```