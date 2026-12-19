#region Variaveis

pai = id

i=0

recarregando = 0
recarregando_timer = 0
recarregando_tempo = 0

rext=0

pode_pente = 1
pode_tirof = 1

precin = 0
prec = 0
prec_menos = 0

municao = 0
tiro = 0 
dano = 0

tiro_timer = 0
tiro_tempo = 0

rajando_timer = 0
rajadas = 0
rajadas_tempo = 0
rajadas_total = 0

sons = []

estado = 0
estado_txt = ""

fogo_x = 0
fogo_y = 0
fogo_tempo = 0
fogo_ii = 0
fogo_dir = 0
fogo_ix = 0
fogo_ix_mais = 0

coix = 0
coiy = 0

cock = 0
cock_timer = 0
cock_tempo = 15
cock_inicio_timer = 5

cliq = 0
shak = 0
bala = 0

laser = 1

reff = 0
refff = 0

mira_alp = 0
mira_vel = 0

volu = 1

peso		= 0
peso_ext	= 0

baru = 0

modo = 0
mung = 1
tirg = mung

pext = []
equip = 1

tem_pente = 1

mods = []
modi = []

qtd = 0

trava_qtd = 0
trava_qtd_ext = 0
trava_vida = 0
trava_vida_max = 100
travou_arma = 0

travou_timer = 0
travou_tempo = 5
travou_cor = 0

mx = device_mouse_x_to_gui(0)
my = device_mouse_y_to_gui(0)
mtmd = 0

part_reca = 0
part_tiro = 0
part_cock = 0

som_tiro = 0
som_cock = 0
som_recc = 0
som_recf = 0
som_jam = 0

tiro_vel = 0
tiro_spr = 0

canox = 0
grd = 0

cano_quente = 0
cano_quente_max = 100

shak_giro = 0

dropa_arma_timer = 0
dropa_arma_tempo = 60

inclina_arma_cima = 0
inclina_arma_baixo = 0

mao_tempo = 5
mao_timer = mao_tempo
mao_index = 0
mao_x3 = 0
mao_y3 = 0
mao_spr = 0

ct = 0
cn = 0

visao_inicio()

#endregion

#region Metodos

#region Funções

muda_estados = function(pa=1,at=1,re=1,mi=1){
	
	var ct = instance_exists(pai) and variable_instance_exists(pai,"controle") ? pai.controle : 0
	var cn = ct and gamepad_is_connected(0)
	
	var atr_tec = 0
	var prs_tec = cn ? gamepad_button_check_pressed(0,gp_shoulderrb) : mouse_check_button_pressed(mb_left)
	
	if (!ct) atr_tec = !cliq ? mouse_check_button(mb_left)				: prs_tec
	if ( ct) atr_tec = !cliq ? gamepad_button_check(0,gp_shoulderrb)	: prs_tec
	
	var est = estado
	var atr = tiro_timer>=0
	var rec = recarregando
	var mir = atr_tec
	
	var ests = [!atr and pa		,mir and mi		,atr and at		,rec and re			]
	var estz = [estado_parado	,estado_mirando	,estado_atirando,estado_recarregando]
	
	for (var e=0;e<array_length(estz);e++){
		
		if (ests[e]){
			
			estado = estz[e]	
			
		}
	}
}

mirando = function(){
	
	var gw = display_get_gui_width()
	var gh = display_get_gui_height()
	
	var ct = instance_exists(pai) and variable_instance_exists(pai,"controle") ? pai.controle : 0
	var cn = ct and gamepad_is_connected(0)
	var rh = cn ? gamepad_axis_value(0,gp_axisrh)  : 0
	var rv = cn ? gamepad_axis_value(0,gp_axisrv)  : 0
	
	var vel = 15
	var pos = 100
	var segue = 1
	
	var p = pai
	
	mira = !cn ? mouse_check_button(mb_right) : gamepad_button_check(0,gp_shoulderlb)
	mira_vel = clamp(mira_vel,0.01,1)
	
	if (mira){
		
		pai.vel -=.5
		mira_alp = lerp(mira_alp,1,mira_vel)
			
		mtmd = lerp(mtmd,pos,mira_vel)
		
		if (instance_number(obj_player)<2) obj_camera.roo = 2
		
		if (cn){
			
			var difm = abs(mtmd - pos) * mira_vel
			
			var cx = obj_camera.x
			var cy = obj_camera.y
			
			var cw = obj_camera.cmw * obj_camera.escala
			var ch = obj_camera.cmh * obj_camera.escala
			
			var _x = (x - cx) * (gw / cw)
			var _y = (y - cy) * (gh / ch)
			
			var px = p.x - lengthdir_x(mtmd,direction)
			var py = p.y - lengthdir_y(mtmd,direction)
			
			var marg = 16
			
			var h = (rh * vel)
			var v = (rv * vel)
			
			var col1 = point_in_rectangle(px,py,cx,cy,cx+cw,cy+ch)
			var col2 = point_in_rectangle(px,py,cx-marg,cy-marg,cx+cw+marg,cy+ch+marg)
			
			mx += h * segue
			my += v * segue
			
			//if (!col1 or !col2) mtmd -= difm
			
			direction = point_direction(_x,_y,mx,my)
			pai.direction = direction
			
		}
		
		if (instance_number(obj_player)<2) obj_camera.pose[0] = lerp(obj_camera.pose[0],lengthdir_x(mtmd,direction),.1)
		if (instance_number(obj_player)<2) obj_camera.pose[1] = lerp(obj_camera.pose[1],lengthdir_y(mtmd,direction),.1)
		
	}else{
		
		obj_camera.roo = 0
		
		mira_alp = lerp(mira_alp,0,.1)
		obj_camera.pose[0] = lerp(obj_camera.pose[0],lengthdir_x(mtmd,direction),.1)
		obj_camera.pose[1] = lerp(obj_camera.pose[1],lengthdir_y(mtmd,direction),.1)
		
		mtmd = lerp(mtmd,0,.1)
			
		if ( cn){
			
			var cx = obj_camera.x
			var cy = obj_camera.y
			
			var cw = obj_camera.cmw * obj_camera.escala
			var ch = obj_camera.cmh * obj_camera.escala
			
			var _x = (x - cx) * (gw / cw)
			var _y = (y - cy) * (gh / ch)
			
			with(obj_camera){
				
				if (place_meeting(_x,_y,obj_player)) segue = 1
				
			}
			
			mx = (_x + lengthdir_x(pos,direction)) * segue
			my = (_y + lengthdir_y(pos,direction)) * segue
			
		}
		
	}
	
	if (!cn){
		
		mx = device_mouse_x_to_gui(0)
		my = device_mouse_y_to_gui(0)
		
	}
	
	mx = clamp(mx,10,display_get_gui_width ()-10)
	my = clamp(my,10,display_get_gui_height()-10)
	
}

desenha_sprite = function(){
	
	sprite_index = global.armas_sprt[i]
	
	if (global.debug){
	
		draw_set_colour(c_black)
	
		//draw_text(x,y,estado_txt)
		//draw_text(x,y-20,recarregando)
		//draw_text(x,y-40,keyboard_check(ord("R")))
	
		draw_set_colour(-1)
	
	}
}

