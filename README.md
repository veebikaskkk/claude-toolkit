# claude-toolkit

Minu isiklik Claude Code'i tööriistakast. Paigaldus jätab selle igal pool välja lülitatuks. Sisse lülitub see ainult [agentuur](https://github.com/veebikaskkk/agentuur) kaustas, kus Claude otsustab ise, millist tööriista millal kasutada.

## Paigaldus (üks kord arvutis)

```bash
curl -fsSL https://raw.githubusercontent.com/veebikaskkk/claude-toolkit/main/install.sh | bash
```

või Claude Code'is: `/plugin marketplace add veebikaskkk/claude-toolkit`, seejärel `/plugin install toolkit@veebi` (ja teised).

## Mis sees on

| Plugin | Sisu | Püsikulu sessiooni kohta |
|---|---|---|
| `toolkit` | Router-skill (valib tööriista) ja `/toolkit` käsk | ~150 tokenit |
| `code-intel` | Serena (koodi navigeerimine) ja Context7 (värske dokumentatsioon) MCP | MCP-tööriistad laaditakse alles vajadusel |
| `video` | ElevenLabsi MCP ja `ai-video` skill (Remotion/ffmpeg/moviepy pipeline) | ~60 tokenit |
| `free-ai` | Gemini MCP: suure teksti lugemine tasuta kvoodiga | ~60 tokenit |
| `remotion` | Ametlikud Remotioni skillid | ~500 tokenit |
| `superpowers` | TDD, plaanimise, debugimise ja review skillid | ~850 tokenit + ~900 tokenit hook'i kaudu |

Skillid laaditakse täies mahus alles siis, kui neid on vaja. Pidevalt on kontekstis ainult kirjeldused.

## Võtmed (keskkonnamuutujad, mitte failidesse)

- `ELEVENLABS_API_KEY`: ElevenLabsi jaoks
- `GEMINI_API_KEY`: tasuta võti aadressilt aistudio.google.com (või `gemini` CLI Google'i sisselogimisega)

## Vajalikud programmid

`uv` (uvx), `node` (npx), `ffmpeg`, valikuliselt `npm i -g @google/gemini-cli`.

## Käsud

- `/toolkit`: näitab, mis on olemas ja mis puudu
- `/toolkit usage`: kulu ülevaade (ccusage)
- `/toolkit update`: uuendab tööriistakasti
- `/toolkit <ülesanne>`: alustab ülesannet toolkit-režiimis
