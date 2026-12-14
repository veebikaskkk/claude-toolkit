---
name: ariregister
description: Looks up Estonian companies in the e-Business Register (äriregister): registry code, legal name, status, address, legal form. Use when an Estonian company, a registry code (registrikood) or a client's or competitor's details come up, or before writing an offer, contract or invoice to an Estonian company.
---

# Äriregister lookup

Quick lookup (public, no key, returns JSON):

```bash
curl -s "https://ariregister.rik.ee/est/api/autocomplete?q=<name or registry code>" | python3 -c "import sys,json; [print(c['reg_code'], c['name'], c['status'], c['legal_address'], c['url'], sep=' | ') for c in json.load(sys.stdin)['data'][:5]]"
```

- `status`: R = registered (active); L = being liquidated; K = deleted. Mention it if not R.
- Use the `url` for the full card (board members, owners, annual reports) and give it to the user as the source.
- Bulk or analysis work (many companies, statistics): download the official open data from https://avaandmed.ariregister.rik.ee/et/avaandmete-allalaadimine (the `*.json.zip` files are large: download once into the project, never into context).

Rules:
- Never invent registry codes, VAT numbers or addresses. If the lookup fails, say so and leave a placeholder.
- In documents, write the legal name exactly as registered, followed by the registry code.
