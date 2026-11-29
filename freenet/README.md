# Freenet (Next-Gen Decentralized Web & Storage)

## Quick Access & UI

The local node exposes an HTTP gateway and live dashboard on port `7509`:

- **Dashboard:** [http://127.0.0.1:7509/](http://127.0.0.1:7509/)
  - Real-time peer connections, routing ring topology, contract states, and bandwidth charts.
- **Browse Decentralized Apps:**
  - Visit [https://freenet.org/open](https://freenet.org/open) for the official web directory.
  - Or run via CLI: `freenet open freenet://<contract-uri>`
  - Direct local URL format: `http://127.0.0.1:7509/v1/contract/web/<contract-id>/...`

---

## Service Management (Makefile)

Control the background daemon using the provided [Makefile](file:///home/cottrell/projects/notebooks/freenet/Makefile):

```bash
make status     # View systemd user service status & resource usage
make start      # Start local node daemon
make stop       # Stop local node daemon
make restart    # Restart local node daemon
make disable    # Stop auto-start on boot/login
make enable     # Re-enable auto-start on boot/login
make logs       # Follow systemd logs in real time
```

---

## Principle Use Cases & Reasons for Use

Freenet is a cryptographically verifiable, serverless, peer-to-peer web and data store built in Rust around WebAssembly (Wasm) state machines. Its primary strengths are:

### 1. Zero-Cost, High-Scale Asset & Software Distribution (No Egress Bills)
- **The Problem:** Hosting large software binaries, model weights (LLMs, diffusion checkpoints), datasets, game assets, or video on S3/CloudFront incurs steep egress charges ($0.05–$0.09/GB). A spike in downloads results in massive cloud bills.
- **The Freenet Solution:** You seed data once. As peers download chunks, they automatically cache and re-serve those chunks to others. The publisher's hosting and egress costs remain virtually zero, regardless of whether 10 people or 100,000 people download it.

### 2. DDoS & "Slashdot Effect" Immunity
- **The Problem:** When an announcement, blog post, or leaked document goes viral, traditional origin servers crash under load ("Slashdot effect") or become targets for layer-7 DDoS attacks.
- **The Freenet Solution:** In Freenet's small-world routing topology, **demand creates capacity**. When an item is requested frequently, nodes along the request paths cache it locally. The network absorbs the traffic surge cooperatively—there is no single origin server IP to overwhelm.

### 3. Truly "Serverless" Dynamic Web Apps Without Central Infrastructure
- **The Problem:** Most decentralized storage systems (like raw IPFS or Arweave) excel at static files, but struggle with interactive, mutable applications (forums, social feeds, micro-blogging, collaborative wikis) without falling back to a centralized server or database.
- **The Freenet Solution:** Freenet implements **Wasm Contracts (State Machines)**:
  - Application logic (e.g., verifying that a new post is signed by the author and conforms to schema) compiles into WebAssembly.
  - When users update state (e.g., posting a comment), peer nodes run the contract code locally to validate state transitions.
  - Applications run dynamically with collaborative real-time updates and **zero central backend servers or databases to pay for or maintain**.

### 4. Censorship Resistance & Permanent Publishing
- **The Problem:** Centralized platforms de-platform accounts, registrars seize domain names, and ISPs filter IP addresses.
- **The Freenet Solution:**
  - Content and contracts are addressed cryptographically (hashes) rather than by mutable DNS names or server IPs.
  - Verified mathematically across the distributed ring, making selective censorship, blocking, or takedown orders technically impossible.

### 5. Self-Sovereign Identity & Data Portability
- **The Problem:** Users do not own their identity, social graphs, or histories on centralized platforms (X/Twitter, Discord, Reddit).
- **The Freenet Solution:** Cryptographic keypairs represent user identities. Contract rules govern permissions and updates, eliminating platform lock-in and guaranteeing data portability across frontends.

---

## Comparison Summary: When to Choose Freenet

| Scenario | Why Choose Freenet? |
| :--- | :--- |
| **Distributing large files / datasets / models** | Eliminates cloud egress and CDN bandwidth bills. |
| **High-traffic or viral publishing** | Content gets faster and more resilient the more people view it. |
| **Decentralized social, chat, or wiki apps** | Dynamic state updates via Wasm without paying for backend servers. |
| **High-threat censorship environments** | Fully decentralized, no DNS or origin host to block or seize. |

---

## Notes & History

- `2026-08-13`: Fixed missing User-Agent in official upstream installation script (`install.sh`).
