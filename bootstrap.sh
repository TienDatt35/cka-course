#!/bin/bash
# bootstrap.sh
# Chạy 1 lần để setup toàn bộ cấu trúc repo
# Cách dùng: bash bootstrap.sh YOUR_GITHUB_USERNAME

set -e

GITHUB_USERNAME=${1:-"YOUR_GITHUB_USERNAME"}

echo "==================================================="
echo "  CKA Course Bootstrap"
echo "  GitHub username: $GITHUB_USERNAME"
echo "==================================================="
echo ""

# ── 1. Tạo cấu trúc thư mục ─────────────────────────────
echo "[1/6] Tạo cấu trúc thư mục..."
mkdir -p .github/workflows
mkdir -p .devcontainer
mkdir -p website/src/css
mkdir -p website/docs/00-prerequisites
mkdir -p website/docs/01-architecture
mkdir -p website/docs/02-workloads
mkdir -p website/docs/03-networking
mkdir -p website/docs/04-storage
mkdir -p website/docs/05-troubleshooting
mkdir -p website/docs/mock-exams
mkdir -p website/static/img
mkdir -p labs/00-prerequisites
mkdir -p labs/01-architecture/manifests
mkdir -p labs/02-workloads/manifests
mkdir -p labs/03-networking/manifests
mkdir -p labs/04-storage/manifests
mkdir -p labs/05-troubleshooting/manifests
mkdir -p labs/mock-exams
mkdir -p scripts

# ── 2. Thay username trong config ───────────────────────
echo "[2/6] Cập nhật GitHub username trong config..."
sed -i "s/YOUR_GITHUB_USERNAME/$GITHUB_USERNAME/g" website/docusaurus.config.js 2>/dev/null || true

# ── 3. Tạo placeholder cho các bài chưa viết ────────────
echo "[3/6] Tạo placeholder files..."

MODULES=(
  "00-prerequisites/linux-basics"
  "00-prerequisites/docker-basics"
  "00-prerequisites/yaml-basics"
  "01-architecture/overview"
  "01-architecture/components"
  "01-architecture/kubeadm-install"
  "01-architecture/cluster-upgrade"
  "01-architecture/etcd-backup-restore"
  "01-architecture/rbac"
  "01-architecture/crd-operators"
  "01-architecture/helm-kustomize"
  "01-architecture/lab"
  "02-workloads/pod-lifecycle"
  "02-workloads/deployments"
  "02-workloads/configmap-secret"
  "02-workloads/resource-limits"
  "02-workloads/scheduling"
  "02-workloads/daemonset-statefulset"
  "02-workloads/lab"
  "03-networking/services"
  "03-networking/ingress-gateway"
  "03-networking/network-policy"
  "03-networking/dns"
  "03-networking/lab"
  "04-storage/volumes"
  "04-storage/pv-pvc"
  "04-storage/storage-class"
  "04-storage/lab"
  "05-troubleshooting/troubleshoot-pods"
  "05-troubleshooting/troubleshoot-cluster"
  "05-troubleshooting/troubleshoot-networking"
  "05-troubleshooting/monitoring-logging"
  "05-troubleshooting/lab"
  "mock-exams/exam-01"
  "mock-exams/exam-02"
)

for module in "${MODULES[@]}"; do
  filepath="website/docs/${module}.md"
  if [[ ! -f "$filepath" ]]; then
    title=$(basename "$module" | sed 's/-/ /g' | sed 's/\b\w/\u&/g')
    cat > "$filepath" << EOF
---
title: $title
---

# $title

:::caution Đang cập nhật
Bài này đang được chuẩn bị. Vui lòng quay lại sau.
:::
EOF
  fi
done

# ── 4. Tạo logo placeholder ──────────────────────────────
echo "[4/6] Tạo static assets..."
cat > website/static/img/logo.svg << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">
  <circle cx="50" cy="50" r="45" fill="#326ce5"/>
  <text x="50" y="58" font-size="32" text-anchor="middle" fill="white" font-family="monospace" font-weight="bold">K8s</text>
</svg>
EOF

cat > website/static/img/favicon.ico << 'EOF'
EOF

# ── 5. Cài Docusaurus dependencies ───────────────────────
echo "[5/6] Cài npm dependencies (lần đầu có thể mất 1-2 phút)..."
cd website
npm install --silent
cd ..

# ── 6. Test build thử ───────────────────────────────────
echo "[6/6] Build thử Docusaurus..."
cd website
npm run build 2>&1 | tail -5
cd ..

echo ""
echo "==================================================="
echo "  DONE! Các bước tiếp theo:"
echo ""
echo "  1. Preview local:"
echo "     cd website && npm start"
echo ""
echo "  2. Push lên GitHub:"
echo "     git add . && git commit -m 'init: setup docusaurus' && git push"
echo ""
echo "  3. Bật GitHub Pages:"
echo "     GitHub repo → Settings → Pages → Source: gh-pages branch"
echo ""
echo "  4. Website sẽ có tại:"
echo "     https://$GITHUB_USERNAME.github.io/cka-course/"
echo "==================================================="