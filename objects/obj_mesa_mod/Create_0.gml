randomise()

vida = 100000000

cor		= global.parts_cores[objetos.mesa_mod]
velp	= global.parts_vel	[objetos.mesa_mod]
distc	= global.parts_distc[objetos.mesa_mod]
danos	= global.parts_danos[objetos.mesa_mod]
	
cade_alp = 0
tecla_abrir = ["F"		,gp_face2	]
tecla_texto = ["F"		,"B"		]
tecla_chuta = [vk_space	,gp_face2	]
pai = -4

vai = 0
dano_som = snd_madeira_hit
bate_som = [snd_player_bate_madeira1,snd_player_bate_madeira2,snd_player_bate_madeira3]
			
visao_inicio()

image_index = irandom_range(0,image_number - 1)

abrindo_a_modificacao = function(){
	
	if (global.pause) exit;
	
	if (instance_exists(obj_player)){
		
		cade_alp = clamp(cade_alp,0,1)
	
		var alvo = instance_nearest(x,y,obj_player)
		var cn = alvo.controle
		var dist = distance_to_object(alvo)
		var dist_total = 64
		var tec_a = usa_controle(controles.anda_f,1,,alvo.controle) //!cn ? keyboard_check_pressed(ord(tecla_abrir[cn])) : gamepad_button_check_pressed(0,tecla_abrir[cn])
		var vis = 1//visao(dist_total,"",x,y,point_direction(x,y,alvo.x,alvo.y),alvo,[obj_miniparede],1,1)
		var por = alvo.interacao_obj == id
		
		#region Efetivamente abrindo ela
		
		if (dist<dist_total and por and vis) cade_alp += .05
		if (dist>dist_total or !por or !vis) cade_alp -= .025
				 
		if ((dist<dist_total and por and vis and tec_a) or (vai)){
			
			pai = alvo
			
			var i = pai.armai
			var arm = pai.arma
			var qt = pai.qtd
			
			if (!instance_exists(arm)){
				
				with(obj_player){
					
					controla_arma()
					
					i	= armai
					arm = arma
					qt	= qtd
			
				}
			}
			
			global.controle = cn
			global.mods_atualiza = 5
			global.pause = 2
			obj_camera.roo = 1
			cade_alp = 1
			
			var mo = instance_create_layer(x,y,"Modificacao",obj_mod)
			mo.alp = 1
			mo.pai = pai
			mo.i = i
			mo.mods_atual = []//,0,arm.mods,0,array_length(arm.mods))
			
			if (instance_exists(arm)){ 
				
				array_copy(mo.mods_atual,0,arm.mods,0,array_length(arm.mods))
				vai = 0
				
			}
			
			for (var m=0;m<array_length(global.armas_mods[qt][i]);m++){
			
				var mod_i = global.armas_mods[qt][i][m]
				var ptmd = m
				var ptm1 = array_length(global.armas_mode[i][m])>1 and array_length(global.armas_mode[i][m][mod_i])>18 ? global.armas_mode[i][m][mod_i][18] : 0
				var ptm2 = array_length(global.armas_mode[i][m])>1 and array_length(global.armas_mode[i][m][mod_i])>19 ? global.armas_mode[i][m][mod_i][19] : 0
				var ptm3 = array_length(global.armas_modx[i][m])>1 ? global.armas_modx[i][m][0]: 0
				var ptm4 = array_length(global.armas_modx[i][m])>1 ? global.armas_modx[i][m][1]: 0
				var ptm5 = array_length(global.armas_mode[i][m])>1 and array_length(global.armas_mode[i][m][mod_i])>21 ? global.armas_mode[i][m][mod_i][21] : 0
			
				mo.pext[ptmd]			 =[ptm1,ptm2,ptm3,ptm4,ptm5]
			
			}
			
			if (vai) instance_destroy(mo)
			
		}	
	}
}
	