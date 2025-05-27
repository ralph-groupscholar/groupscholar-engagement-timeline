local function validate_log(payload)
  local missing = {}
  if not payload.scholar_id or payload.scholar_id == "" then
    table.insert(missing, "scholar")
  end
  if not payload.event_type or payload.event_type == "" then
    table.insert(missing, "type")
  end
  if not payload.staff_owner or payload.staff_owner == "" then
    table.insert(missing, "staff")
  end

  if #missing > 0 then
    return false, "Missing required fields: " .. table.concat(missing, ", ")
  end

  return true
end

return {
  validate_log = validate_log
}
