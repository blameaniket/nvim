return {
    'goolord/alpha-nvim',
    config = function ()
        local alpha = require("alpha")
        local startify = require("alpha.themes.startify")

        -- Disable file icons in MRU lists
        startify.file_icons.enabled = false

        alpha.setup(startify.config)
    end
}
