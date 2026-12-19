#region Variaveis

randomise()

cor				= global.parts_cores[objetos.player]
velp			= global.parts_vel	[objetos.player]
distc			= global.parts_distc[objetos.player]
danos			= global.parts_danos[objetos.player]

vermelho		= 0

hspd			=	0
vspd			=	0
				
vel				=	2
vel_m			=	2.1
vel_c			=	2.6

correndo		=	0
correndo_tempo	=	15
correndo_timer	=	correndo_tempo

anda_som_tempo	=	16
anda_som_timer	=	anda_som_tempo

estado			=	0
estado_txt		=	""
				
armai			=	global.arma //irandom_range(0,array_length(global.armas_nome)-1)
arma			=	-4
arma_prox		=	-4
tem_arma		=	1
			
vida_max		=	100
vida			=	vida_max
				
cx				=	0
cy				=	0
					
cx3				=	x
cy3				=	y
					
cx4				=	0
cy4				=	0
					
cd				=	0
cdm				=	0
				
adi				=	0
				
coid			=	0
					
dano			=	0
dano_pai		=	-4
				
colisao			=	[] array_copy(colisao,0,adiciona_na_array(global.colisao_normal,obj_colisao),0,array_length(global.colisao_normal))
colidiu			=	0
			
equipado		=	1
					
controle		=	global.players = 1 ? global.controle : 1
					
qtd				=	global.player_ord
					
interacao_obj	=	-4

mxp = mouse_x
myp = mouse_y
mxp2 = mouse_x
myp2 = mouse_y
mxp3 = 0
myp3 = 0
direc = direction

global.player_ord++

visao_inicio()

timer = 0
fps_real2 = fps_real

#endregion 

#region Sumindo

if (global.player_ord>global.players){ 
	
	instance_destroy()
	exit;
	
}

#endregion

#region Spawn aleatorio

var qtds = 0

while(global.spawn_aleatorio){
	
	if (qtds>60){
		
		x = xstart
		y = ystart
		break;
		
	}
	
	randomise()
	x = irandom_range(16,room_width -16)
	y = irandom_range(16,room_height-16)
	qtds++
	
	if (!place_meeting(x,y,colisao)){
		
		cx3 = x
		cy3 = y
		break;
		
	}
}

#endregion

#region Extras

audio_listener_position(x,y,0)
window_set_cursor(cr_none)

if (!qtd){

	instance_create_layer(x,y,layer			,obj_camera)
	instance_create_layer(x,y,"UI"			,obj_controlador)
	instance_create_layer(x,y,"Particulas"	,obj_cria_particulas)
	instance_create_layer(x,y,"UI"			,obj_pause)
	
	if (global.zumbi) instance_create_layer(x,y,layer,obj_criador)

	display_set_gui_size(1280,720)

}

visao_inicio()

#endregion

#region Metodos

sofrendo_dano = function(){
	
	vermelho--
	vermelho = clamp(vermelho,0,5)
	
	if (vermelho) image_blend = c_red
	
	if (dano){
		
		var dir = instance_exists(dano_pai) ? point_distance(x,y,dano_pai.x,dano_pai.y) : -5
		
		vida-=dano
		vermelho += 3
		
		obj_controlador.vib_e += dano
		obj_controlador.vib_d += dano
		
		global.shakex = dir >-1 ? global.shakex - lengthdir_x(dano * 3,dir) : 0
		global.shakey = dir >-1 ? global.shakey - lengthdir_y(dano * 3,dir) : 0
		
		dano = 0
		
		toca_som(snd_player_hit,.3,100,250,,,.15,,0,100)
			
	}
}

