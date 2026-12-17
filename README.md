# D10 Verifiable Alpha
**Autonomous Quantitative Research & Risk-Audit Agent on Nosana + Arweave**

Built for **Round 2 of the Decentralize AI Hackathon** (Nosana, Arweave, MEXC, HackerNoon).

## The Problem
Autonomous AI research agents in financial and crypto markets suffer from two structural failures:
1. **Centralized Compute Dependence:** Opaque API pricing, rate-limit throttling, and single-point-of-failure risk.
2. **Zero Verifiability:** Black-box signals and cherry-picked backtests that can be silently edited or deleted after a call fails.

## The Architecture
D10 Verifiable Alpha runs containerized, permissionless quantitative audits on **Nosana decentralized GPUs** and seals every input snapshot, model configuration, and final verdict permanently onto **Arweave**.

1. **Decentralized Compute (Nosana):** Burst inference and Monte Carlo risk simulations packaged in Docker and dispatched on-demand to RTX 4090/5090 workers using Nosana's **Simple** deployment strategy with strict container timeouts to eliminate idle burn.
2. **4-Phase Deterministic Audit Loop:**
   - **Phase 1 (The Anchor):** Live market and structural data ingestion.
   - **Phase 2 (The Red Team):** Adversarial audit testing liquidity, volatility, and physical/supply-chain constraints against narrative bias.
   - **Phase 3 (Quantitative Engine):** Statistical stress-testing and downside risk modeling.
   - **Phase 4 (The Verdict):** Structured JSON output (`BUY` / `HOLD` / `WATCHLIST` / `REJECT`) with explicit invalidation levels.
3. **Immutable Provenance (Arweave):** Cryptographic hashing and permanent on-chain storage of the full audit payload immediately upon job completion—making retroactive edits mathematically impossible.

## Compute & Hardware Specs
- **Models:** `DeepSeek-R1-Distill-Qwen-14B` / `Llama-3.1-8B-Instruct` (vLLM / Ollama) + Python Quantitative Engine
- **Target Hardware:** NVIDIA RTX 4090 (24 GB VRAM) / RTX 5090 (32 GB VRAM)
- **Deployment Strategy:** `Simple` | Replica Count: `1` | Strict Container Timeout: `30m`

## Round 2 Roadmap
- [x] Architecture & Nosana Compute Credit Claim Submitted
- [ ] Sprint 1: Container packaging, cold-start benchmarking on Nosana, Arweave signer integration
- [ ] Sprint 2: Live multi-asset quantitative sweeps & cost-per-audit telemetry
- [ ] Sprint 3: Public Arweave audit logs & HackerNoon technical build series

## License
MIT