desenha_mao = function(){
	
	if (!global.mao_desenha) exit;
	
	mao_timer -= !global.pause
	
	ct = instance_exists(pai) and variable_instance_exists(pai,"controle") ? pai.controle : 0
	cn = ct and gamepad_is_connected(0)
	
	var mao_sprite	= global.armas_maos[i][0]
	var mao_sprite2 = array_length(global.armas_maos[i]) > 2 ? global.armas_maos[i][2] : -4
	var mao_x		= global.armas_maox[i]
	var mao_y		= global.armas_maoy[i]
	var mao_iit		= usa_controle(controles.arma_a,0,,cn)
	var mao_iir		= 0
	var mao_iir1	= -1
	
	if (array_length(sons) > 1 and audio_is_playing(sons[1])) mao_iir = 1 
	if ((array_length(sons) > 2 and audio_is_playing(sons[2])) or (global.armas_nome_tipo[global.armas_tipo[i]] = "Shotgun" and global.armas_rext[i] < 3 and recarregando) or (global.armas_nome_tipo[global.armas_tipo[i]] = "Revolver" and recarregando)) mao_iir = 2
	
	if (array_length(sons) > 1 and audio_is_playing(sons[1])) mao_iir1 = 0 
	if ((array_length(sons) > 3 and audio_is_playing(sons[3])) or (global.armas_nome_tipo[global.armas_tipo[i]] = "Shotgun" and global.armas_rext[i] < 3 and recarregando)) mao_iir1 = 1
	
	if (mao_iit = 1 and mao_index = 0){ 
		
		mao_index = mao_iit
		mao_timer = mao_tempo
		
	}
	
	if (mao_iit = 0 and mao_index = 1 and !mao_timer) mao_index = mao_iit
	
	if (mao_sprite != -4){
			
		var mao_x1 = x + lengthdir_x(mao_x[0] * image_xscale,image_angle) + lengthdir_x(mao_y[0],image_angle - 90)
		var mao_y1 = y + lengthdir_y(mao_x[0] * image_xscale,image_angle) + lengthdir_y(mao_y[0],image_angle - 90)
		var mao_x2 = x + lengthdir_x(mao_x[1] * image_xscale,image_angle) + lengthdir_x(mao_y[1],image_angle - 90)
		var mao_y2 = y + lengthdir_y(mao_x[1] * image_xscale,image_angle) + lengthdir_y(mao_y[1],image_angle - 90)
		
		if (mao_sprite2 = -4 or mao_iir1 = -1)	draw_sprite_ext(mao_sprite	,mao_index	,mao_x1,mao_y1,image_xscale,image_yscale,image_angle,pai.image_blend,image_alpha)
		if (mao_spr		!= -4)					draw_sprite_ext(mao_spr		,mao_iir	,mao_x2,mao_y2,image_xscale,image_yscale,image_angle,pai.image_blend,image_alpha)
		if (mao_sprite2 != -4 and mao_iir1>-1)	draw_sprite_ext(mao_sprite2	,mao_iir1	,mao_x1,mao_y1,image_xscale,image_yscale,image_angle,pai.image_blend,image_alpha)
		
	}
}

desenha_modificacao = function(){
	
	#region Variaveis
	
	var ct = instance_exists(pai) ? pai.controle : 0
	var cn = ct and gamepad_is_connected(0)
	var pente_ext = 0
	var silenciador = 0
	var las_tec = usa_controle(controles.arma_l,1,,cn)//!cn ? keyboard_check_pressed(ord("Z")) : gamepad_button_check_pressed(0,gp_stickr)
	var mira_co = [c_red,make_colour_rgb(0,200,0)]
	
	#endregion
	
	#region Tem laser
	
	if (las_tec) laser=!laser

	#endregion
	
	#region Modificação
	
	if (i<array_length(global.armas_mods[0])){

		for (var m=array_length(mods)-1;m>=0;m--){
		
			if (array_length(global.armas_modn[i][m])>0 and is_array(global.armas_mode[i][m][mods[m]])){
	
				if (global.armas_mode[i][m][mods[m]][3] = 11) grd			= m+1
				if (global.armas_mode[i][m][mods[m]][3] = 12) pente_ext		= m+1
				if (global.armas_mode[i][m][mods[m]][3] = 12) pente_ext		= m+1
				if (global.armas_mode[i][m][mods[m]][3] = 4	) silenciador	= m+1
	
			}
			
			var cabep = array_length(global.armas_modp[i][m])>0
			var pente = cabep and (m != 4 or (!recarregando and !cock) or modo = 1)
			var sprreal = pente and cabep and asset_get_type(global.armas_modp[i][m][mods[m]]) = asset_sprite
			
			if (sprreal){
				
				if (i = 23){
				
					//show_debug_message(global.armas_modp[i][m][mods[m]])
					//show_debug_message(global.armas_nome[i])
					//show_debug_message(mods[m])
					//show_debug_message(m)
					//show_message(global.armas_mode[i][m])
					//show_message(global.armas_mode[i][m][mods[m]])
					//show_message(global.armas_mode[i][m][3][0])
					//show_message(global.armas_mode[i][m][mods[m]][3])
				
				}
				
				var um_laser = global.armas_mode[i][m][mods[m]][3] = 9 and laser
				var mod_px = 0 
				var mod_py = 0
				
				#region Pext
				
				for (var md=0;md<array_length(pext);md++){
				
					if (array_length(pext[md])>4 and array_length(pext)>m and array_length(pext[m])>4 and pext[m][4] = 0)	mod_px += global.armas_modx[i][m][0]>pext[md][2] ? pext[md][0] : 0
					if (array_length(pext[md])>4 and array_length(pext)>m and array_length(pext[m])>4 and pext[m][4] = 0)	mod_py += global.armas_modx[i][m][1]>pext[md][3] ? pext[md][1] : 0
				
				}
			
				#endregion
				
				#region Laser
				
				if (um_laser){
					
					var sprh = global.armas_modx[i][m][0] * image_xscale 
	                var margy = global.armas_modx[i][m][1]>2 ? global.armas_modx[i][m][1] * image_xscale  : -global.armas_modx[i][m][1] * image_xscale
                
	                var ang = image_angle

					var mod_xx = global.armas_mode[i][m][mods[m]][0]
					var mod_xy = global.armas_mode[i][m][mods[m]][1]
				
					var mod_col = adiciona_na_array(global.colisao_visao,[obj_miniporta,obj_inimigo,obj_pai_zumbi])
					
	                if image_xscale = -1{
					
	                    ang += 180
						mod_xx+=3
						mod_xy+=1
					
	                }
                
					var mod_an = ang-90
					
					var mod_xm = lengthdir_x(mod_xy*image_xscale,mod_an		) + lengthdir_x(mod_xx*image_xscale,image_angle)
					var mod_ym = lengthdir_y(mod_xy*image_xscale,mod_an		) + lengthdir_y(mod_xx*image_xscale,image_angle)
					
					var mod_mx2 = lengthdir_x(mod_px*image_xscale,image_angle) + lengthdir_x(mod_py*image_xscale,mod_an)
					var mod_my2	= lengthdir_y(mod_px*image_xscale,image_angle) + lengthdir_y(mod_py*image_xscale,mod_an)
			
					var _x = x + mod_xm + mod_mx2 
					var _y = y + mod_ym + mod_my2
					
					var _x2 = _x + lengthdir_x(32,ang) 
					var _y2 = _y + lengthdir_y(32,ang)
					
					var cam = obj_camera
					var tmd = cam.cmw / cam.escala
					
					draw_set_alpha(1)
					
					visao(tmd,"",_x,_y,ang,mod_col,mod_col,1,0,0,mira_co[other.qtd])
				
					draw_set_alpha(image_alpha)
					
				}
				
				#endregion
				
				var mod_spr = global.armas_modp[i][m][mods[m]]
			
				var mod_xx = global.armas_mode[i][m][mods[m]][0]
				var mod_xy = global.armas_mode[i][m][mods[m]][1]
			
				var ang = image_angle
			
	            if image_xscale = -1{
				
	                ang += 180
					//sprh+=10
				
	            }
                
				var mod_an = ang-90
				
				var mod_xm = lengthdir_x(mod_xy*image_xscale,mod_an		)
				var mod_ym = lengthdir_y(mod_xy*image_xscale,mod_an		)
				var mod_xo = lengthdir_x(mod_xx*image_xscale,image_angle) + mod_xm
				var mod_yo = lengthdir_y(mod_xx*image_xscale,image_angle) + mod_ym
			
				var mod_ii = max(modi[m],0)
				
				if (grd-1		= m) mod_ii	= !tirg
				if (pente_ext-1 = m) mod_ii	= !(cabep and ((!recarregando and !cock) or modo = 1))
				
				var mod_mx2 = lengthdir_x(mod_px*image_xscale,image_angle) + lengthdir_x(mod_py*image_xscale,mod_an)
				var mod_my2	= lengthdir_y(mod_px*image_xscale,image_angle) + lengthdir_y(mod_py*image_xscale,mod_an)
			
				var mod_x = x + mod_xo + mod_mx2 
				var mod_y = y + mod_yo + mod_my2
				
				var cano_calor = 255 - 255 / cano_quente_max * cano_quente
				
				var mod_cor = silenciador - 1 = m ? make_colour_rgb(255,cano_calor,cano_calor) : c_white
				
				draw_sprite_ext(mod_spr,mod_ii,mod_x,mod_y,image_xscale,image_yscale,image_angle,mod_cor,image_alpha)
	
			}
		}
	}
	#endregion
}

