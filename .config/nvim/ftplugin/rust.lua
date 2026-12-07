local function on_save()
	vim.lsp.buf.format()
end

-- Format Rust files on save
vim.api.nvim_create_autocmd("BufWritePost", {
	pattern = "*.rs",
	callback = on_save,
})
