# BETWEEN TONES — Site

Multi-page static site for **BETWEEN TONES**, the four-volume music + film anthology by Nelson, Johnny, Igor, and Ary. Vol I (`Grandes Vidas: Nelson`) ships **Jun 15, 2026**.

Pages: `index.html` (home), `shop.html` (Drop I apparel + collectible), `archive.html` (video / music / photos hub). Shared stylesheet: `styles.css`.

## Stack

Vanilla HTML / CSS / JS — no build step. Google Fonts (Anton, Inter, JetBrains Mono). YouTube IFrame API for hero Film I trailer + the Volumes featured player. Spotify and Bandcamp embeds for Vol. 0.

## Local dev

Double-click `start-server.bat` (Windows) or run:

```bash
python -m http.server 8000
```

Open <http://localhost:8000>.

## Distribution

Primary revenue paths:

- **Bandcamp** — `betweentones.bandcamp.com` (Vol 0 live, Vol I pre-order pending)
- **YouTube** — `youtube.com/@BetweenTonesofficial` (videos + monetization)

Spotify (`open.spotify.com/artist/2rtlKoLtFW6RBILBWrjwpm`) and Apple Music exist via LANDR distribution but are de-prioritized in marketing copy due to low per-stream payout.

## Deploy

Hosted on Vercel — every push to `main` auto-deploys. Production domain: **`betweentones.com`** (registered at Namecheap, May 12 2026).

DNS setup at first deploy: in Vercel project → Settings → Domains, add `betweentones.com`. Vercel will offer:

- **Option A (recommended):** change Namecheap nameservers to `ns1.vercel-dns.com` / `ns2.vercel-dns.com`. Vercel handles all DNS + auto-provisions SSL.
- **Option B:** keep Namecheap nameservers, add `A` record `@ → 76.76.21.21` + `CNAME www → cname.vercel-dns.com`. Use if Namecheap is also serving email or other records you want to keep.

## Pending integrations

- Stripe products for Drop I shop section (currently "Notify Me" links to newsletter)
- Newsletter wired to ConvertKit/Mailchimp/Resend (currently fakes success)
- Replace YouTube `maxresdefault` thumbnail with a hosted hero poster image when available
- Replace Anton + CSS skew display font with exact Canva typeface once licensed
- Bandcamp pre-order page for Vol I before Jun 15 release
