local get_state = ya.sync(function()
	local active = cx.active
	local cwd = tostring(active.current.cwd)
	local paths = {}

	for _, url in pairs(active.selected) do
		paths[#paths + 1] = tostring(url)
	end

	if #paths == 0 and active.current.hovered then
		paths[1] = tostring(active.current.hovered.url)
	end

	return cwd, paths
end)

local function to_relative(cwd, path)
	local prefix = cwd:sub(-1) == "/" and cwd or (cwd .. "/")
	if path:sub(1, #prefix) == prefix then
		return path:sub(#prefix + 1)
	end
	return path
end

local function has_supported_ext(name)
	local exts = {
		"%.zip$",
		"%.tar%.gz$",
		"%.tgz$",
		"%.tar%.xz$",
		"%.txz$",
		"%.tar%.zst$",
		"%.tar%.bz2$",
		"%.tbz2$",
		"%.tar$",
		"%.7z$",
	}
	for _, pat in ipairs(exts) do
		if name:match(pat) then
			return true
		end
	end
	return false
end

local function build_command(archive_name, items)
	if archive_name:match("%.zip$") then
		return "zip", { "-r", archive_name }, items
	elseif archive_name:match("%.tar%.gz$") or archive_name:match("%.tgz$") then
		return "tar", { "-czf", archive_name }, items
	elseif archive_name:match("%.tar%.xz$") or archive_name:match("%.txz$") then
		return "tar", { "-cJf", archive_name }, items
	elseif archive_name:match("%.tar%.zst$") then
		return "tar", { "--zstd", "-cf", archive_name }, items
	elseif archive_name:match("%.tar%.bz2$") or archive_name:match("%.tbz2$") then
		return "tar", { "-cjf", archive_name }, items
	elseif archive_name:match("%.tar$") then
		return "tar", { "-cf", archive_name }, items
	elseif archive_name:match("%.7z$") then
		return "7z", { "a", archive_name }, items
	end
	return nil
end

return {
	entry = function()
		local cwd, paths = get_state()
		if #paths == 0 then
			return ya.notify({
				title = "Compress",
				content = "No files selected or hovered",
				level = "warn",
				timeout = 3,
			})
		end

		local default_name = "archive.zip"
		if #paths == 1 then
			local single = paths[1]:gsub("/+$", ""):match("([^/]+)$") or "archive"
			default_name = single .. ".zip"
		end

		local archive_name, event = ya.input({
			title = string.format("Compress %d item(s):", #paths),
			value = default_name,
			pos = { "top-center", y = 3, w = 50 },
		})

		if event ~= 1 or not archive_name or archive_name == "" then
			return
		end

		if not has_supported_ext(archive_name) then
			archive_name = archive_name .. ".zip"
		end

		local items = {}
		for _, p in ipairs(paths) do
			items[#items + 1] = to_relative(cwd, p)
		end

		local bin, args, targets = build_command(archive_name, items)
		if not bin then
			return ya.notify({
				title = "Compress",
				content = "Unsupported archive format: " .. archive_name,
				level = "error",
				timeout = 4,
			})
		end

		local output, err = Command(bin):arg(args):arg(targets):cwd(cwd):output()
		if err or not output or not output.status.success then
			local msg = err and tostring(err) or (output and output.stderr ~= "" and output.stderr or "Unknown error")
			return ya.notify({
				title = "Compress failed",
				content = msg,
				level = "error",
				timeout = 5,
			})
		end

		ya.notify({
			title = "Compress",
			content = "Created " .. archive_name,
			level = "info",
			timeout = 3,
		})
	end,
}
