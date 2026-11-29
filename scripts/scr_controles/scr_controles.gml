
#region Controles

global.controles = 

[

[[["D"		,ord("D")			,0]]										,[["Joystick"		,gp_axislh		,1]]],							//anda_d
[[["A"		,ord("A")			,0]]										,[["Joystick"		,gp_axislh		,1]]],							//anda_e
[[["W"		,ord("W")			,0]]										,[["Joystick"		,gp_axislv		,1]]],							//anda_c
[[["S"		,ord("S")			,0]]										,[["Joystick"		,gp_axislv		,1]]],							//anda_b
[[["Shift"	,vk_shift			,0]]										,[["LS"				,gp_stickl		,0]]],							//anda_co
[[["F"		,ord("F")			,0]]										,[["B"				,gp_face2		,0]]],							//anda_f
[[["Espaço"	,vk_space			,0]]										,[["B"				,gp_face2		,0]]],							//anda_ch
[[["ESC"	,vk_escape			,0]]										,[["Start"			,gp_start		,0]]],							//anda_s
//			   					   															  ]										
[[["Mouse esquerdo"	,mb_left	,1]]										,[["RT"				,gp_shoulderrb	,0]]],							//arma_a
[[["Mouse Direito"	,mb_right	,1]]										,[["LT"				,gp_shoulderlb	,0]]],							//arma_m
[[["G"				,ord("G")	,0]]										,[["D-Pad Esquerda"	,gp_padl		,0]]],							//arma_g
[[["Z"				,ord("Z")	,0]]										,[["R3"				,gp_stickr		,0]]],							//arma_l
[[["E"				,ord("E")	,0]]										,[["RB"				,gp_shoulderr	,0]]],							//arma_c
[[["Q"				,ord("Q")	,0]]										,[["LB"				,gp_shoulderl	,0]]],							//arma_b
[[["H"				,ord("H")	,0]]										,[["D-Pad Direita"	,gp_padr		,0]]],							//arma_e
[[["R"				,ord("R")	,0]]										,[["X"				,gp_face3		,0]]],							//arma_r
[[["T"				,ord("T")	,0]]										,[["Y"				,gp_face4		,0]]],							//arma_t
[[["Seta Esquerda"	,vk_left	,0]]										,[["D-Pad Baixo"	,gp_padd		,0]]],							//arma_at
[[["Seta Direita"	,vk_right	,0]]										,[["D-Pad Cima"		,gp_padu		,0]]],							//arma_pt
[[["X"				,ord("X")	,0]]										,[["B"				,gp_face2		,0]]],							//arma_drop
//								 															  ]										
[[["Seta Cima"		,vk_up		,0]]										,[["D-Pad Cima"		,gp_padu		,0]]],							//menu_c
[[["Seta Baixo"		,vk_down	,0]]										,[["D-Pad Baixo"	,gp_padd		,0]]],							//menu_b
[[["Seta Esquerda"	,vk_left	,0]]										,[["D-Pad Esquerda"	,gp_padl		,0]]],							//menu_e
[[["Seta Direita"	,vk_right	,0]]										,[["D-Pad Direita"	,gp_padr		,0]]],							//menu_d
[[["Enter"			,vk_enter	,0],["Mouse esquerdo"	,mb_left	,1]]	,[["A"				,gp_face1		,0]]],							//menu_a
[[["Mouse esquerdo"	,mb_left	,1]]										,[["A"				,gp_face1		,0]]],							//menu_m
//							   								  ]																	
[[["Enter"			,vk_enter	,0]]										,[["A"				,gp_face1		,0]]],							//mod_a 
[[["Mouse esquerdo"	,mb_left	,1]]										,[["A"				,gp_face1		,0]]],							//mod_m 
[[["Seta Direita"	,vk_right	,0]]										,[["Pad Direita"	,gp_padr		,0]]],							//mod_d 
[[["Seta Esquerda"	,vk_left	,0]]										,[["Pad Esquerda"	,gp_padl		,0]]],							//mod_e 
[[["Q"				,ord("Q")	,0]]										,[["LB"				,gp_shoulderl	,0]]],							//mod_at 
[[["E"				,ord("E")	,0]]										,[["RB"				,gp_shoulderr	,0]]],							//mod_pt 
[[["Seta Cima"		,vk_up		,0]]										,[["Pad Cima"		,gp_padu		,0]]],							//mod_c 
[[["Seta Baixo"		,vk_down	,0]]										,[["Pad Baixo"		,gp_padd		,0]]],							//mod_b 
[[["ESC"			,vk_escape	,0]]										,[["B"				,gp_face2		,0],["Start"	,gp_start	,0]]],	//mod_s 
[[["Espaço"			,vk_space	,0]]										,[["Y"				,gp_face4		,0]]],							//mod_cm
																																	
[[["Tab"			,vk_tab		,0]]										,[["Home"			,gp_select		,0]]],							//deb_a

]

#endregion

function usa_controle(tec,segura_pressiona_solta,pos = -1,contr = global.controle){
	
	var gt
	var mt
	var tec2 = global.controles[tec][contr]
	
	var tec_a = global.controles[tec][contr]
	var tec_t = array_length(tec_a)
	var tecs = []
	
	for (var t=0;t<tec_t;t++){
		
		var tec_a2 = global.controles[tec][contr][t][1]
		var tec_m  = global.controles[tec][contr][t][2]
		var tmds = array_length(tecs)
		
		if (tec_m = 0){
			
			if (segura_pressiona_solta = 0) mt = keyboard_check
			if (segura_pressiona_solta = 1) mt = keyboard_check_pressed
			if (segura_pressiona_solta = 2) mt = keyboard_check_released
				
			if (segura_pressiona_solta = 0) gt = gamepad_button_check
			if (segura_pressiona_solta = 1) gt = gamepad_button_check_pressed
			if (segura_pressiona_solta = 2) gt = gamepad_button_check_released
			
		}else{
			
			if (segura_pressiona_solta = 0) mt = mouse_check_button
			if (segura_pressiona_solta = 1) mt = mouse_check_button_pressed
			if (segura_pressiona_solta = 2) mt = mouse_check_button_released
			
			gt = gamepad_axis_value
			
		}
		
		var tec3 = !contr ? mt(tec_a2) : gt(0,tec_a2)
		
		if (tec_m and contr){ 
			
			tec3 *= 1.5
			
			tec3 = clamp(tec3,-1,1)
			
			if (tec3 < 0 and  pos) tec3 = 0
			if (tec3 > 0 and !pos) tec3 = 0
			if (tec3 < 0 and !pos) tec3 =- tec3
				
		}
		
		tecs[tmds] = tec3
		
	}
	
	var sim = achando_na_array(tecs,1) >- 1
	
	return sim
	
}
	
function checa_controle(mox,moy){
	
	var cont  = global.controle
	
	var dmox = mouse_x
	var dmoy = mouse_y
	
	if (mox != dmox or moy != dmoy or keyboard_check(vk_anykey) or mouse_check_button_pressed(mb_any)){ 
		
		global.controle = 0
		
	}
	
	for (var c=0;c<gamepad_button_count(0);c++){
		
		if (gamepad_button_check(0,c)){
			
			global.controle = 1
			break;
			
		}
	}
	
	for (var a=0;a<gamepad_axis_count(0);a++){
		
		if (abs(gamepad_axis_value(0,a)) > .3){
			
			global.controle = 1
			break;
			
		}
	}
	
	if (cont != global.controle) return 1
	
	return 0
	
}