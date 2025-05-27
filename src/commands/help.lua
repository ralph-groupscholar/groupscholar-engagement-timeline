local function run()
  print([[Group Scholar Engagement Timeline

Usage:
  gs-engagement <command> [options]

Commands:
  log       Log a new engagement event
  list      List recent engagement events
  summary   Summarize engagement activity
  help      Show this help

Log options:
  --scholar       Scholar identifier (required)
  --type          Event type (required)
  --note          Notes for the engagement
  --source        Source channel (email, sms, call, etc.)
  --staff         Staff owner (required)
  --occurred-at   ISO timestamp (defaults to now UTC)

List options:
  --scholar        Filter by scholar id
  --limit          Number of rows (default 20, max 200)

Summary options:
  --days           Rolling window in days (default 30)
]])
end

return run
