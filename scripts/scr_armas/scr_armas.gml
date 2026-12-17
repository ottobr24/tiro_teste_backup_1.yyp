function tiro_interage(obj,dan){

	var angt	= other.image_angle
	var meu_i	= other.i
	
	if (object_get_parent(obj.object_index) = obj_pai_level){
	
		with(obj){
			
			var som_minx = variable_instance_exists(id,"som_minx") ? variable_instance_get(id,"som_minx") : 50 
			var som_maxx = variable_instance_exists(id,"som_maxx") ? variable_instance_get(id,"som_maxx") : 250
			var som_vol = variable_instance_exists(id,"som_vol") ? variable_instance_get(id,"som_vol") : 1
			
			if (!variable_instance_exists(id,"vida")) exit;
			if ( variable_instance_exists(id,"dano_som")) toca_som(dano_som,som_vol,som_minx,som_maxx,audio_falloff_exponent_distance_scaled,,.2,,1,25)
			 
			if (vida<=0){ 
			
				obj_controlador.att = 1 
				
				if (existe_variavel("pai",,id) and instance_exists(pai)){
					
					if (achando_na_array(global.portas,pai.object_index)>-1){
					
	                    pai.mudando = 0
						pai.trancado = 0
					
					}
					
					pai.morreu = 1
						
				}
				
				instance_destroy() 
				
			}
		
			image_index = abs(vida-10)/image_number
			image_index = clamp(image_index,-0,image_number-.1)
		
		}
	}
	
	if (existe_variavel("pai",,obj)){
	
		with(obj){
			
			if (instance_exists(pai) and achando_na_array(global.portas,pai.object_index)>-1){
				
				with(pai){
		
					if (dan > 3) trancado = 0
		
					var ang = 180
					var ang_min = id.image_angle-ang+360
					var ang_max = id.image_angle//+ang

					var fo = angt = clamp(angt,min(ang_min,ang_max),max(ang_min,ang_max)) ? dan*2 : -dan*2
		
					if (!trancado) frc += fo
					
				}
			}
		}
	}
}

function tiro_particula(_x,_y,obj,dan){

	var angt = id.image_angle
	var meu_i = id.i
	
	var cor		= existe_variavel("cor"		,,obj)>-1	?			existe_variavel("cor"	,,obj) : c_white
	var velp	= existe_variavel("velp"	,,obj)>-1	? vel *		existe_variavel("velp"	,,obj) : vel
	var distc	= existe_variavel("distc"	,,obj)>-1	?			existe_variavel("distc"	,,obj) : 180
	var dano2	= existe_variavel("danos"	,,obj)>-1	? dan *		existe_variavel("danos"	,,obj) : dan / 2
	
	dano2 = dano2 = 0 ? 0 : max(1,dano2)
	var dano_max = dano2 = 0 ? 0 : dano2 * 1.5
	
	seta_part("cria_parede",_x,_y,[dano2,dano_max],spr_particula_parede,cor,direction,[velp,velp],[2,2.5],[2,2.5],distc,[velp/2,velp/2],0,0)
		
}