desenha_fogo = function(){
		
	fogo_tempo -= !global.pause

	if (fogo_tempo>0){
		
		var sil = i<array_length(global.armas_mods[0]) and array_length(mods)>2 and array_length(global.armas_modn[i][2])>0 and is_array(global.armas_mode[i][2][mods[2]]) and global.armas_mode[i][2][mods[2]][3]=4
		var fogo = sil ? spr_fogo_sile : spr_fogo
		
		var tmdx = tiro_vel/10
		var tmdy = tiro_vel/10
	
		var sprh = (sprite_get_width(global.armas_sprt[i]) + (12*tmdx) + canox) * image_xscale
		var dirp2 = image_xscale	!=1 ? direction+90 : direction-90
		
		var marg = 2 * tmdx
	
		var x1 = x + lengthdir_x(sprh	,image_angle)	+ lengthdir_x(marg	,dirp2)
		var y1 = y + lengthdir_y(sprh	,image_angle)	+ lengthdir_y(marg	,dirp2)
		var x2 = lengthdir_x(fogo_x * image_xscale	,image_angle)	+ lengthdir_x(fogo_y,dirp2)
		var y2 = lengthdir_y(fogo_x * image_xscale	,image_angle)	+ lengthdir_y(fogo_y,dirp2)
		
		draw_sprite_ext(fogo,fogo_ii,x1+x2,y1+y2,fogo_ix*image_xscale,fogo_ix,image_angle,image_blend,image_alpha)
	
	}
}

