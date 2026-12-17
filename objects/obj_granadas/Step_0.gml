if (global.pause) exit;

var tmd = array_length(tracejante)

if (!point_in_rectangle(x,y,0,0,room_width,room_height)){
	
	instance_destroy()
	exit
	
}

vel = 13 //global.tiros_velo[i]
var _x =lengthdir_x(vel,image_angle)
var _y =lengthdir_y(vel,image_angle)
var colisao = [[obj_miniparede,obj_mesa_mod],[obj_miniporta],[obj_player,obj_inimigo],[obj_vidro],[obj_pai_zumbi],[obj_miniporta_elevador],[obj_minigrade,obj_miniporta_grade]]
	  
sprite_index = spr_granadas

for (var b=0;b<array_length(colisao);b++){
	
	for (var m = 0;m<array_length(colisao[b]);m++){
		
		var obj = instance_place(x,y,colisao[b][m])
		var col = place_meeting(x,y,colisao[b][m])

		if (col and obj!=pai){
			
			#region Mexendo portas e entre outros
			
			if (variable_instance_exists(obj,"vida") and obj.vida>=0){
				
				var dan = dano
				
				dano-=obj.vida
				obj.vida-=dan
				
			}
			
			tiro_interage(obj,dano)
			
			#endregion
			
			if (!variable_instance_exists(obj,"vida")){
				
				dano=-10
				
			}
			
			#region Morrendo
			
			if (dano<=0){ 
				
				var grd = instance_create_layer(x,y,layer,obj_granadas_exp)
				grd.sprite_index = spr_granada_exp
				grd.direction = image_angle
				grd.image_xscale = 2
				grd.image_yscale = 2
				grd.dano = 100
				audio_play_sound(snd_lanca_tirf,10,0,1)
				global.shake+=75 * global.shakes[global.configs[1][0]]    
				instance_destroy()
				
			}
			#endregion
			
		}
	}
}

x+=_x
y+=_y
