local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace" .. project_name

return {
    cmd = {
        vim.fn.exepath("jdtls"),
        "-data",
        workspace_dir,
    },
    root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" },
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    settings = {
        java = {
            format = {
                enabled = true,
                settings = {
                    profile = "GoogleStyle",
                },
            },
        },
    },
}