atira = function(){
	
	#region Variaveis
	
	var ct = instance_exists(pai) ? pai.controle :0
	var cn = ct
	
	var grd_tec = usa_controle(controles.arma_g,1,,cn)//(keyboard_check_pressed(ord("G")) and !ct) or (cn and gamepad_button_check_pressed(0,gp_padl))
	
	var atr_tec = 0
	var prs_tec = cn ? gamepad_button_check_pressed(0,gp_shoulderrb) : mouse_check_button_pressed(mb_left)
	
	if (!ct) atr_tec = !cliq ? mouse_check_button(mb_left)				: prs_tec
	if ( ct) atr_tec = !cliq ? gamepad_button_check(0,gp_shoulderrb)	: prs_tec
	
	var tec = atr_tec
	var tec2 = 0
	var atn = (tec or tec2) and !tiro_timer and (array_length(sons)<=1 or !audio_is_playing(sons[1]))
	var raj = rajadas and !rajando_timer and (array_length(sons)<=1 or !audio_is_playing(sons[1]))
	var atn_real = tiro>0 and !travou_arma and !recarregando
	
	var inq = usa_controle(controles.arma_c,0,,cn) - usa_controle(controles.arma_b,0,,cn)//cn ? gamepad_button_check(0,gp_shoulderr) - gamepad_button_check(0,gp_shoulderl) : keyboard_check(ord("E")) - keyboard_check(ord("Q"))
	
	var cor = pai.correndo
	
	#endregion
	
	#region Mudando de modo de tiro, vendo se tem um lança granadas equipado e limitando a quantidade maxima de tiro
	
	if (grd_tec and grd and !cock and !recarregando){
		
		modo=!modo
		
		if (!modo) cock = 2
		if ( modo) toca_som(snd_lanca_cock,1,64,200,,,0.1,,30)
		
	}
	
	tiro = clamp(tiro,0,municao)
	tirg = clamp(tirg,0,mung)
	
	#endregion
	
	#region Atirando
	
	if (!modo){ //atira normal
		
		#region Tiros normais
		
		if (atn or raj){
			
			if (atn_real){
				
				#region Vars e rajada
				
				randomise()      
				
				var vol = 0
				var trv = trava_qtd + trava_qtd_ext
				
				var mirc	= mira			? 2		: 1
				var mirp	= mira			? 1.25	: 1
				var mirs	= mira			? 1.5	: 1
				var mire	= abs(inq)		? 1.15	: 1
				var mirco	= cor			? 1.45	: 1
				var mirtr	= mira			? trv * .75 : trv
		
				var sil = i<array_length(global.armas_mods[0]) and array_length(mods)>2 and array_length(global.armas_modn[i][2])>0 and is_array(global.armas_mode[i][2][mods[2]]) and global.armas_mode[i][2][mods[2]][3]=4
				var fre = i<array_length(global.armas_mods[0]) and array_length(mods)>2 and array_length(global.armas_modn[i][2])>0 and is_array(global.armas_mode[i][2][mods[2]]) and global.armas_mode[i][2][mods[2]][3]=3
				
				var fogo = sil ? spr_fogo_sile : spr_fogo
		
				var dirp = image_xscale=1 ? direction+90 : direction-90
				var dirp2 = image_xscale!=1 ? direction+90 : direction-90
				
				var margx = 2
				var margy = lengthdir_y(3,dirp2)
				
				var sprh = (sprite_width + (canox * image_xscale) - margx) * image_xscale 
				
				var tiiv = tiro_vel
				var tx = x + lengthdir_x(sprh/2,direction)
				var ty = y + margy + lengthdir_y(sprh/2,direction)
				
				var _x = x + lengthdir_x(sprh,direction) + lengthdir_x(3,dirp2)
				var _y = y + lengthdir_y(sprh,direction) + lengthdir_y(3,dirp2)
			
				if (!rajadas and tec) rajadas = rajadas_total
				
				#endregion
				
				#region Tiro de vdd, fogo e calor
				
				#region Tiro
				
				repeat(bala){
					
					var dir = direction - random_range(prec,-prec)
					var dir_dif = random_range(-(coix+coiy)/1.5,(coix+coiy)/1.5) / mirc * mirco
					
					var t = instance_create_layer(_x,_y,"Particulas",obj_tiro)
					t.i = i            
					
					t.direction = dir                           
					t.image_angle = dir  
					t.sprite_index = global.tiros_sprt[i]

					t.vel = tiro_vel
					t.tipo = max(0,modi[7])
					t.dano = t.tipo ? dano * .85 : dano                
					t.pai = pai           
					
					pai.coid += dir_dif
					
					prec+=prec_menos * mire / mirp * mirco    
				
					pai.cx -= coix * 1.5 * mirco          
					pai.cy -= coiy * 1.5 * mirco          
			
					fogo_dir	= dir
				
					global.shake	+=	shak*global.shakes[global.configs[1][0]] * mire / 2 / mirs * mirco   
					
					obj_controlador.vib_d += shak * mire / mirs * mirco 
					
					cano_quente += tiro_vel / 1.5
					
				}                                            
				
				#endregion
				
				#region Resetando vars
				
				prep--
				tiro--	
				rajadas--
	    
				rajando_timer = rajadas_tempo
				
				if ((rajadas<=0 and global.armas_prep[i]<0) or (prep<=0 and global.armas_prep[i]>0)){ 
					
					randomise()
					var alet = cliq = 0 or global.armas_prep[i] != 0 ? 0 : global.armas_cadr[i]
					
					tiro_timer = irandom_range(tiro_tempo,tiro_tempo + alet)//irandom_range(tiro_tempo,tiro_tempo + alet)
			
				}
		
				#endregion
				
				#region Fogo, calor e travando
				
				var bal = bala > 1 ? bala / 1.25 : 1
				var fog_qut_ix  = cano_quente / 250
				var fog_qut_tem = cano_quente / 100
				
				var fog_chan = fre or !sil ? 100 : random_range(cano_quente,cano_quente_max)
				var trv_chan = random_range(0,trava_vida_max) > (100 - trava_vida) and tiro > 0
				
				global.shakex += lengthdir_x(coix,direction)								* bal * mire * global.shakes[global.configs[1][0]] / mirs * mirco   
				global.shakey += lengthdir_y(coiy,direction)								* bal * mire * global.shakes[global.configs[1][0]] / mirs * mirco   
				global.shakeg += random_range(-shak_giro,shak_giro)	* bal * mire / instance_number(obj_player) * global.shakes[global.configs[1][0]] / mirs * mirco  
				
				trava_vida += global.zumbi ? mirtr * 1.5 : mirtr / 1.5
					
				if (trv_chan){ 
					
					travou_arma = 1
					toca_som(snd_arma_trava2,1.5,100,250,,,.15,,1,65)
					
				}
				
				if (fog_chan > 50){
				
					fogo_tempo	= random_range(6,15) + fog_qut_tem
					fogo_ii		= irandom_range(0,sprite_get_number(fogo))
					fogo_ix		= tiro_vel/10 + fog_qut_ix + fogo_ix_mais
				
				}
				
				cano_quente = clamp(cano_quente,0,cano_quente_max)
				
				if (fre or sil){ 
					
					fogo_ix *= 1.25
					fogo_tempo /=2
				
				}
				
				vol = sil ? 0.35 : 1
				
				#endregion
				
				#endregion
				
				#region Particulas
				
				if (part_tiro){ 
					
					var ind = irandom_range(0,array_length(global.balas_sons)-1)
					
					seta_part("cria_tiro",tx,ty,[part_tiro,part_tiro],tiro_spr,c_white,dirp,[tiiv,tiiv],[image_xscale*1,image_xscale*1.25],[1,1.25],45,[tiiv/2,tiiv/2],0,0)
					
					repeat(part_tiro){
						
						toca_som(global.balas_sons[ind],3.0,60,200,,0,.1,0,,10)
						
					}
				}
				
				#endregion
				
				#region Sem municao e fazendo barulho
				
				if (!tiro){ 
					
					var cabe = i<array_length(global.armas_sprf)
					
					var mod_i = mods[4]
					var spr_i = modi[4]
					
					var cla_i = clamp(mod_i,0,array_length(global.armas_sprf[i])-1)
					
					var espr = asset_get_type(global.armas_sprf[i][cla_i]) == asset_sprite and pode_tirof and tem_pente
			
					if (espr){
						
						var _x = x + lengthdir_x(sprite_width/3,direction)
						var _y = y + lengthdir_y(sprite_width/3,direction)
						
						seta_part("cria_tirof",_x,_y,[1,1],global.armas_sprf[i][cla_i],c_white,dirp,[6,6],[image_xscale,image_xscale],[1,1],20,[3,3],spr_i,0)
						
						pode_tirof = 0
						tem_pente = 0
						
					}	
			
					if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>6 and asset_get_type(global.armas_sons[i][6]) == asset_sound){ 
	
						sons[6] = toca_som(global.armas_sons[i][6],1,50,300,,0,.1,0,,30)
						refff = 0
					
					}
				}
				
				if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>0 and (asset_get_type(global.armas_sons[i][0]) == asset_sound or is_array(global.armas_sons[i][0]))){ 
					
					var som = irandom(array_length(som_tiro)-1)
					
					sons[0] = toca_som(som_tiro,volu*vol,500,1000,,0,.20,1,,150)
					fazendo_barulho(x,y,baru,pai)
				
				}
				
				#endregion
				
			}else{
			
				#region Sem municao
				
				if (prs_tec){
					
					randomise()
					
					var dir_dif = random_range(-8,8)
					
					pai.coid += dir_dif
					pai.cx -= 4          
					pai.cy -= 4          
			
					toca_som(snd_falha,1,25,150,,0,.1,0,,50)
					
				}
			
				rajadas = 0
				
				#endregion
				
			}
		}
		
		#endregion
		
	}else{ //lança granadas
		
		#region Lança granadas
		
		if (prs_tec and tirg>0){
			
			var _i = grd-1
			
			var sprh = global.armas_modx[i][_i][0]*image_xscale
			var dirp = image_xscale=1 ? direction+90 : direction-90
			var dirp2 = image_xscale!=1 ? direction+90 : direction-90
			var margy = lengthdir_y(2+ global.armas_modx[i][_i][1],dirp2)
			
			var tiiv = tiro_vel*1
			var tx = x + lengthdir_x(5,direction)
			var ty = y + margy + lengthdir_y(5,direction)
			
			var _x = x + lengthdir_x(sprh,direction)
			var _y = y + margy + lengthdir_y(sprh,direction)
			
			randomise()      
			
			var dir = direction - random_range(prec,-prec)
			var t = instance_create_layer(_x,_y,"Particulas",obj_granadas)           
			
			t.direction = dir                           
			t.image_angle = dir 
			
			t.vel = tiro_vel
			t.pai = pai                                 
			t.dano = 1
			
			prec+=prec_menos             
	        
			pai.cx -= coix *2          
			pai.cy -= coiy *2          
			
			global.shake += shak *1.5 * global.shakes[global.configs[1][0]]            
            
			global.shakex += lengthdir_x(shak,direction) * 2 * global.shakes[global.configs[1][0]] 
			global.shakey += lengthdir_y(shak,direction) * 2 * global.shakes[global.configs[1][0]] 
					
			fogo_tempo = 10
			fogo_ii = irandom_range(0,sprite_get_number(spr_fogo))
			fogo_dir = dir
			fogo_ix = 0
			
			toca_som(snd_lanca_tiro,1,100,300,,0,.10,0,,50)
		
			tirg--
			
			fazendo_barulho(x,y,200,pai)
			
		}else{
			
			if (prs_tec) toca_som(snd_lanca_falha,1,48,128,,,.1,,,50)
			
		}
			
		#endregion 
			
	}
	
	#endregion
	
}

