filhos = []

abrindo = 0
abrindo_tempo = 120
abrindo_timer = abrindo_tempo

aberto_tempo = 240
aberto_timer = aberto_tempo
aberto_dist = 64
aberto = 0

checa_tempo = 60
checa_timer = checa_tempo / 2

var qtd = 2
var i = 0

reseta = 1
mexe_som = -4
fim_som = -4
ding_som = -4

morreu = 0

repeat(qtd){
    
    var tmdx = sprite_width
    var tmdy = sprite_width
    
    var margx = tmdx / qtd
    var margy = tmdy / qtd
    
	var x1 = i ? x + lengthdir_x(margx,image_angle) : x 
	var y1 = i ? y + lengthdir_y(margy,image_angle) : y 
	
    var _x = image_angle = 0 ? x1 + (margx * i) : x1
    var _y = image_angle = 0 ? y1 : y1 - (margx * i)
    
	var cima_imx = i ? -1 : 1

    var bloc = cria_minis(_x,_y,obj_miniporta_elevador,qtd,spr_porta_elevador,objetos.elevador)
    
	bloc.cima = i
	bloc.imx_org = image_xscale * cima_imx / qtd
	bloc.image_xscale = bloc.imx_org
	
	filhos[i] = bloc
	
    i++
    
}

abrindo_e_fechando = function(){
	
	if (morreu){ 
		
		if (mexe_som != -4){ obj_controlador.att = 1 audio_stop_sound(mexe_som) mexe_som = -4 }
		if (fim_som  != -4){ audio_stop_sound(fim_som ) fim_som  = -4 }
		if (ding_som != -4){ audio_stop_sound(ding_som) ding_som = -4 }
		
		exit;
	
	}
	
	#region Extra
	
	var objs = [obj_player,obj_pai_zumbi,obj_pai_pessoas]
	
	checa_timer--
	
	#endregion
	
	#region Checa abrir ou fechar
	
	if (!checa_timer and !aberto){
		
		for (var o=0;o<array_length(objs);o++){
			
			var dis = instance_exists(objs[o]) ? instance_nearest(x,y,objs[o]) : 1000000
			var col = distance_to_object(dis)<aberto_dist
			
			if (col){
				
				fim_som = -4
				abrindo = 1
				break;
				
			}
			
			if (o+1 = array_length(objs)){
				
				abrindo = 0
				reseta = 1
				
			}
		}
		
		checa_timer = checa_tempo
		
	}
	
	#endregion
	
	#region Timers e sons
	
	#region Abrindo timer e sons
	
	if (abrindo){
		
		abrindo_timer--
		
		if (abrindo_timer - 25 < 0 and reseta and fim_som = -4 and ding_som = -4){
			
			fim_som = toca_som(snd_elevador_abre_fim,1.1,150,550,,,.025,,,80)
			audio_stop_sound(mexe_som)
			mexe_som = -4
			
		}
		
		if (!abrindo_timer){
			
			aberto = 1
			abrindo_timer = abrindo_tempo
			
		}
	}
	
	#endregion
	
	#region Aberto timer e sons
	
	if (aberto){
		
		aberto_timer--
		
		if (!audio_is_playing(fim_som) and reseta and fim_som != -4 and ding_som = -4){ 
			
			obj_controlador.att = 1
			ding_som = toca_som(snd_elevador_ding,1.4,175,600,,,.025,,,80)
			audio_stop_sound(fim_som)
			fim_som = -4
			reseta = 0
			
		}
		
		if (!aberto_timer){
			
			mexe_som = -4
			fim_som = -4
			ding_som = -4
			aberto = 0
			abrindo = 0
			aberto_timer = aberto_tempo
			abrindo_timer = abrindo_tempo
			
		}
	}
	
	#endregion
	
	#endregion
	
	#region Abrindo e fechando de verdade + sons de fechando
	
	#region Vars
	
	var imx = filhos[0].imx_org
	var qtd = imx / abrindo_tempo
	var fim = .8
	
	#endregion
	
	#region Sons fechando e reseta sons
	
	if (filhos[0].image_xscale > imx * fim and !abrindo and mexe_som != -4 and fim_som = -4){
		
		fim_som = toca_som(snd_elevador_fecha_fim,1.1,150,550,,,.025,,,80)
		audio_stop_sound(mexe_som)
		mexe_som = -4
		ding_som = -4
		obj_controlador.att = 1
		
	}
	
	if (!audio_is_playing(fim_som) and fim_som){
		
		fim_som = -4
		
	}
	
	#endregion
	
	#region Abre e fecha de vdd
	
	for (var f=0;f<array_length(filhos);f++){
		
		imx = filhos[f].imx_org
		qtd = imx / abrindo_tempo
	
		if (abrindo){
			
			if (audio_get_name(mexe_som) != "snd_elevador_abre" and reseta and filhos[0].image_xscale > .2) mexe_som = toca_som(snd_elevador_abre,1.1,150,550,,,.025,,,80)
			filhos[f].image_xscale -= qtd
			
		}else{
			
			if (audio_get_name(mexe_som) != "snd_elevador_fecha" and reseta and fim_som = -4 and filhos[0].image_xscale < imx * fim) mexe_som = toca_som(snd_elevador_fecha,1.1,150,550,,,.025,,,80)
			filhos[f].image_xscale += qtd
			
		}
		
		filhos[f].image_xscale = clamp(filhos[f].image_xscale,min(0,imx),max(imx,0))
		
	}
	
	#endregion
	
	#endregion
	
}
