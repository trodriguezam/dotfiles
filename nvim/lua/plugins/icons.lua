-- mini.icons: file, extension and directory icons.
return {
  "echasnovski/mini.icons",
  lazy = false,
  config = function()
    require("mini.icons").setup()
    MiniIcons.mock_nvim_web_devicons()
  end,
}
