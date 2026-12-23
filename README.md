# CloudOps360 Lab

A reproducible learning companion for Kubernetes, GitOps and site reliability engineering using Google Cloud's Online Boutique demonstration app.

This independent local lab is maintained by Durga Prasad PJ. The application itself is upstream work, not authored by CloudOps360. The aim is to teach operational reasoning through controlled experiments, reproducible checks, and honest reports.

## Architecture

```mermaid
flowchart LR
  A[Local client] --> B[Istio ingress]
  B --> C[Frontend]
  C --> D[Backend services]
  D --> E[Redis]
  F[GitHub Actions] --> G[GitOps configuration]
  G --> H[Argo CD]
  H --> C
  C --> I[Prometheus / Grafana]
  C --> J[Alloy / Loki]
```

The diagram describes the original single-node lab. This first public release is a starter and evidence guide; it does not install the full private GitOps stack.

## What you can reproduce

- [Local quickstart](docs/quickstart.md): Online Boutique on a dedicated Minikube profile using upstream v0.10.4.
- [Troubleshooting runbook](docs/troubleshooting.md): triage a failed storefront, endpoints, and dependency connectivity.
- [Local engineering evidence](docs/evidence.md): measured outcomes and limitations.

## Maintainer workflow

Contributions and bug reports are welcome. See [CONTRIBUTING](CONTRIBUTING.md) and [SECURITY](SECURITY.md). Public CI verifies documentation and shell syntax only; it does not deploy cloud resources or verify the full private cluster.

## Attribution

Based on the public [GoogleCloudPlatform/microservices-demo](https://github.com/GoogleCloudPlatform/microservices-demo) project, Apache-2.0. The quickstart retrieves its pinned manifest directly; the upstream source is not republished here. The new companion files are proposed for Apache-2.0 licensing, subject to the owner's approval.
