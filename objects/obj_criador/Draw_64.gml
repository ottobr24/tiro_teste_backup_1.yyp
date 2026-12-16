draw_set_halign(1)
draw_set_colour(c_green)
draw_set_font(fnt_modificacao)

draw_text_transformed(display_get_gui_width()/2,rod_y,global.textos[texto.cria_zumbi][cria_zumbi.rod][global.configs[2][0]] + string(global.rodada),1,1,0)

draw_set_font(-1)
draw_set_colour(-1)
draw_set_halign(-1)
