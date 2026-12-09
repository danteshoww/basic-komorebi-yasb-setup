// Celestial (preto): combina com o tema celestial.qml do YASB.
// Cores: fundo preto verdadeiro, bordas #1C1C24, texto lua (#DFE5F3), destaque ciano (#67BDEC).
// Substitui o imports/theme.nss. Depois de salvar: Ctrl + clique direito, ou reinicie o Explorer.
theme
{
	name = "celestial"
	dark = true

	background
	{
		color = #000000
		opacity = 100
		// 0 = sem efeito: preto sólido, sem transparência nem blur
		effect = 0
	}

	font
	{
		size = 13
		name = "JetBrainsMono Nerd Font"
	}

	border
	{
		enabled = true
		size = 1
		color = [#1C1C24]
		opacity = 100
		radius = 3
	}

	shadow
	{
		enabled = true
		size = 12
		color = #000000
		opacity = 70
		offset = 2
	}

	item
	{
		opacity = 100
		radius = 2

		text
		{
			normal = [#DFE5F3]
			select = [#91D3F3]
			normal.disabled = [#DFE5F3, 37]
			select.disabled = [#DFE5F3, 37]
		}

		back
		{
			// mesmo realce do YASB: ciano a 16-22% sobre o preto
			select = [#67BDEC, 22]
			select.disabled = [#889ED2, 8]
		}
	}

	separator
	{
		size = 1
		color = [#889ED2, 24]
	}

	symbol
	{
		chevron
		{
			normal = #889ED2
			select = #67BDEC
		}
		checkmark
		{
			normal = #67BDEC
			select = #67BDEC
		}
		bullet
		{
			normal = #67BDEC
			select = #67BDEC
		}
	}

	image
	{
		// ícones de glifo e SVG nas cores do YASB: ciano, pétala e lilás
		color = [#67BDEC, #5ED0D9, #A592A9]
		align = 2
	}
}
