local function getenv(name, default)
  local value = os.getenv(name)
  if value == nil or value == "" then
    return default
  end
  return value
end

return {
  db = {
    host = getenv("DB_HOST"),
    port = tonumber(getenv("DB_PORT", "5432")),
    user = getenv("DB_USER"),
    password = getenv("DB_PASSWORD"),
    database = getenv("DB_NAME"),
    schema = getenv("DB_SCHEMA", "groupscholar_engagement_timeline"),
    sslmode = getenv("DB_SSLMODE", "disable")
  }
}
