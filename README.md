# Dubbly

[Dubbly](https://dubbly.ai) dubs English podcasts into your language, with a separate natural voice for each speaker, the original timing, and subtitles in both languages. Languages: Simplified and Traditional Chinese, Japanese, Korean, Spanish, German, French, Italian, Russian and Arabic.

This repo holds the remote MCP server config and an agent skill. They let an AI agent find podcasts and episodes, see which languages an episode is already dubbed into (with links to listen on dubbly.ai), and read bilingual transcripts. **No API key or account is needed.**

## Remote MCP server

| | |
|---|---|
| URL | `https://dubbly.ai/api/mcp` |
| Transport | Streamable HTTP |
| Auth | None |
| Tools | `search_podcasts`, `list_episodes`, `get_episode`, `get_transcript`, `list_languages` |

Registry name: `ai.dubbly/dubbly` (see [`server.json`](server.json)).

### Claude Code

```bash
claude mcp add --transport http dubbly https://dubbly.ai/api/mcp
```

### Claude Desktop, Cursor, Windsurf, Cline and other clients

```json
{
  "mcpServers": {
    "dubbly": {
      "url": "https://dubbly.ai/api/mcp"
    }
  }
}
```

Clients that only speak stdio can use [`mcp-remote`](https://www.npmjs.com/package/mcp-remote):

```json
{
  "mcpServers": {
    "dubbly": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://dubbly.ai/api/mcp"]
    }
  }
}
```

### Tools

| Tool | Arguments | Returns |
|---|---|---|
| `search_podcasts` | `query` | Shows (`podcast_id`) and episodes (`episode_id`) with dubbly.ai links and the languages each episode is dubbed into |
| `list_episodes` | `podcast_id`, optional `query` (title words), `offset` | A show's episodes, newest first, 20 per page |
| `get_episode` | `episode_id` | Details, dubbed languages, and a dubbly.ai link to listen in each one |
| `get_transcript` | `episode_id`, optional `language`, `offset` | Timestamped transcript: original English and, where dubbed, the translation of each line; 120 lines per page |
| `list_languages` | none | Language codes: `zh`, `zh-Hant`, `ja`, `ko`, `de`, `fr`, `es`, `it`, `ru`, `ar` |

All tools are read-only. To dub an episode into a new language, open its dubbly.ai link: every episode has a free preview. Limit: 30 tool calls a minute per IP.

### Example prompts

- "Find the latest Lex Fridman episode and give me a link to listen to it in Japanese."
- "Is the Hard Fork episode about AI dating dubbed into Chinese? Show me the first few minutes of the transcript in both languages."
- "Summarize what the guest says about superintelligence, using the Spanish transcript."

## Agent skill

[`skills/dubbly`](skills/dubbly) is an [Agent Skill](https://agentskills.io) that does the same from the command line (curl and python3).

```bash
skills/dubbly/scripts/dubbly.sh search "Lex Fridman"
skills/dubbly/scripts/dubbly.sh episode a1434243584_f1291de0a0
skills/dubbly/scripts/dubbly.sh transcript a1434243584_f1291de0a0 zh
```

Copy `skills/dubbly` into your agent's skills folder (for Claude Code: `~/.claude/skills/dubbly`).

## License

[MIT](LICENSE)
