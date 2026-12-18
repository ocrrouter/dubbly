---
name: dubbly
description: Find English podcasts and episodes, see which languages an episode is dubbed into (Chinese, Japanese, Korean, Spanish, German, French, Italian, Russian, Arabic) with links to listen on dubbly.ai, and read bilingual transcripts. Use when the user wants to listen to or understand an English podcast in another language, or asks for a podcast episode's transcript or translation.
---

# Podcasts in your language with Dubbly

[Dubbly](https://dubbly.ai) dubs English podcasts into other languages, with a separate voice for each speaker and subtitles in both languages. Run `scripts/dubbly.sh` to search shows, check an episode's dubs and read its transcript. No API key is needed.

## Usage

```bash
scripts/dubbly.sh search "Lex Fridman"                       # shows (podcast_id) and episodes (episode_id)
scripts/dubbly.sh episodes a1434243584                       # a show's episodes, newest first
scripts/dubbly.sh episodes a1434243584 "superintelligence"   # only titles with these words
scripts/dubbly.sh episode a1434243584_f1291de0a0             # dubbed languages and listen links
scripts/dubbly.sh transcript a1434243584_f1291de0a0 zh       # English + Chinese, with timestamps
scripts/dubbly.sh transcript a1434243584_f1291de0a0 zh --offset 120   # next page
scripts/dubbly.sh languages                                  # language codes
```

- Language codes: `zh` (Simplified Chinese), `zh-Hant` (Traditional Chinese), `ja`, `ko`, `de`, `fr`, `es`, `it`, `ru`, `ar`.
- Transcripts come 120 lines per page; the output says the next `--offset`. Lines after the translated part are English only.
- To hear an episode in a language it is not dubbed into yet, give the user the episode's dubbly.ai link: they can dub it there (every episode has a free preview).
- At most 30 calls a minute.

The same tools are available as a remote MCP server at `https://dubbly.ai/api/mcp` (see the repository README).
