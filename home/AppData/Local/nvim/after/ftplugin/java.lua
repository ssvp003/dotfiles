local base_config = vim.lsp.config.jdtls
if base_config then
  -- 元の設定を壊さないようにコピーを作成
  local config = vim.deepcopy(base_config)

  -- プロジェクトごとのワークスペース保存先を作成
  local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
  local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

  -- nvim-jdtls が要求する「テーブル形式」で cmd を上書き
  config.cmd = {
    "jdtls",
    "-data",
    workspace_dir,
  }

  -- root_dir が未設定の場合のフォールバック（必要に応じて）
  config.root_dir = config.root_dir
    or vim.fs.root(0, { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" })

  require("jdtls").start_or_attach(config)
end

vim.opt_local.expandtab = true
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

