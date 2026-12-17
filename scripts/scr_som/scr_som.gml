function toca_som(_som,_volume,dismn,dismx,fall = audio_falloff_none,_loop=0,pt = .1,alet = 0,d3 = 1,prioridade = 10,musica = 0){
	
	if (asset_get_type(_som) == asset_sound or is_array(_som)){
		
		randomise()
		
		var som = _som
		var ind = 0
		var pit = 1
		
		if (!is_array(_som)){
			
			som = [_som]
			
		}
		
		if (alet) ind = irandom(array_length(som)-1)
		
		pit = random_range(1-pt,1+pt)
		
		var vol1 = musica = 0 ? _volume/1.75 * (global.configs[0][0] / 50) : _volume/1.75 * (global.configs[0][1] / 50)
		
		var exs = instance_exists(obj_player)
		var ply = exs ? instance_nearest(x,y,obj_player) : -4
		var dis = exs ? distance_to_object(ply) : 0
		var vol2 = dis < dismn or !d3 ? vol1 : dismx / 100 - dis / 100
		var vol_r = clamp(vol2,0,vol1)
		
		if ( d3) return audio_play_sound_at	(som[ind],x,y,0,dismn,dismx,fall,_loop,prioridade,vol_r,,pit	)
		if (!d3) return audio_play_sound	(som[ind],prioridade,_loop,vol_r,,pit							)
		
	}
}
