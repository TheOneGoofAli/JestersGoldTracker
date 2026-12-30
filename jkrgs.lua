jkrgs = jkrgs or SMODS.current_mod or {}

jkrgs.count = { min = 0, max = 150, current = 0 }

function jkrgs.update()
	jkrgs.count = jkrgs.count or {}
	jkrgs.count.min = 0
	jkrgs.count.current = 0
	local jkrs = 0
	local cur = 0
	for k, v in pairs(G.P_CENTERS) do
		if v.set == 'Joker' then jkrs = jkrs + 1 end
		if get_joker_win_sticker(v, true) >= 8 then cur = cur + 1 end
	end
	jkrgs.count.current = math.max(cur, jkrgs.count.min)
	jkrgs.count.max = jkrs
end

function jkrgs.add_gold_stick_count(rows, txtscale, bclr, smol)
	jkrgs.update()
	if type(rows) == 'table' and G.SETTINGS.profile == G.focused_profile then
		local text_scale = txtscale or 1
		local bar_colour = bclr or G.PROFILES[G.focused_profile].all_unlocked and G.C.RED or G.C.BLUE
		local smaller = smol
		local filling = {
			{n=G.UIT.O, config={object = DynaText({string = {math.floor(0.01+100*jkrgs.count.current/jkrgs.count.max)..'%'}, colours = {G.C.WHITE},shadow = true, float = true, scale = 0.55*text_scale})}},
			{n=G.UIT.T, config={text = " ("..jkrgs.count.current.."/"..jkrgs.count.max..")", scale = 0.35, colour = G.C.JOKER_GREY}}
		}
		rows[#rows+1] = {n=G.UIT.R, config={align = "cm", padding = 0.05, r = 0.1, colour = darken(G.C.JOKER_GREY, 0.1), emboss = 0.05}, nodes={
			{n=G.UIT.C, config={align = "cm", padding = 0.05, minw = 3.5*text_scale, maxw = 3.5*text_scale}, nodes={
				{n=G.UIT.T, config={text = localize('k_gold_joker_stickers'), scale = 0.5*text_scale, colour = G.C.UI.TEXT_LIGHT, shadow = true}},
			}},
			{n=G.UIT.C, config={align = "cl", minh = smaller and 0.5 or 0.8, r = 0.1, minw = 3.5*text_scale, colour = G.C.BLACK, emboss = 0.05,
				progress_bar = {
					max = jkrgs.count.max, ref_table = jkrgs.count, ref_value = 'current', empty_col = G.C.BLACK, filled_col = adjust_alpha(bar_colour, 0.5)
				}
			},
			nodes={
				{n=G.UIT.C, config={align = "cm", padding = 0.05, r = 0.1, minw = 3.5*text_scale}, nodes=filling},
			}},
		}}
	end
end

jkrgs.update()