movendo = function(andar=1,equip=1){
	
	#region Vars
	
	var cn = controle
	
	if (cn) gamepad_set_axis_deadzone(0,.2)
	
	var d	= usa_controle(controles.anda_d,0,1,cn)//keyboard_check(ord("D"))
	var a	= usa_controle(controles.anda_e,0,0,cn)//keyboard_check(ord("A"))
	var w	= usa_controle(controles.anda_c,0,0,cn)//keyboard_check(ord("W"))
	var s	= usa_controle(controles.anda_b,0,1,cn)//keyboard_check(ord("S"))
	
	var co	=  usa_controle(controles.anda_co,1			,,cn)					//keyboard_check(ord("S"))
	var co2	= !usa_controle(controles.anda_co,0			,,cn) and global.corrida//keyboard_check(ord("S"))

	var e	= usa_controle(controles.arma_t,1,,cn) //cn ? gamepad_button_check_pressed(0,gp_face4) : keyboard_check_pressed(ord("T"))
	
	var rh	= cn ? gamepad_axis_value(0,gp_axisrh)  : 0
	var rv	= cn ? gamepad_axis_value(0,gp_axisrv)  : 0
	var lh	= cn ? gamepad_axis_value(0,gp_axislh)  : 0
	var lv	= cn ? gamepad_axis_value(0,gp_axislv)  : 0
	
	var mira = usa_controle(controles.arma_m,0,,global.controle)
	
	var cv	= cn ? point_distance(0,0,lh,lv)*vel : 0
	var cd	= cn ? point_direction(0,0,rh		,rv			) : 0
	
	var mx = display_mouse_get_x()
	var my = display_mouse_get_y()
	
	#endregion
	
	#region Trava mira
	
	var difx = abs(mxp - mx) > 300 ? 0 : mxp - mx
	var dify = abs(myp - my) > 300 ? 0 : myp - my
	
	mxp3 = difx
	myp3 = dify
	
	mxp2 -= mxp3
	myp2 -= myp3
	
	var mir = arma = -4 or !instance_exists(arma) or !arma.mira ? [mxp2,myp2] : [mx,my]
	
	var dist = 96
	var dis = point_distance(x,y,mxp2,myp2)
	
	var dir = !cn ? point_direction(x,y,mir[0],mir[1]) : cd

	if (dis > dist){
		
		mxp2 = x + lengthdir_x(dist - 1,dir)
		myp2 = y + lengthdir_y(dist - 1,dir)
		
	}
	
	direc = dir
	
	#endregion
	
	#region Correndo
	
	if (co){
		
		correndo =! correndo
		
	}
	
	#endregion
	
	#region Seta dir 1
	
    if (!controle) direction = point_direction(0,0,(d-a)*vel,(s-w)*vel	)
    
	if ( controle and (abs(rh) + abs(rv)>.7) and !gamepad_button_check(0,gp_shoulderlb)){ 
		
		var inix = mira and instance_exists(arma) ? x : 0
		var iniy = mira and instance_exists(arma) ? y : 0
		var mirx = mira and instance_exists(arma) ? arma.mx : rh
		var miry = mira and instance_exists(arma) ? arma.my : rv
		
		direction = point_direction(inix,iniy,mirx,miry)
		
	}
	
	#endregion
	
	#region Piso Som
	
	if (!anda_som_timer){
		
		randomise()
		
		var obj = instance_place(x,y,global.colisao_materiais_piso)
		var ind = obj != -4 ? achando_na_array(global.colisao_materiais_piso,obj.object_index) : -1
		
		if (ind > -1){
			
			toca_som(global.colisao_materiais_sons[ind],global.colisao_materiais_vol[ind],30,100,,,.35,,0,25)
			
		}
		
		anda_som_timer = irandom_range(anda_som_tempo-3,anda_som_tempo+3)
		
	}
	
	#endregion
	
	#region Andando e parando
	
    if (((d or a or w or s) or (lv > .2 or lh > .2)) and andar){
        
		if (!controle){
		
			hspd = lerp(hspd,lengthdir_x(vel,point_direction(0,0,(d-a)*vel,(s-w)*vel))*!global.pause,.15) 
			vspd = lerp(vspd,lengthdir_y(vel,point_direction(0,0,(d-a)*vel,(s-w)*vel))*!global.pause,.15)
        
			if (!colidiu) anda_som_timer -= 1
			
			if (!difx) mxp3 += hspd
			if (!dify) myp3 += vspd
			
		}else{
		
	        hspd = lerp(hspd,lengthdir_x(cv,point_direction(0,0,lh		,lv			))*!global.pause,.15) 
	        vspd = lerp(vspd,lengthdir_y(cv,point_direction(0,0,lh		,lv			))*!global.pause,.15)
			
			if (!colidiu) anda_som_timer -= cv / vel
			
		}
		
    }else{
		
		hspd = lerp(hspd,0,.1)
		vspd = lerp(vspd,0,.1)
		
		anda_som_timer = anda_som_tempo / 4
		
	}
    
	#endregion

	#region Parando de correr
	
	if (abs(hspd) + abs(vspd) < .25 or co2){
		
		correndo_timer--
		
		if (!correndo_timer or co2){
			
			correndo_timer = correndo_tempo
			correndo = 0
			
		}
	}
	
	#endregion
	
	#region Dir2
	
    if (!controle) direction = direc
    
	#endregion
	
	#region Equipa e desaquipa arma
	
	if (equip){
		
		if (e){ 
			
			equipado=!equipado
			
			if ( equipado and controle = 0) window_set_cursor(cr_none)
			if (!equipado and controle = 0) window_set_cursor(cr_arrow)
			
		}
	}
	
	#endregion
	
	#region Extras
	
	mxp = mx
	myp = my
	
	#endregion
	
}