preparando = function(){
	
	cock_inicio_timer -= !global.pause
	
	if (cock_inicio_timer = 0 and pai.qtd = 0) cock = 3
	
	if (!cock) cock_timer=0
	if ( cock) cock_timer++
	
	var ct = instance_exists(pai) and variable_instance_exists(pai,"controle") ? pai.controle : 0
	var cn = ct
	
	var coc_tec = travou_arma ? usa_controle(controles.arma_r,1,,cn) or usa_controle(controles.arma_e,1,,cn) : usa_controle(controles.arma_e,1,,cn)//!cn ? keyboard_check_pressed(ord("H")) : gamepad_button_check_pressed(0,gp_padr)
	var coc = coc_tec and (array_length(sons)<=1 or !audio_is_playing(sons[1]))
	
	if (coc) cock = 2
	
	if (cock and reff and (array_length(sons)<=3 or !audio_is_playing(sons[3])) and i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>4 and asset_get_type(global.armas_sons[i][4]) == asset_sound){ 
		
		sons[4] = toca_som(global.armas_sons[i][4],1,75,300,,0,.1,0,,30)
		reff = 0
		
	}
	
	var man = global.armas_prep[i]>0 and prep<=0 and tiro_timer=tiro_tempo div 2
	var sem = cock and (array_length(sons)<=5 or !audio_is_playing(sons[5])) and (array_length(sons)<=3 or !audio_is_playing(sons[3])) and (array_length(sons)<=4 or !audio_is_playing(sons[4])) and (array_length(sons)<=1 or !audio_is_playing(sons[1]))
	var dirp = image_xscale=1 ? direction+90 : direction-90
	var tiiv = tiro_vel*.75
	
	var tmd = 1
	var pos = 1
	var poc = 1
	var ejets = 0
	
	if (man or sem){
		
		prep = global.armas_prep[i]
		
		if ((cock = 1 or man) and part_cock){ 
			
			randomise()
			
			var ind = irandom_range(0,array_length(global.balas_sons)-1)
					
			var sprh = sprite_width*image_xscale
			var dirp2 = image_xscale!=1 ? direction+90 : direction-90
			var margy = lengthdir_y(3,dirp2)
				
			var tx = x + lengthdir_x(sprh/2,direction)
			var ty = y + margy + lengthdir_y(sprh/2,direction)
					
			seta_part("cria_tiro",tx,ty,[part_cock,part_cock],tiro_spr,c_white,dirp,[tiiv,tiiv],[image_xscale*1,image_xscale*1.25],[1,1.25],45,[tiiv/2,tiiv/2],0,0)
			
			repeat(part_cock){
				
				toca_som(global.balas_sons[ind],3.0,60,200,,0,.1,1,,30)
				
			}
					
			ejets++
			
		}
		
		if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>1 and (asset_get_type(global.armas_sons[i][1]) == asset_sound or is_array(global.armas_sons[i][1]))){
			
			if (cock < 2 ) sons[1] = toca_som(som_cock,1,75,250,,0,.05,1,,30)
			if (cock >= 2) sons[1] = toca_som(som_jam ,1,75,250,,0,.05,1,,30)
			if (sem) refff = 1
			
			if (global.armas_rext[i]-global.armas_munc[i] = -1 and cock = 1){ 
				
				tiro+=rext
				
				obj_controlador.vib_e += 1.5
				obj_controlador.vib_d += 1.5
				
				global.shake += 2 * global.shakes[global.configs[1][0]]
				
			}
		}
		
		if (cock=2){ 
			
			var qtd = part_cock+part_tiro
			
			if (tiro>0){
			
				if (poc and !ejets){ 
					
					randomise()
					
					var ind = irandom_range(0,array_length(global.balas_sons)-1)
					
					var sprh = sprite_width*image_xscale
					var dirp2 = image_xscale!=1 ? direction+90 : direction-90
					var margy = lengthdir_y(3,dirp2)
				
					var tx = x + lengthdir_x(sprh/2,direction)
					var ty = y + margy + lengthdir_y(sprh/2,direction)
					
					tiro-=qtd
					
					if (qtd){
						
						seta_part("cria_tiro",tx,ty,[qtd,qtd],tiro_spr,c_white,dirp,[tiiv,tiiv],[image_xscale*1,image_xscale*1.25],[1,1.25],45,[tiiv/2,tiiv/2],0,0)
					
						repeat(qtd){
						
							toca_som(global.balas_sons[ind],3.0,60,200,,0,.1,1,,30)
						
						}
					}
					
					if (!tiro){ 
					
						var cabe = i<array_length(global.armas_sprf)
					
						var mod_i = mods[4] < 0 ? 0 : mods[4]
						var spr_i = modi[4]
					
						var cla_i = clamp(mod_i,0,array_length(global.armas_sprf[i])-1)
					
						var espr = asset_get_type(global.armas_sprf[i][cla_i]) == asset_sprite and pode_tirof and tem_pente
			
						if (espr){
						
							var _x = x + lengthdir_x(sprite_width/3,direction)
							var _y = y + lengthdir_y(sprite_width/3,direction)
						
							seta_part("cria_tirof",_x,_y,[1,1],global.armas_sprf[i][cla_i],c_white,dirp,[6,6],[image_xscale,image_xscale],[1,1],20,[3,3],spr_i,0)
						
							pode_tirof = 0
							tem_pente = 0
						
						}	
			
						if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>6 and asset_get_type(global.armas_sons[i][6]) == asset_sound){ 
	
							sons[6] = toca_som(global.armas_sons[i][6],1,75,250,,0,.1,0,,30)
							refff = 0
					
						}
					}
				
					travou_arma = 0
					trava_vida = 0
					travou_timer = 0
			
				}
			}
		}
		
		if (cock=3){ 
			
			//var qtd = part_cock+part_tiro
			//
			//var cabe = i<array_length(global.armas_sprf)
			//
			//var mod_i = mods[4] < 0 ? 0 : mods[4]
			//var spr_i = modi[4]
			//
			//var cla_i = clamp(mod_i,0,array_length(global.armas_sprf[i])-1)
			
		}
		
		cock = 0
			
	}
	
	if (refff == 1 and (array_length(sons)<=1 or !audio_is_playing(sons[1])) and i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>5 and asset_get_type(global.armas_sons[i][5]) == asset_sound){ 
	
		sons[5] = toca_som(global.armas_sons[i][5],1,75,250,,0,.1,0,,30)
		refff = 0
	
	}
}

