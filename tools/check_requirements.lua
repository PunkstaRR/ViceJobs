-- Every test named in docs/REQUIREMENTS.md must exist in tests/test_vicelyfe.lua.
local function read(p) local f = assert(io.open(p, "rb")) local s = f:read("a") f:close() return s end
local tests = read("tests/test_vicelyfe.lua")
local doc = read("docs/REQUIREMENTS.md")
local bad, n = 0, 0
for line in doc:gmatch("[^\n]+") do
  local num, name = line:match("^| (%d+%a*) |.-| ([^|]+) |$")
  if num then
    n = n + 1
    name = name:gsub("%s*%(.-%)%s*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if not tests:find('test("' .. name, 1, true) then
      bad = bad + 1
      print("MISSING test for requirement " .. num .. ": " .. name)
    end
  end
end
print(bad == 0 and ("OK: " .. n .. " requirements, every test exists") or ("FAIL: " .. bad .. " of " .. n))
os.exit(bad == 0 and 0 or 1)
