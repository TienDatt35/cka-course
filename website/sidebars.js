/** @type {import('@docusaurus/plugin-content-docs').SidebarsConfig} */
const sidebars = {
    courseSidebar: [
      {
        type: 'doc',
        id: 'intro',
        label: 'Giới thiệu khoá học',
      },
      {
        type: 'category',
        label: 'Prerequisites',
        collapsed: false,
        items: [
          '00-prerequisites/linux-basics',
          '00-prerequisites/docker-basics',
          '00-prerequisites/yaml-basics',
        ],
      },
      {
        type: 'category',
        label: '01 — Cluster Architecture (25%)',
        collapsed: false,
        items: [
          '01-architecture/overview',
          '01-architecture/components',
          '01-architecture/kubeadm-install',
          '01-architecture/cluster-upgrade',
          '01-architecture/etcd-backup-restore',
          '01-architecture/rbac',
          '01-architecture/crd-operators',
          '01-architecture/helm-kustomize',
          '01-architecture/lab',
        ],
      },
      {
        type: 'category',
        label: '02 — Workloads & Scheduling (15%)',
        items: [
          '02-workloads/pod-lifecycle',
          '02-workloads/deployments',
          '02-workloads/configmap-secret',
          '02-workloads/resource-limits',
          '02-workloads/hpa',
          '02-workloads/scheduling',
          '02-workloads/daemonset-statefulset',
          '02-workloads/lab',
        ],
      },
      {
        type: 'category',
        label: '03 — Services & Networking (20%)',
        items: [
          '03-networking/services',
          '03-networking/ingress-gateway',
          '03-networking/network-policy',
          '03-networking/dns',
          '03-networking/lab',
        ],
      },
      {
        type: 'category',
        label: '04 — Storage (10%)',
        items: [
          '04-storage/volumes',
          '04-storage/pv-pvc',
          '04-storage/storage-class',
          '04-storage/lab',
        ],
      },
      {
        type: 'category',
        label: '05 — Troubleshooting (30%)',
        items: [
          '05-troubleshooting/troubleshoot-pods',
          '05-troubleshooting/troubleshoot-cluster',
          '05-troubleshooting/troubleshoot-networking',
          '05-troubleshooting/monitoring-logging',
          '05-troubleshooting/lab',
        ],
      },
      {
        type: 'category',
        label: 'Mock Exams',
        items: [
          'mock-exams/exam-01',
          'mock-exams/exam-02',
        ],
      },
      {
        type: 'doc',
        id: 'cheatsheet',
        label: 'Cheat Sheet kubectl',
      },
    ],
  };
  
  module.exports = sidebars;