recarrega = function(){
	
	var ct = instance_exists(pai) and variable_instance_exists(pai,"controle") ? pai.controle : 0
	var cn = ct
	
	var rec_tec = !cn ? keyboard_check_pressed(ord("R")) : gamepad_button_check_pressed(0,gp_face3)
	var prs_tec = cn ? gamepad_button_check_pressed(0,gp_shoulderrb) : mouse_check_button_pressed(mb_left)
	
	var auto_rec = !cock and global.reca_auto and !tiro_timer and !tiro and !recarregando
	
	var rec = ((rec_tec and !cock and tiro<municao) or (rec_tec and modo = 1) or auto_rec) and !travou_arma
	var atr = prs_tec and global.armas_rext[i] = 1
	
	var dirt = image_xscale=1 ? direction+180 : direction-180
	var dirp = image_xscale!=1 ? direction+90 : direction-90
	var dirp2 = image_xscale =1 ? direction+90 : direction-90
	
	var munp = part_reca = "mun" ? abs(tiro-municao) : part_reca
	var munc = rext == 1 ? 0 : 1
	
	var tiro_v = 3.5
	
	#region Começa recarregar
	
	if (rec){
		
		//show_message([(rec_tec and !cock and tiro<municao),(rec_tec and modo = 1),auto_rec])
		
		#region se acabou de começar de recarregar
		
		if ((rec_tec and !recarregando) or auto_rec){ 
			
			obj_controlador.vib_e += .5
			obj_controlador.vib_d += .5
		
			global.shake += 1.25 * global.shakes[global.configs[1][0]]
				
			if (municao>0 and global.armas_rext[i]>1 and !modo and municao-rext = 1 and tiro>0)  tiro = 1 //reseta municao, so pra mostrar pro player que a arma ta sendo recarregada
			
			if (municao = rext and !modo){ 
				
				tiro = 0 //reseta municao, so pra mostrar pro player que a arma ta sendo recarregada
				
			}
			
			if (modo) tirg = 0
			
			#region Cria som
			
			if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>2 and (asset_get_type(global.armas_sons[i][2]) == asset_sound or is_array(global.armas_sons[i][2]))){
			
				if (!modo)sons[2] = toca_som(som_recc		,1,75,250,,0,.1,1,,30)
				if ( modo)sons[2] = toca_som(snd_lanca_recc	,1,75,250,,0,.1,1,,30)
			
			}
			
			#endregion
			
			#region Pente e outro
			
			#region Variaveis
			
			var cabe = i<array_length(global.armas_mods[0])
			var temmod = cabe and array_length(global.armas_modp[i])>4 and global.armas_sprm[i][0] != 0
			var temspr = temmod and array_length(global.armas_modp[i][4])>0
			var mod_i = mods[4]<0 ? 0 : mods[4]
			var spr_i = modi[4]
			
			var espr = temmod and asset_get_type(global.armas_sprm[i][mod_i]) == asset_sprite and modo = 0 and pode_pente and tem_pente
			
			#endregion
			
			#region Cria pente e outros
			
			#region Pente
			
			if (espr){
				
				seta_part("cria_pente",x,y,[1,1],global.armas_sprm[i][mod_i],c_white,dirp,[5,5],[image_xscale,image_xscale],[1,1],5,["hs",3],spr_i,image_angle)
				
				cabe = i<array_length(global.armas_sprf)
				
				mod_i = mods[4]<0 ? 0 : mods[4]
				espr = cabe and asset_get_type(global.armas_sprf[i][mod_i]) == asset_sprite and tem_pente
				
				if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>6 and asset_get_type(global.armas_sons[i][6]) == asset_sound){ 
	
					sons[6] = toca_som(global.armas_sons[i][6],1,50,250,,0,.1,0,,30)
					refff = 0
					
					tiro = 0
					
				}
				
				pode_pente = 0
				tem_pente = 0
				
			}
			
			#endregion
			
			#region Tira uma bala
			
			if (tiro = municao and global.armas_rext[i]=1){
				
				randomise()
				
				var ind = irandom_range(0,array_length(global.balas_sons)-1)
					
				tiro--
				seta_part("cria_tiro",x,y,[1,1],tiro_spr,c_white,dirt,[tiro_v,tiro_v],[image_xscale*1,image_xscale*1.25],[1,1.25],45,[tiro_v/2,tiro_v/2],0,0)
				
				repeat(1){
					
					toca_som(global.balas_sons[ind],3.0,60,200,,0,.1,1,,30)
					
				}
			}
			
			#endregion
			
			#endregion
			
			#endregion
			
		}
		
		#endregion
		
		recarregando=1
		
	}
	
	#endregion
	
	if (recarregando){
		
		recarregando_timer--
		
		if (recarregando_timer<=0){
			
			var passa = global.armas_rext[i]-global.armas_munc[i] = -1 and global.armas_rext[i]>1 ? 1 : 0 //se ele usa um pente, clip ou qualquer outra coisa que nao seja um por um, ele passa
			var retx = tiro+rext > municao and global.armas_retr[i]>0 ? global.armas_retr[i] : 0
			
			if (!retx){
			
				if (!modo and !passa){ tiro += rext																}
				if ( modo			){ tirg += mung global.shake += 1.5 * global.shakes[global.configs[1][0]]	}
			
			}else{
				
				tiro += retx
				
			}
			
			randomise()
			var alet = cliq = 0 or global.armas_prep[i] != 0 ? 0 : global.armas_cadr[i]
			
			tiro_timer = irandom_range(tiro_tempo,tiro_tempo + alet)
			
			tiro = clamp(tiro,0,municao)
			recarregando_timer = recarregando_tempo
			
			var munt = rext == 1 ? tiro >= municao : tiro >= municao-1
			
			if (!retx){
			
				if (munt or passa){ 
					
					cock = 1
					
					reff = cock
					recarregando=0
				
					pode_pente = 1
					pode_tirof = 1
					tem_pente = 1
				
				}
			}else{
				
				if (tiro >= municao){ 
				
					cock = 1
					reff = cock
					recarregando=0
				
					pode_pente = 1
					pode_tirof = 1
					tem_pente = 1
				
				}
			}
			
			if (modo) recarregando=0
			
			if (munp){
			
				randomise()
			
				var ind = irandom_range(0,array_length(global.balas_sons)-1)
					
				seta_part("cria_tiro",x,y,[munp,munp],tiro_spr,c_white,dirt,[tiro_v,tiro_v],[image_xscale*1,image_xscale*1.25],[1,1.25],45,[tiro_v/2,tiro_v/2],0,0)
			
				repeat(munp){
				
					toca_som(global.balas_sons[ind],3.0,60,200,,0,.1,1,,30)
				
				}
			}
			
			if (i<array_length(global.armas_sons) and array_length(global.armas_sons[i])>3 and (asset_get_type(global.armas_sons[i][3]) == asset_sound or is_array(global.armas_sons[i][3]))){ 
				
				var mod_i = mods[4]
				var spd_lod = mod_i>=0 and is_array(global.armas_mode[i][4]) and array_length(global.armas_mode[i][4])>0 and array_length(global.armas_mode[i][4][mod_i]) > 8 and global.armas_mode[i][4][mod_i][3] = 26 
				
				if (!modo){
					
					if (!retx and !spd_lod	) sons[3] = toca_som(som_recf				,1,75,250,,0,.1,1,,30)
					if ( retx and !spd_lod	) sons[3] = toca_som(snd_win_recf			,1,75,250,,0,.1,1,,30)
					if ( spd_lod			) sons[3] = toca_som(snd_revolvers_speed	,1,75,250,,0,.1,1,,30)
				
				}else{
					
					sons[3] = toca_som(snd_lanca_recf,1,75,250,,0,.1,0,,30) cock = 0
					
				}
				
				if ( modo and !spd_lod){}
			
			}
		}
	}
	
	if (atr and recarregando){
		
		recarregando=0
		recarregando_timer = recarregando_tempo-1
		
		randomise()
		var alet = cliq = 0 or global.armas_prep[i] != 0 ? 0 : global.armas_cadr[i]
		
		tiro_timer = irandom_range(tiro_tempo,tiro_tempo + alet)
			
		rajando_timer = rajadas_tempo
		cock = 1
		
	}
}

