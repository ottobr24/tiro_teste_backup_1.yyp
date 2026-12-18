if (att){
	
	var objs = global.colisao_normal

	mp_grid_clear_all(mapa)
	
	for (var o=0;o<array_length(global.colisao_normal);o++){

		instance_activate_object(objs[o])
		mp_grid_add_instances(mapa,global.colisao_normal[o],1)
		
	}
	
	att = 0
	
}

for (var b=0;b<array_length(barulhos);b++){
	
	barulhos[b][2] = lerp(barulhos[b][2],-25,.25)
	
	if (barulhos[b][2]<32 or !instance_exists(barulhos[b][3])) array_delete(barulhos,b,1)
	
}

gamepad_set_vibration(0,vib_e,vib_d)

vib_e = lerp(vib_e,0,.35)
vib_d = lerp(vib_d,0,.35)

if (display_mouse_get_x() >= display_get_width() - 1	) display_mouse_set(10							,display_mouse_get_y()		)
if (display_mouse_get_x() <= 0							) display_mouse_set(display_get_width() - 10	,display_mouse_get_y()		)
if (display_mouse_get_y() >= display_get_height() - 1	) display_mouse_set(display_mouse_get_x()		,10							)
if (display_mouse_get_y() <= 0							) display_mouse_set(display_mouse_get_x()		,display_get_height() - 10	)