controla_arma = function(){
	
	if (equipado and tem_arma){
		
		if (!instance_exists(arma)){
		
			arma = instance_create_layer(x,y,"Arma",obj_arma)
			arma.pai = id
			
			with(arma){
				
				cock = 0
				i = pai.armai
				
				qtd = pai.qtd
				
				municao = global.armas_munc[i]
				
				recarregando_timer = global.armas_reca[i]
				recarregando_tempo = global.armas_reca[i]
				rext = global.armas_rext[i]
				
				tiro = municao
				tiro_tempo = global.armas_cade[i]
				tiro_timer = tiro_tempo
				
				rajando_timer = global.armas_raca[i]
				
				prep = global.armas_prep[i]		
				
				prec_menos = global.armas_prec[i]
				precin	 = global.armas_precin[i]
				
				coix = global.armas_coix[i]
				coiy = global.armas_coiy[i]
				
				dano = global.armas_dano[i]
				
				cliq = global.armas_cliq[i]
				
				rajadas_tempo = global.armas_raca[i]
				rajadas_total = global.armas_raja[i]
				
				shak = global.armas_shak[i]
				
				bala = global.armas_bala[i]
				
				baru = global.armas_baru[i]
				
				part_reca = global.armas_part[i][1]
				part_tiro = global.armas_part[i][0]
				part_cock = global.armas_part[i][2]
				
				som_tiro	= array_length(global.armas_sons[i])>0 ? global.armas_sons[i][0] : 0
				som_cock	= array_length(global.armas_sons[i])>1 ? global.armas_sons[i][1] : 0
				som_recc	= array_length(global.armas_sons[i])>2 ? global.armas_sons[i][2] : 0
				som_recf	= array_length(global.armas_sons[i])>3 ? global.armas_sons[i][3] : 0
				som_jam		= array_length(global.armas_sons[i])>7 ? global.armas_sons[i][7] : global.armas_sons[i][1]
	
				sons = array_length(global.armas_sons)>i ? array_create(array_length(global.armas_sons[i]),0) : []
				
				tiro_vel = global.tiros_velo[i]
				tiro_spr = global.tiros_part[i]
				shak_giro = global.armas_gira[i]

				mao_spr = global.armas_maos[i][1]
		
				mods = [] array_copy(mods,0,global.armas_mods[qtd][i],0,array_length(global.armas_mods[qtd][i]))
				modi = [] array_copy(modi,0,global.armas_modi[qtd][i],0,array_length(global.armas_modi[qtd][i]))
				
			}
		
		}else{
			
			var prs_tec = controle ? gamepad_button_check_pressed(0,gp_shoulderrb) or !gamepad_button_check(0,gp_shoulderrb) : mouse_check_button_pressed(mb_left) or !mouse_check_button(mb_left)
	        var cx2 = 8
	        var cy2 = 8
        
			var x1 = x + lengthdir_x(cx2 + 4,direction) 
	        var y1 = y + lengthdir_y(cx2 + 4,direction)
	        var dir = direction + coid
			var canox = 0
			
	        with(arma){
				
				image_xscale += sign(image_xscale) * .75
				
				for (var p=0;p<array_length(pext);p++){
					
					if (array_length(pext[p]) > 2){
						
						canox += pext[p][0] * 2
						
					}
				}
				
				var tmd_x = sprite_get_width (global.armas_sprt[i]) + canox + fogo_x * 2
				var tmd_h = sprite_get_height(global.armas_sprt[i]) + canox + fogo_x * 2
			
				x1 += lengthdir_x(canox,direction) + lengthdir_x(fogo_x * 2,direction)
				y1 += lengthdir_y(canox,direction) + lengthdir_y(fogo_x * 2,direction)
				
				var margx = lengthdir_x(sprite_get_width (global.armas_sprt[i]) / 4,direction)
				var margy = lengthdir_y(sprite_get_width (global.armas_sprt[i]) / 4,direction)
				
				var col = adiciona_na_array(global.colisao_normal,[obj_pai_level,obj_pai_pessoas,obj_pai_zumbi])
				
	            if (place_meeting(x1 - margx,y1 - margy,col)){
                
	                while(place_meeting(x1 - margx,y1 - margy,col) and cx2 > -tmd_x){
                    
	                    x1 = x + lengthdir_x(cx2,dir)
	                    y1 = y + lengthdir_y(cx2,dir)
	                    cx2--
                    
	                }
	            }
				image_xscale = sign(image_xscale)
	        }
        
			cx = lerp(cx,cx2,0.1)
			cy = lerp(cy,cx2,0.1)
        
			cx3 = lerp(cx3,x + lengthdir_x(cx,direction),.25)
			cy3 = lerp(cy3,y + lengthdir_y(cy,direction),.25)
			
			if (prs_tec or !arma.tiro) adi = dir = clamp(dir,90,270) ? -1 : 1
			
	        var ix = !adi ? -1 : 1
			var ang = ix > 0 ? dir : dir+180
			
			if (arma.image_xscale != ix){ 
				
				cd = ang - 3 * ix
			
			}
			
			if (abs(ang-cdm) >  270){
				
				var cd2 = sign(ang-cdm)
				
				cd = ang - 3 * cd2 
				
			}
			
			cd = lerp(cd,ang,0.15)
			
			arma.x = cx3 + cx4
			arma.y = cy3 + cy4
			
			arma.direction = direction + coid
			arma.image_angle = cd
			arma.image_xscale = ix
			
			cdm = ang
			coid = lerp(coid,0,.1)
			
		}
	}else{
		
		cx3 = x
		cy3 = y
		
	}
}

