# Free local quickstart

This is a fresh upstream application baseline, **not** a reproduction of all CloudOps360 lab measurements. Requires Docker, Minikube, kubectl, curl, and internet access for public images. AWS credentials and paid cloud resources are not needed.

Run in WSL with Docker available. Use a dedicated profile; never run these commands against a work or production cluster.

```bash
minikube start -p cloudops360-public --driver=docker
kubectl --context cloudops360-public create namespace boutique-public --dry-run=client -o yaml | kubectl --context cloudops360-public apply -f -
kubectl --context cloudops360-public -n boutique-public apply -f https://raw.githubusercontent.com/GoogleCloudPlatform/microservices-demo/5f4ccc7d1c4312c72e97cba777c4f6a586026e59/release/kubernetes-manifests.yaml
kubectl --context cloudops360-public -n boutique-public rollout status deployment/frontend --timeout=300s
kubectl --context cloudops360-public -n boutique-public get pods
```

In a separate terminal:

```bash
kubectl --context cloudops360-public -n boutique-public port-forward svc/frontend 18080:80
```

Then run `bash scripts/smoke-test.sh`. Expected: HTTP 200 and PASS. If port 18080 is already occupied, stop and resolve that conflict rather than connecting to an unrelated server.

**Cleanup:** stop your port-forward with Ctrl+C and run `minikube stop -p cloudops360-public` when finished. To delete the entire disposable profile, deliberately run `minikube delete -p cloudops360-public` only when you no longer need it.