reseta_coisas = function(){
	
	if (!global.pause){ 
		
		cano_quente = lerp(cano_quente,0,.035)
		prec = lerp(prec,precin,.1)
		
		if (!rajadas and (array_length(sons)<=3 or !audio_is_playing(sons[3])) and (array_length(sons)<=1 or !audio_is_playing(sons[1]))) tiro_timer--
		rajando_timer -= !global.pause
	
	}
	
	if ((!instance_exists(pai) or global.mods_atualiza - 1 > 0) and !global.pause){
		
		var prec_c = pai.correndo ? max(global.armas_precin[i] * 2,5) : global.armas_precin[i]
		var reca_c = pai.correndo ? global.armas_reca[i] * 1.5 : global.armas_reca[i]
		var deb = keyboard_check_pressed(vk_f2)
		
		canox = 0
		
		for (var p=0;p<array_length(pext);p++){
		
			if (array_length(pext[p]) > 2 and pext[p][0] != 0){
				
				if (deb) show_message([pext[p][0],pext[p]])
				canox += pext[p][0]
			
			}
		}
		
		municao = global.armas_munc[i]
	
		tiro_tempo = global.armas_cade[i]
		prec_menos = global.armas_prec[i]
	
		coix = global.armas_coix[i]
		coiy = global.armas_coiy[i]
	
		dano = global.armas_dano[i]
	
		recarregando_tempo = reca_c
		if (!recarregando) recarregando_timer = recarregando_tempo
	
		cliq = global.armas_cliq[i]
	
		rajadas_tempo = global.armas_raca[i]
		rajadas_total = global.armas_raja[i]
	
		shak = global.armas_shak[i]
	
		bala = global.armas_bala[i]
		rext = global.armas_rext[i]
		peso = global.armas_peso[i]
		baru = global.armas_baru[i]
		precin = prec_c
		//pext = []
		mira_vel = .1
		volu = 1
	
		part_reca = global.armas_part[i][1]
		part_tiro = global.armas_part[i][0]
		part_cock = global.armas_part[i][2]

		som_tiro	= array_length(global.armas_sons[i])>0 ? global.armas_sons[i][0] : 0
		som_cock	= array_length(global.armas_sons[i])>1 ? global.armas_sons[i][1] : 0
		som_recc	= array_length(global.armas_sons[i])>2 ? global.armas_sons[i][2] : 0
		som_recf	= array_length(global.armas_sons[i])>3 ? global.armas_sons[i][3] : 0
		som_jam		= array_length(global.armas_sons[i])>7 ? global.armas_sons[i][7] : global.armas_sons[i][1]
	
		tiro_vel = global.tiros_velo[i]
		tiro_spr = global.tiros_part[i]
	
		shak_giro = global.armas_gira[i]
		trava_qtd = global.armas_trav[i]
		
		fogo_x = 0
		fogo_y = 0
		fogo_ix_mais = 0
		
		mao_spr = global.armas_maos[i][1]
		
	}
	
	if (!global.pause){ 
		
		trava_vida = lerp(trava_vida,0,.06)
		
		if (pai.qtd = 0)	global.mods_atualiza --
		
	}
}

colocando_os_acessorios = function(){
	
	equip = pai.equipado
	
	if (i<array_length(global.armas_mods[0]) and global.mods_atualiza and equip){
	
		for (var m=0;m<array_length(mods);m++){
		
			var mod_i = mods[m]
			var ptmd = array_length(pext)
			
			var cod1 = mod_i>-1 and array_length(global.armas_mode[i][m])>mod_i
			var cod2 = cod1 and is_array(global.armas_mode[i][m][mod_i])
			var cod3 = cod2 and array_length(global.armas_mode[i][m][mod_i])>8
			
			pext[m] = 0
			
			if (cod1 and cod2 and cod3){
				
				var ptm1 = array_length(global.armas_mode[i][m][mod_i])>18 ? global.armas_mode[i][m][mod_i][18] : 0
				var ptm2 = array_length(global.armas_mode[i][m][mod_i])>19 ? global.armas_mode[i][m][mod_i][19] : 0
				var ptm3 = global.armas_modx[i][m][0]
				var ptm4 = global.armas_modx[i][m][1]
				var ptm5 = array_length(global.armas_mode[i][m][mod_i])>21 ? global.armas_mode[i][m][mod_i][21] : 0
			
				var sfxs = global.armas_mode[i][m][mod_i][24]
				var fog	 = global.armas_mode[i][m][mod_i][26]
				var bal	 = global.armas_mode[i][m][mod_i][27]
				var mao	 = global.armas_mode[i][m][mod_i][30]
					
				cliq				+=global.armas_mode[i][m][mod_i][4]
				
				#region Munição
				
				if (global.armas_mode[i][m][mod_i][3] !=26 ){
					
					municao			+=global.armas_mode[i][m][mod_i][5]
				
				}
				
				#endregion
				
				rext				+=global.armas_mode[i][m][mod_i][5]
				dano				+=global.armas_mode[i][m][mod_i][6]
				prec_menos			+=global.armas_mode[i][m][mod_i][7]
				recarregando_tempo	+=global.armas_mode[i][m][mod_i][8]
				coix				+=global.armas_mode[i][m][mod_i][9]
				coiy				+=global.armas_mode[i][m][mod_i][10]
				shak				+=global.armas_mode[i][m][mod_i][11]
				rajadas_total		+=global.armas_mode[i][m][mod_i][12]
				rajadas_tempo		+=global.armas_mode[i][m][mod_i][13]
				tiro_tempo			+=global.armas_mode[i][m][mod_i][14]
				mira_vel			-=global.armas_mode[i][m][mod_i][15]
				peso				+=global.armas_mode[i][m][mod_i][16]
				volu				+=global.armas_mode[i][m][mod_i][17]
				baru				+=global.armas_mode[i][m][mod_i][22]
				part_reca			+=global.armas_mode[i][m][mod_i][23]
				
				#region Novos sons
				
				if (array_length(sfxs)>0){ 
					
					if (array_length(sfxs)>0 and sfxs[0] != 0) som_tiro	=	global.armas_mode[i][m][mod_i][24][0]
					if (array_length(sfxs)>1 and sfxs[1] != 0) som_cock	=	global.armas_mode[i][m][mod_i][24][1]
					if (array_length(sfxs)>2 and sfxs[2] != 0) som_recc	=	global.armas_mode[i][m][mod_i][24][2]
					if (array_length(sfxs)>3 and sfxs[3] != 0) som_recf	=	global.armas_mode[i][m][mod_i][24][3]
				
				}
				
				#endregion
				
				#region Fogo
				
				if (array_length(fog)>0){ 
					
					if (array_length(fog)>0 and fog[0] != 0) fogo_x			=	fog[0]
					if (array_length(fog)>1 and fog[1] != 0) fogo_y			=	fog[1]
					if (array_length(fog)>2 and fog[2] != 0) fogo_ix_mais	=	fog[2]
					
				}
				
				#endregion
				
				#region Tiro
				
				if (array_length(bal)>0){ 
					
					if (array_length(bal)>0 and bal[0] != 0) tiro_spr		=	bal[0]
					if (array_length(bal)>1 and bal[1] != 0) bala			+=	is_string(bal[1]) ? real(bal[1])-bala : bal[1]
					if (array_length(bal)>2 and bal[2] != 0) tiro_vel		+=	bal[2]
					
				}
				
				#endregion
				
				shak_giro			+=global.armas_mode[i][m][mod_i][28]
				trava_qtd			+=global.armas_mode[i][m][mod_i][29]
		
				#region Mão
				
				if (array_length(mao)>0){ 
					
					if (array_length(mao)>0 and mao[0] != 0) mao_spr	=	mao[0]
					if (array_length(mao)>1 and mao[1] != 0) mao_x3		=	mao[1]
					if (array_length(mao)>2 and mao[2] != 0) mao_y3		=	mao[2]
					
				}
				
				#endregion
				
				pext[m]				= [ptm1,ptm2,ptm3,ptm4,ptm5]
				
			}	
		}
	}
	pai.vel -= (peso + peso_ext)
}