muda_estado = function(an = 1,pa = 1,mo = 1){
	
	var d = usa_controle(controles.anda_d,0,1,controle)//keyboard_check(ord("D"))
	var a = usa_controle(controles.anda_e,0,0,controle)//keyboard_check(ord("A"))
	var w = usa_controle(controles.anda_c,0,0,controle)//keyboard_check(ord("W"))
	var s = usa_controle(controles.anda_b,0,1,controle)//keyboard_check(ord("S"))
	
	var cn = controle
	var lh = cn ? gamepad_axis_value(0,gp_axislh)  : 0
	var lv = cn ? gamepad_axis_value(0,gp_axislv)  : 0
	var cv = cn ? point_distance(0,0,lh,lv) : 0
	
	var ana = (d xor a) or (w xor s)
	var par = !a and !d and !w and !s or cv>.1 
	var mor = vida < 0
	
	var conds = [an and ana		,pa and par		,mo and mor		]
	var estds = [estado_andando	,estado_parado	,estado_morrendo]
	
	for (var e =0 ; e<array_length(conds);e++){
		
		if (conds[e]) estado = estds[e]
		
	}
}

abre_modificacao = function(){
	
	var ct = controle
	var cn = ct
	
	var esc_tec = usa_controle(controles.anda_s,1,,controle)//!cn ? keyboard_check_pressed(vk_escape)	: gamepad_button_check_pressed(0,gp_start) or (gamepad_button_check_pressed(0,gp_face2) and global.pause == 1)
	
	if (esc_tec and !instance_exists(obj_mod)){
		
		global.mods_atualiza = 5
		
		var cursores = [cr_none,cr_arrow]
		
		obj_camera.roo = 0
		global.pause=!global.pause
		obj_pause.pai = id
		
		salvando_idioma()
		
		window_set_cursor(cursores[global.pause])
		
		if ( global.pause) audio_pause_all()
		if (!global.pause) audio_resume_all()
		
		if (!global.zumbi) salvando()
		
	}
}

