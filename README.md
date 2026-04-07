# CKA Course — Khoá học CKA tiếng Việt

Khoá học Certified Kubernetes Administrator (CKA) bằng tiếng Việt, bám sát curriculum chính thức của CNCF.

## Cấu trúc repo

```
cka-course/
├── .devcontainer/      # Cấu hình GitHub Codespaces
├── .github/workflows/  # Auto deploy GitHub Pages
├── website/            # Docusaurus — nội dung khoá học
│   └── docs/           # Bài học .mdx
├── labs/               # Lab files thực hành
│   ├── */verify.sh     # Script chấm điểm tự động
│   ├── */solution.md   # Đáp án
│   └── */manifests/    # YAML mẫu
└── scripts/            # Tools tự động hoá
    ├── curriculum.json
    └── generate-lesson.py
```

## Làm lab như học viên

1. Bấm **Code → Open in Codespaces**
2. Chờ setup (~3 phút lần đầu)
3. Setup môi trường bài lab:
   ```bash
   kubectl apply -f labs/02-workloads/manifests/hpa-lab-setup.yaml
   ```
4. Làm bài theo đề trên website
5. Chấm điểm:
   ```bash
   bash labs/02-workloads/verify-hpa.sh
   ```

## Phát triển nội dung

```bash
# Preview website local
cd website && npm start

# Generate bài học tự động
cd scripts && python3 generate-lesson.py --id 01-04
```