package.path = package.path .. ";./src/?.lua"

local validation = require("validation")

local function assert_true(value, message)
  if not value then
    error(message or "Assertion failed")
  end
end

local function assert_false(value, message)
  if value then
    error(message or "Assertion failed")
  end
end

local ok = validation.validate_log({
  scholar_id = "scholar-1001",
  event_type = "check_in",
  staff_owner = "alyssa"
})
assert_true(ok, "Expected valid payload")

local ok_missing = validation.validate_log({
  scholar_id = "",
  event_type = "",
  staff_owner = ""
})
assert_false(ok_missing, "Expected missing fields to fail")

print("All validation tests passed.")
