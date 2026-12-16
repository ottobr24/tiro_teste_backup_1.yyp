
#region Controles

#region Vars

var mou_l	= ["Mouse Esquerdo"	,"LMB"			]
var mou_r	= ["Mouse Direito"	,"RMB"			]

var tec_esp = ["Espaço"			,"Space"		]

var set_c	= ["Seta Cima"		,"Up Arrow"		]
var set_b	= ["Seta Baixo"		,"Down Arrow"	]
var set_d	= ["Seta Esquerda"	,"Left Arrow"	]
var set_e	= ["Seta Direita"	,"Right Arrow"	]
			
var con_c	= ["D-Pad Cima"		,"D-Pad Up"		]
var con_b	= ["D-Pad Baixo"	,"D-Pad Down"	]
var con_e	= ["D-Pad Esquerda"	,"D-Pad Left"	]
var con_d	= ["D-Pad Direita"	,"D-Pad Right"	]

#endregion

#region Controles de vdd

global.controles = 

[

[[[["D"		,"D"		]	,ord("D")	,0]]										,[[["Joystick"		,"Joystick"	]	,gp_axislh		,1]]],							//anda_d
[[[["A"		,"A"		]	,ord("A")	,0]]										,[[["Joystick"		,"Joystick"	]	,gp_axislh		,1]]],							//anda_e
[[[["W"		,"W"		]	,ord("W")	,0]]										,[[["Joystick"		,"Joystick"	]	,gp_axislv		,1]]],							//anda_c
[[[["S"		,"S"		]	,ord("S")	,0]]										,[[["Joystick"		,"Joystick"	]	,gp_axislv		,1]]],							//anda_b
[[[["Shift"	,"Shift"	]	,vk_shift	,0]]										,[[["LS"			,"LS"		]	,gp_stickl		,0]]],							//anda_co
[[[["F"		,"F"		]	,ord("F")	,0]]										,[[["B"				,"B"		]	,gp_face2		,0]]],							//anda_f
[[[ tec_esp					,vk_space	,0]]										,[[["B"				,"B"		]	,gp_face2		,0]]],							//anda_ch
[[[["ESC"	,"ESC"		]	,vk_escape	,0]]										,[[["Start"			,"Start"	]	,gp_start		,0]]],							//anda_s
//			   					   															  ]											
[[[ mou_l					,mb_left	,1]]										,[[["RT"			,"RT"		]	,gp_shoulderrb	,0]]],							//arma_a
[[[ mou_r					,mb_right	,1]]										,[[["LT"			,"LT"		]	,gp_shoulderlb	,0]]],							//arma_m
[[[["G"		,"G"		]	,ord("G")	,0]]										,[[set_e							,gp_padl		,0]]],							//arma_g
[[[["Z"		,"Z"		]	,ord("Z")	,0]]										,[[["R3"			,"R3"		]	,gp_stickr		,0]]],							//arma_l
[[[["E"		,"E"		]	,ord("E")	,0]]										,[[["RB"			,"RB"		]	,gp_shoulderr	,0]]],							//arma_c
[[[["Q"		,"Q"		]	,ord("Q")	,0]]										,[[["LB"			,"LB"		]	,gp_shoulderl	,0]]],							//arma_b
[[[["H"		,"H"		]	,ord("H")	,0]]										,[[set_d							,gp_padr		,0]]],							//arma_e
[[[["R"		,"R"		]	,ord("R")	,0]]										,[[["X"				,"X"		]	,gp_face3		,0]]],							//arma_r
[[[["T"		,"T"		]	,ord("T")	,0]]										,[[["Y"				,"Y"		]	,gp_face4		,0]]],							//arma_t
[[[ set_e					,vk_left	,0]]										,[[set_b							,gp_padd		,0]]],							//arma_at
[[[ set_d					,vk_right	,0]]										,[[set_c							,gp_padu		,0]]],							//arma_pt
[[[["X"			,"X"	]	,ord("X")	,0]]										,[[["B (Segurar)"	,"B (Hold)"	]	,gp_face2		,0]]],							//arma_drop
//								 																									
[[[ set_c					,vk_up		,0]]										,[[set_c							,gp_padu		,0]]],							//menu_c
[[[ set_b					,vk_down	,0]]										,[[set_b							,gp_padd		,0]]],							//menu_b
[[[ set_d					,vk_left	,0]]										,[[set_d							,gp_padl		,0]]],							//menu_e
[[[ set_e					,vk_right	,0]]										,[[set_e							,gp_padr		,0]]],							//menu_d
[[[["Enter","Enter"		]	,vk_enter	,0],[mou_l				,mb_left	,1]]	,[[["A"				,"A"		]	,gp_face1		,0]]],							//menu_a
[[[ mou_l					,mb_left	,1]]										,[[["A"				,"A"		]	,gp_face1		,0]]],							//menu_m
//							   								  ]																				
[[[["Enter","Enter"		]	,vk_enter	,0]]										,[[["A"				,"A"		]	,gp_face1		,0]]],							//mod_a 
[[[mou_l					,mb_left	,1]]										,[[["A"				,"A"		]	,gp_face1		,0]]],							//mod_m 
[[[set_d					,vk_right	,0]]										,[[set_d							,gp_padr		,0]]],							//mod_d 
[[[set_e					,vk_left	,0]]										,[[set_e							,gp_padl		,0]]],							//mod_e 
[[[["Q"		,"Q"		]	,ord("Q")	,0]]										,[[["LB"			,"LB"		]	,gp_shoulderl	,0]]],							//mod_at 
[[[["E"		,"E"		]	,ord("E")	,0]]										,[[["RB"			,"RB"		]	,gp_shoulderr	,0]]],							//mod_pt 
[[[set_c					,vk_up		,0]]										,[[set_c							,gp_padu		,0]]],							//mod_c 
[[[set_b					,vk_down	,0]]										,[[set_b							,gp_padd		,0]]],							//mod_b 
[[[["ESC"	,"ESC"		]	,vk_escape	,0]]										,[[["B"				,"B"		]	,gp_face2		,0],[["Start","Start"]	,gp_start	,0]]],	//mod_s 
[[[tec_esp					,vk_space	,0]]										,[[["Y"				,"Y"		]	,gp_face4		,0]]],							//mod_cm
																																			
[[[["Tab"	,"Tab"		]	,vk_tab		,0]]										,[[["Home"			,"Home"		]	,gp_select		,0]]],							//deb_a

]

#endregion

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
	
	var dmox = device_mouse_x_to_gui(0)
	var dmoy = device_mouse_y_to_gui(0)
	
	if (mox != dmox or moy != dmoy or keyboard_check(vk_anykey) or mouse_check_button_pressed(mb_any)){ 
		
		global.controle = 0
		show_debug_message(["a",get_timer()])
		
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