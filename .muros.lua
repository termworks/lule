-- build.bresilla.com builds each v* release and pins it in the bresilla cache.
local muros = require("muros")

muros.trigger = { mode = "tag", branches = { "main" }, tags = { "v*" }, manual = true }
muros.cache = {
    default = "bresilla",
    pin = true,
    pin_name = "{name}-{system}",
    no_pin = { "default" },
}

muros.recipe { name = "release", attribute = "packages" }
