# Connectors

## How tool references work
Plugin files use `~~category` as a placeholder for whatever tool the user connects in that category.

## Connectors for this plugin

| Category | Placeholder | Included servers | Other options |
|----------|-------------|-----------------|---------------|
| Domain Check | `~~domain` | GoDaddy | Namecheap, WHOIS API |
| Web Search | `~~search` | Tavily | Brave Search, WebSearch (built-in) |
| SEO Analytics | `~~seo` | Ahrefs | Similarweb, Semrush |

## Fallback behavior
- If `~~domain` is not connected: use built-in Python WHOIS script (`scripts/check_domain.py`)
- If `~~search` is not connected: use built-in WebSearch tool
- If `~~seo` is not connected: skip SEO analysis, note in report that SEO data is unavailable