inclinando_arma = function(){
	
	var ct = instance_exists(pai) ? pai.controle : 0
	var cn = ct
	
	var tec		= inclina_arma_cima - inclina_arma_baixo
	var tec1p	= usa_controle(controles.arma_c,1,,cn)
	var tec2p	= usa_controle(controles.arma_b,1,,cn)
	var tec1s	= usa_controle(controles.arma_c,2,,cn)
	var tec2s	= usa_controle(controles.arma_b,2,,cn)
	var val = 16
	
	var pes_min = .1 
	var pes_max = .025 
	var pes = pes_min - peso / 20
	
	var som_cmc = array_length(sons) <= 7 or !audio_is_playing(sons[7])
	var som_fim = 1//array_length(sons) < 7 or !audio_is_playing(sons[7])
	
	if (tec1p){ inclina_arma_cima = 1  if (som_cmc){							sons[7] = toca_som(snd_arma_inc_cmc,1,50,230,,,.15,,1,60) } }
	if (tec1s){ inclina_arma_cima = 0  if (som_fim){ audio_stop_sound(sons[7])	sons[7] = toca_som(snd_arma_inc_fim,1,50,230,,,.15,,1,60) } }
	if (tec2p){ inclina_arma_baixo = 1 if (som_cmc){							sons[7] = toca_som(snd_arma_inc_cmc,1,50,230,,,.15,,1,60) } }
	if (tec2s){ inclina_arma_baixo = 0 if (som_fim){ audio_stop_sound(sons[7])	sons[7] = toca_som(snd_arma_inc_fim,1,50,230,,,.15,,1,60) } }
	
	peso_ext = 0
	
	if (abs(tec)){
		
		trava_qtd_ext = trava_qtd * .25
		
		with(pai){
			
			var dir = other.direction - (tec * 90)
			
			var valx = lengthdir_x(val,dir)
			var valy = lengthdir_y(val,dir)
			
			cx4 = lerp(cx4,valx,pes)
			cy4 = lerp(cy4,valy,pes)
			
		}
			
		peso_ext = peso * .5
			
	}else{
			
		with(pai){
			
			var valx = val*0
			var valy = val*0
			
			cx4 = lerp(cx4,valx,pes)
			cy4 = lerp(cy4,valy,pes)
			
		}
	}
}

desenha_trava_arma = function(){
	
	if (travou_arma){
		
		travou_timer += !global.pause
		
		var hs = [fa_left,fa_right]
		var gw = display_get_gui_width()-40
		
		var texto_xesc	= 1
		var texto_yesc	= 1
		
		var texto_margy = 20*texto_yesc
		
		var cor = [image_blend,c_red]
		var tex = ["A arma travou, aperte " + global.controles[controles.arma_r][pai.controle][0][0][global.configs[2][0]] + " ou " + global.controles[controles.arma_e][pai.controle][0][0][global.configs[2][0]],"The gun jammed, press " + global.controles[controles.arma_r][pai.controle][0][0][global.configs[2][0]] + " or " + global.controles[controles.arma_e][pai.controle][0][0][global.configs[2][0]] + " to fix it"]
		
		draw_set_halign	(hs[qtd])
		draw_set_colour	(cor[travou_cor])
		draw_set_font	(fnt_menu)

		draw_text_transformed(20+(gw*qtd),texto_margy*3	,tex[global.configs[2][0]],texto_xesc,texto_yesc,0)
		
		draw_set_halign	(-1)
		draw_set_colour	(-1)
		draw_set_font	(-1)
	
		if (travou_timer > travou_tempo){
			
			travou_timer = 0
			travou_cor =! travou_cor
			
		}
		
	}else{
		
		travou_timer = 0
		
	}
}

dropa_arma = function(){
	
	var drp_tec = usa_controle(controles.arma_drop,0,,cn)
	var extr = cn ? 0 : dropa_arma_tempo
	
	dropa_arma_timer = drp_tec ? dropa_arma_timer + 1 + extr : dropa_arma_timer - 1
	
	if (dropa_arma_timer >= dropa_arma_tempo){
		
		with(pai){
			
			cria_arma(1)
			tem_arma = 0
			
			if (controle = 0) window_set_cursor(cr_arrow)
			equipado = 1
			
		}
		
		exit;
			
	}
	
	dropa_arma_timer = clamp(dropa_arma_timer,0,dropa_arma_tempo)
	
}

desenha_drop = function(){
	
	exit;
	
	var cx = x// + lengthdir_x(sprite_width / 2 * image_xscale,image_angle) + lengthdir_x(sprite_height / 2 * image_xscale,image_angle)
	var cy = y// + lengthdir_y(sprite_width*2,image_angle) + lengthdir_y(sprite_height*2,image_angle)
	
	var desenha_ord = 0
	var tamx = lengthdir_x(sprite_get_width(sprite_index) / 2 * image_xscale,image_angle) + lengthdir_x(sprite_get_width(sprite_index) / 2 * image_xscale,image_angle + 90)
	var tamy = sprite_height
	var posx = cx 
	var posy = cy
	var vd  = dropa_arma_timer
	var vdm = dropa_arma_tempo
	
	var w =  desenha_ord ? tamx / vdm * vd : tamx
	var h = !desenha_ord ? tamy / vdm * vd : tamy
	
	h = clamp(h,0,tamy)
	
	draw_set_colour(c_white)
	
	if (vd > 0) draw_rectangle(min(posx,posx+tamx),posy+(tamy/2)-h,max(posx,posx+tamx),posy+tamy/2,0)
	
	draw_set_alpha(1)
	draw_set_colour(-1)
	
}

#endregion

estado_parado = function(){
	
	mirando()
	recarrega()
	preparando()
	atira()
	inclinando_arma()
	
	estado = estado_parado
	estado_txt = "estado_parado"
	image_index=0
	
	muda_estados()
	
}

estado_atirando = function(){
	
	mirando()
	recarrega()
	preparando()
	atira()
	inclinando_arma()
	
	estado = estado_atirando
	estado_txt = "estado_atirando"
	image_index=1
	
	muda_estados()
	
}

estado_recarregando = function(){
	
	mirando()
	recarrega()
	preparando()
	atira()
	inclinando_arma()
	
	estado = estado_recarregando
	estado_txt = "estado_recarregando"
	image_index=0
	
	muda_estados()
	
}

estado_mirando = function(){
	
	mirando()
	recarrega()
	preparando()
	atira()
	inclinando_arma()
	
	estado = estado_mirando
	estado_txt = "estado_mirando"
	image_index=0
	
	muda_estados()
	
}

#endregion

estado = estado_parado
image_speed=0