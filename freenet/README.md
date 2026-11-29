# Freenet (Next-Gen Decentralized Web & Storage)

## Quick Access & UI

The local node exposes a web interface and gateway on port `7509`:

- **Dashboard:** [http://127.0.0.1:7509/](http://127.0.0.1:7509/)
  - Shows connected peers, network ring topology, contracts, and real-time bandwidth.
- **Browse Apps & Links:**
  - Visit [https://freenet.org/open](https://freenet.org/open) to browse decentralized web apps.
  - Or via CLI: `freenet open freenet://<contract-uri>`
  - Direct gateway URL format: `http://127.0.0.1:7509/v1/contract/web/<contract-id>/...`

---

## Management (Makefile & CLI)

Commands available via the local `Makefile`:

```bash
make status     # View systemd user service status & resource usage
make start      # Start local node
make stop       # Stop local node
make restart    # Restart local node
make disable    # Stop auto-start on boot/login
make enable     # Re-enable auto-start on boot/login
make logs       # Follow systemd logs in real time
```

---

## What is Freenet Used For?

This is the modern Rust-based rewrite of Freenet (formerly Locust / Freenet 202x). It is fundamentally a **cryptographically verifiable, serverless, peer-to-peer web and data store** based on state-machine contracts (WebAssembly).

### Key Use Cases

1. **Zero-Egress Distributed Data & Asset Hosting:**
   - Instead of hosting static files or apps on S3/Cloudflare/servers where you pay for bandwidth per download, data is seeded into the peer-to-peer network.
   - Popular content is cached across nodes closer to the requester, effectively crowd-sourcing distribution costs.

2. **DDoS-Proof / Slashdot-Proof Publishing:**
   - In traditional web hosting, a spike in traffic (or a DDoS attack) overwhelms the origin server.
   - On Freenet, **the more popular content is, the faster and more replicated it becomes**. Traffic spikes spread across the routing ring rather than hammering a single IP.

3. **Censorship-Resistant, Serverless Web Apps:**
   - Decentralized WebAssembly contracts run locally on client machines.
   - Websites, forums, messaging systems, blogs, or wikis run with **no central database or server** that can be taken down, seized, or blocked by ISP filters.

4. **Self-Sovereign Identity & Unstoppable Social Protocols:**
   - Identity and state transitions are signed and validated by peers according to contract rules, eliminating platform lock-in.

---

## Notes & History

- `2026-08-13`: User agent was missing in official install script (`install.sh`).
