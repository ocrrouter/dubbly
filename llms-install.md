# Installing the Dubbly MCP server

Dubbly is a hosted remote MCP server. Nothing needs to be cloned, built or run locally, and no API key is needed.

1. Add this server to the MCP settings file (for Cline: `cline_mcp_settings.json`):

```json
{
  "mcpServers": {
    "dubbly": {
      "type": "streamableHttp",
      "url": "https://dubbly.ai/api/mcp",
      "disabled": false
    }
  }
}
```

2. Check the connection by calling the `list_languages` tool.
3. Try `search_podcasts` with a show name such as `Lex Fridman`, then `get_episode` with an `episode_id` from the result, and `get_transcript` with that `episode_id` and a language code such as `zh` or `ja`.
