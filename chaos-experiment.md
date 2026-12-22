1. Steady State Hypothesis: Microservice returns HTTP 200 OK on port 8082.
2. Hypothesis: Service will automatically recover within 10 seconds of container crash without human intervention.
3. Method of Injection: SIGKILL process injection / docker kill.
4. Empirical Metrics: Recovery time (seconds) and RestartCount metric.
5. System Improvement: Configure restart policy unless-stopped in container parameters.