vendo_tudo = function(){
	
	if (qtd = 0) with(obj_regioes) vendo = 0
	
	var lan = 0
	
	if (instance_exists(arma)){
	
		var mods = arma.mods
		var i = armai
		var deb = keyboard_check_pressed(ord(("L")))
	
		if (i<array_length(global.armas_mods[0])){

			for (var m1=0;m1<array_length(mods);m1++){
			
				if (deb) show_message(global.armas_mode[5][2][mods[2]])
				if (deb) show_message(array_length(global.armas_modn[i]))
				if (deb) show_message(array_length(mods))
				if (deb) if (array_length(global.armas_modn[i][m1])>0) show_message(is_array(global.armas_mode[i][m1][mods[m1]]))
				if (deb) if (array_length(global.armas_modn[i][m1])>0 and is_array(global.armas_mode[i][m1][mods[m1]])) show_message(global.armas_mode[i][m1][mods[m1]][3]=8)
			
				if (array_length(global.armas_modn[i][m1])>0 and is_array(global.armas_mode[i][m1][mods[m1]]) and global.armas_mode[i][m1][mods[m1]][3]=8){
	
					lan = m1+1
	
				}
			}
		}
	}
	
	var obj = obj_camera
	var tmd = obj.cmw / obj.escala / 2
	var raios = !lan ? 15 : 35
	var objs = visao(tmd,"",x,y,direction,obj_regioes,[obj_miniparede,obj_miniporta,obj_regioes],1,,,0,1,1,1,1)
	var is = []
	
	for (var o=0;o<array_length(objs);o++){
		
		if (objs[o].object_index = obj_regioes){
		
			with(objs[o]){
				
				vendo = 1
				is[array_length(is)] = reg
 				
			}
		}
	}
	
	var o = instance_place(x,y,obj_regioes)
	
	if (o){
		
		is[array_length(is)] = o.reg
		o.vendo = 1
		
	}
	
	if (qtd = instance_number(obj_player)-1){
	
		with(obj_regioes){
		
			if (achando_na_array(is,reg)>-1 or (instance_exists(obj_camera) and obj_camera.seg = 1)){ 
			
				vendo = 1
			
			}
		
			var nao_vejo = lan ? .01 : .05
		
			if (!vendo) alp = lerp(alp,1,nao_vejo	)
			if ( vendo) alp = lerp(alp,0,.10		)
	
		}
	}
}

