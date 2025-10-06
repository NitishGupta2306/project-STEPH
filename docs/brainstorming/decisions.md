# Project S.T.E.P.H - Technical Decisions
**October 4, 2025**

## Quick Decision Summary

1. **Privacy:** Cloud-first with transparency, dual modes per feature
2. **Permissions:** Progressive (prompt as needed) with optional upfront wizard  
3. **Voice:** OpenAI Whisper API
4. **Pricing:** BYOK (cheap) + Full Service (premium) tiers
5. **Intent Routing:** Keyword match → LLM parse (hybrid, cost-effective)
6. **Confirmations:** Execute immediately + send ✓/✗ verification
7. **MVP Scope:** Mobile-only
8. **Mobile:** Flutter/Dart
9. **Backend:** Python FastAPI
10. **Hosting:** Existing Hostinger VPS, migrate to Docker

## Why These Decisions

**Flutter:** Superior UX/animations for daily-driver app, worth learning investment
**Python FastAPI:** Better AI/ML ecosystem for NLP, LLM integration  
**Docker migration:** Cleaner management, easier updates/rollback long-term
**Hybrid routing:** Saves API costs while maintaining accuracy
**Progressive permissions:** Respects both "configure all" and "just start" ADHD types

## Next: Setup & Development

See initial-todo-list-oct-4.md for implementation roadmap
