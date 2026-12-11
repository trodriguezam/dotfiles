package.path = package.path:gsub("%?", "lua/?") .. ";" .. package.path

require("actions")
require("keys")
require("resume")
