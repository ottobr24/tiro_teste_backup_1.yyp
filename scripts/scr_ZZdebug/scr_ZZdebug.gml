function debugando_acessorios(){
	
	var ace_qtd = 0
	
	for (var i1=0;i1<array_length(global.armas_mode);i1++){
		
		for (var i2=0;i2<array_length(global.armas_mode[i1]);i2++){
			
			ace_qtd += array_length(global.armas_mode[i1][i2])
			
			for (var i3=0;i3<array_length(global.armas_mode[i1][i2]);i3++){
		
				var ace = global.armas_mode[i1][i2][i3]
				var ace_tmd = array_length(ace)
				
				if (ace_tmd > 8){
					
					show_debug_message([[global.armas_nome[i1],i2,i3],ace				])
					show_debug_message([[global.armas_nome[i1],i2,i3],array_length(ace)	])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[0]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[1]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[2]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[3]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[4]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[5]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[6]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[7]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[8]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[9]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[10]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[11]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[12]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[13]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[14]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[15]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[16]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[17]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[18]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[19]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[20]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[21]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[22]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[23]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[24]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[25]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[26]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[27]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[28]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[29]			])
					show_debug_message([[global.armas_nome[i1],i2,i3],ace[30]			])
					
				}
			}
		}
	}
	
	show_debug_message(ace_qtd)
	
}

function pega_textos_ace(lim = "",comeco = -4){
	
	var tex_obj = global.armas_modn
	var textos = []
	
	for (var i=0;i<array_length(tex_obj);i++){
		
		for (var c = 0;c<array_length(tex_obj[i]);c++){
			
			for (var a = 0;a<array_length(tex_obj[i][c]);a++){
				
				if (string_length(tex_obj[i][c][a]) and achando_na_array(lim,tex_obj[i][c][a]) = -1 and (comeco = -4 or !string_starts_with(tex_obj[i][c][a],comeco))){
					
					var tmd = array_length(textos)
					
					textos[tmd] = tex_obj[i][c][a]
					
				}
			}
		}
	}
	
	clipboard_set_text(textos)
		
}

debugando_acessorios()
pega_textos_ace(adiciona_na_array(global.armas_balas,["Grip","Cores"
													  ,"Mira fixa"
													  ,"Mira ajustável"
													  ,"Silenciador"
													  ,"Nada"
													  ,"Lanterna"
													  ,"Freio de boca"
													  ,"Laser"]),"P")