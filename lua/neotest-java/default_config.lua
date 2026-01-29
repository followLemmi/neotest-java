local Path = require("neotest-java.model.path")

local DEFAULT_VERSION = "6.0.2"
local JUNIT_JAR_FILE_NAME = "junit-platform-console-standalone-" .. DEFAULT_VERSION .. ".jar"
local DEFAULT_JUNIT_JAR_PATH = Path(vim.fn.stdpath("data")):append("neotest-java"):append(JUNIT_JAR_FILE_NAME)

--- @class neotest-java.JunitVersion
--- @field version string
--- @field sha256 string

---@class neotest-java.ConfigOpts
---@field default_junit_jar_filepath neotest-java.Path
---@field junit_jar neotest-java.Path
---@field jvm_args string[]
---@field incremental_build boolean
---@field default_junit_jar_version neotest-java.JunitVersion
---@field test_classname_patterns string[] | nil

---@type neotest-java.ConfigOpts
local default_config = {
	default_junit_jar_filepath = DEFAULT_JUNIT_JAR_PATH,
	junit_jar = DEFAULT_JUNIT_JAR_PATH,
	jvm_args = {},
	incremental_build = true,
	default_junit_jar_version = {
		version = DEFAULT_VERSION,
		sha256 = "e4689bae97d9282b044871edf9d7f0b28466bac95048a85bf75e3c65430bcd50",
	},
	test_classname_patterns = {
		"^.*Tests?$",
		"^.*IT$",
		"^.*Spec$",
	},
}

return default_config
