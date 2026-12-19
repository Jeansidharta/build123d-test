vim.opt.makeprg = "python ./main.py"

vim.api.nvim_create_user_command("Ocp", function ()
	vim.system({"ocp-viewer"})
end, {})