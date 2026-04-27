-- 夏 summer — 紺青の海と深緑の森。彩度を抑えてコードに溶け込ませる
return {
	bg_dark = "#0e1620", -- 深海 shinkai
	bg = "#131e2a", -- 紺青 konjou
	bg_highlight = "#1a2738", -- CursorLine: bg比 約+5%(溶け込み)
	terminal_black = "#2a3a4f",
	fg = "#c4ccd6", -- 月白 geppaku
	fg_dark = "#9aa4b2",
	fg_gutter = "#2c3a4d",
	dark3 = "#4a5a70",
	comment = "#5a6b80", -- 鈍色 nibi
	dark5 = "#6c7e95",
	blue0 = "#1f3550", -- visual base(bgと混ざって控えめな選択色に)
	blue = "#5e91c4", -- 露草 tsuyukusa(Function)
	cyan = "#5fa8b8", -- 浅葱 asagi(Keyword)
	blue1 = "#4a7fb8", -- 空色 sorairo(Type)
	blue2 = "#3a6494", -- 縹 hanada(info)
	blue5 = "#6e9eca", -- (Operator)
	blue6 = "#8eb6d9",
	blue7 = "#2c3d56", -- border
	-- (b) Identifier/Statement系を青緑側に寄せる
	magenta = "#5d9088", -- 海と森の中間(Identifier/Statement/Constructor)
	magenta2 = "#3a7d8a", -- 深めの青緑(強調)
	purple = "#5a7a96", -- 鈍い空色(紫感を消して主張を抑える)
	orange = "#b08858", -- 黄朽葉 kikuchiba(Number/Constant — 数値の差し色のみ)
	yellow = "#a89858", -- 鈍金 nibikin(parameter/warning)
	green = "#6a9376", -- 老竹 oitake(String)
	green1 = "#4a7860", -- 千歳緑 chitosemidori(@variable.member, git add)
	green2 = "#305a44", -- 常磐 tokiwa
	teal = "#4d8a85", -- 青磁 seiji(hint)
	red = "#a85858", -- 洗朱 araishu(控えめな赤)
	red1 = "#9a4040", -- 深紅(error — ここだけ彩度を残す)
	git = { change = "#5e91c4", add = "#4a7860", delete = "#9a4040" },
	gitSigns = {
		add = "#3d6a52",
		change = "#3a6494",
		delete = "#7a3838",
	},
}
