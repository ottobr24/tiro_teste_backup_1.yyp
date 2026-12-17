if (!dano){
	
	if (!array_length(tracejante)){
		
		instance_destroy()
		ds_list_destroy(atacados)
		
	}
	
	exit;
	
}

if (!point_in_rectangle(x,y,0,0,room_width,room_height)){
	
	instance_destroy()
	exit
	
}

if (global.pause) exit;

var tmd = array_length(tracejante)

if ((x!=xstart or y!=ystart) and place_meeting(x,y,obj_camera)){

	tracejante[tmd][0] = x
	tracejante[tmd][1] = y
	tracejante[tmd][2] = 0

}

var _x =lengthdir_x(vel,image_angle)
var _y =lengthdir_y(vel,image_angle)

x+=_x
y+=_y

var col = place_meeting(x,y,global.parts_tiro)

if (col){
	
	var obj = instance_place(x,y,global.parts_tiro)
	
	if (obj != pai and ds_list_find_index(atacados,obj) = -1){
	
		var b = clamp(achando_na_array(global.parts_tiro,obj.object_index),0,array_length(global.parts_tiro)-1)
	
		#region Criando particulas
	
		var dan = dano
		var angt = image_angle
		var meu_i = i
		
		tiro_particula(x,y,obj,dano * 1.5)
		
		ds_list_add(atacados,obj)
			
		#endregion
	
		#region Mexendo portas e entre outros
	
		if (variable_instance_exists(obj,"vida") and obj.vida>=0 and dan>0){
	
			var dane = variable_instance_exists(obj,"dano")
			var vid = obj.vida
			
			if (dan < vid){
				
				if (!tipo) dano -= vid / tipo + 1
				
				if ( tipo){ 
					
					if (ds_list_size(atacados)>1) dano = -1
					
					dano /= 2
					vel *= .75
				
				}
			}
	
			if (dane = 0) obj.vida-=dan
			
			if (dane = 1){ 
		
				obj.dano+=dan 
				if (variable_instance_exists(obj,"dano_pai")) obj.dano_pai = pai
				if (variable_instance_exists(obj,"dano_ang")) obj.dano_ang = image_angle
				if (variable_instance_exists(obj,"dano_pos")) obj.dano_pos = [x,y]
			
			}
		}
		
		tiro_interage(obj,dan)
		
		#endregion
	
	}
}
