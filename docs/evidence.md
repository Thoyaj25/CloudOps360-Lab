# Local engineering evidence

Reported controlled CloudOps360 lab results, December 2026. These are historical observations from the private local lab, not CI results for this public companion or a claim of production performance.

| Scenario | Observed result | Limit |
|---|---|---|
| End-to-end regression | 20/20 HTTP 200 samples | Sampled checks only |
| Frontend pod replacement | 14.427 seconds; 120/120 HTTP 200 samples | One node; not node-level HA |
| Autoscale | 1 to 3 replicas; 3,645 requests, zero Locust failures | Local ingress connectivity interrupted in observation window |
| GitOps drift correction | 3.683 seconds | Observed local interval; not a guarantee |
| Synthetic log sanitization | 5/5 checks passed | Historical log deletion remains unverified |
| Workload certificate recovery | Fresh issuance after restart | Uninterrupted automatic renewal unverified |

The full lab was single-node, with ephemeral Redis and Prometheus storage. It did not prove backup restoration, external notification delivery, long-term reliability, or production readiness. No AWS deployment is claimed.

See the [troubleshooting guide](troubleshooting.md) for the first public reproducible scenario.
