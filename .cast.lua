-- build.bresilla.com builds each v* release and pins it in the bresilla cache.
local cast = require("cast")

cast.trigger = { mode = "tag", branches = { "main" }, tags = { "v*" }, manual = true }
cast.cache = {
    default = "bresilla",
    pin = true,
    pin_name = "{name}-{system}",
    no_pin = { "default" },
}

cast.recipe { name = "release", attribute = "packages" }
