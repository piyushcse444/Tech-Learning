# Networking answer key
1. Name resolution, transport connection (or QUIC), TLS negotiation for HTTPS, then application request; caching/reuse can alter steps.
2. Routing selects path; NAT translates addressing; authorisation remains a policy question.
3. Forward proxy represents clients; reverse proxy fronts servers.
4. SNI lets server select matching hostname configuration before HTTP.
5. Certificate identity/trust/expiry, protocol compatibility and application errors can fail independently of connectivity.
6. It ends a TLS session; an onward encrypted hop requires a separate TLS session or another valid design.
