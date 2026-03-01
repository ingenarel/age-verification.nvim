print("As per the new glorious rules, we need to verify your age!")

local ans = tonumber(vim.fn.input("What is your age => "))

if ans and ans >= 18 then
	vim.system({ "xdg-open", "https://age-verification.ingenarel.dev" })
	print("\nplease wait till we can verify your age!\n")
	vim.system({ "sleep", "10" }):wait()
	vim.api.nvim_chan_send(
		2,
		"Sorry, our glorious glorious face recognition system couldn't detect what age you were\n"
	)
	os.exit(420)
else
	vim.api.nvim_chan_send(
		2,
		"Neovim can be used to read or write erotica, and we need to protecc them children and shit, so sorry you can't use neovim\n"
	)
	os.exit(69)
end
