# Storefront troubleshooting

First determine whether the failing path is the local port-forward, service routing, Pod readiness, or a dependency. Keep this procedure scoped to the disposable public profile.

```bash
kubectl --context cloudops360-public -n boutique-public get pods
kubectl --context cloudops360-public -n boutique-public get svc frontend
kubectl --context cloudops360-public -n boutique-public get endpointslices -l kubernetes.io/service-name=frontend
kubectl --context cloudops360-public -n boutique-public logs deployment/frontend --tail=50
```

- No ready endpoint: inspect deployment selectors and Pod readiness; fix the source of the mismatch, not an arbitrary Pod.
- Endpoints exist but localhost fails: confirm the port-forward is running and targets the right service.
- HTTP 500 despite healthy frontend probes: check the failing dependency path and relevant logs before making changes. A healthy readiness probe is not proof that every customer request succeeds.
- Re-run the exact same HTTP smoke check after recovery. Record timestamps and observed error counts; do not claim zero downtime from a recovered response.

Use synthetic input in the demo. Do not publish raw logs, credentials, customer data, identifiers, or private account details.