colidindo = function(){
	
	audio_listener_orientation(0,0,1,0,-1,0)
	audio_listener_position(x,y,0)
	
	#region Variaveis
	
	var sw = sprite_width/2
	var sh = sprite_height/2
	var som = 1
	var col_qtd = 7
	
	colidiu--
	colidiu = clamp(colidiu,0,col_qtd)
	
	#endregion
	
	#region Colidindo e movendo
	
	var o = instance_place(x+hspd,y,colisao)
	
	if (o){
		
		if (hspd>0){
			
			x = o.bbox_left - sw
		
		}else{
		
			x = o.bbox_right + sw
		
		}
		
		hspd=0
		if ( variable_instance_exists(o,"bate_som") and som and !colidiu) toca_som(o.bate_som,.5,35,100,,,.25,,0,20)
		som = 0
		colidiu += col_qtd
		
	}
	
	#endregion
	
	#region Movendox
	
	x+=hspd
	
	#endregion
	
	#region Colidindoy
	
	o = instance_place(x,y+vspd,colisao)
	
	if (o){
		
		if (vspd>0){
            
			y = o.bbox_top-sh
		
		}else if (vspd<0){
		
			y = o.bbox_bottom+sh
		
		}
		
		vspd = 0
		if ( variable_instance_exists(o,"bate_som") and som and !colidiu) toca_som(o.bate_som,.5,35,100,,,.25,,0,20)
		som = 0
		colidiu += col_qtd
		
	}
	
	#endregion
	
	#region Movendoy
	
	y+=vspd
	
	#endregion
	
	x = clamp(x,0,room_width )
	y = clamp(y,0,room_height)
	
	arma_prox = instance_exists(obj_arma_item) ? instance_nearest(x,y,obj_arma_item) : -4
	
}

estado_parado = function(){
	
	sofrendo_dano()
	movendo()
	controla_arma()
	
	estado = estado_parado
	estado_txt = "estado_parado"
	vel = correndo ? vel_c : vel_m
	
	muda_estado(,0)
	
}

estado_andando = function(){
	
	sofrendo_dano()
	movendo()
	controla_arma()
	
	estado = estado_andando
	estado_txt = "estado_andando"
	vel = correndo ? vel_c : vel_m
	
	muda_estado(0)
	
}
	
estado_morrendo = function(){
	
	instance_destroy(arma)
	
	if (global.players = 1 or instance_number(obj_player)-1 = 0){
		
		randomise()
		room_restart()
		global.player_ord = 0
		global.mods_atualiza = 2
		armai = irandom_range(0,array_length(global.armas_nome)-1)
		arma = -4
		
		if (global.zumbi){
			
			for (var a=0;a<array_length(global.armas_nome);a++){
			
				global.armas_aval[a] = 1
			
			}
			
			for (var i1=0;i1<2;i1++){
	
				for (var i2=0;i2<array_length(global.armas_modn);i2++){
	
					for (var i3=0;i3<array_length(global.armas_modn[i2]);i3++){
			
						global.armas_mods[i1][i2][i3] = 0
			
					}
				}

				for (var i2=0;i2<array_length(global.armas_modn);i2++){
	
					for (var i3=0;i3<array_length(global.armas_modn[i2]);i3++){
	
						global.armas_modi[i1][i2][i3] = 0
	
					}
				}
			
				for (var i2=0;i2<array_length(global.armas_modn);i2++){
	
					for (var i3=0;i3<array_length(global.armas_modn[i2]);i3++){
	
						for (var i4=0;i4<array_length(global.armas_modn[i2][i3]);i4++){
			
							if (array_length(global.armas_mods[i1][i2][i3])<=i4){
			
								global.armas_moda[i1][i2][i3][i4] = !i4
			
							}
						}
					}
				}
			}
		}
	}
	
	instance_destroy()
	
	exit;
	
}

estado = estado_parado

#endregion
