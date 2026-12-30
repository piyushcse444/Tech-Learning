# Networking — N01 to N05
Purpose: understand and troubleshoot end-to-end flows, not become a dedicated router/switch engineer.
- N01: OSI/TCP-IP mental model, MAC/IP, CIDR, subnet masks, gateway, routing.
- N02: TCP handshake, UDP, ports, DNS record types/caching, HTTP methods/status, client-server flow.
- N03: NAT/SNAT/DNAT concepts, forward/reverse proxies, L4/L7 load balancing, health checks.
- N04: TLS, PKI, CA chain, public/private keys, session keys, hostname verification, SNI, TLS termination/re-encryption.
- N05: segmentation, stateful firewall principles, local diagnostics, latency/timeouts and failure isolation.
Learn principles before tools (NGINX is one practice implementation). Use fictional domains and loopback or isolated personal networks. Avoid testing real external systems.

## Defensive cybersecurity outcome
Add network segmentation, private access, DNS troubleshooting, packet inspection in owned lab networks, stateful ACL/firewall decisions, proxy/WAF distinctions, VPN and TLS trust. Validate both allowed and denied paths and explain evidence suitable for an incident or control review; avoid deep routing specialism unless role requirements justify it.
