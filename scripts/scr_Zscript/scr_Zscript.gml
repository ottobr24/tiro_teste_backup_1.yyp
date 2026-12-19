#region Variaveis

#region Macros

gamepad_set_axis_deadzone(0,.2)
audio_channel_num(256)

randomise()

global.colisao_normal			= [obj_miniparede,obj_vidro,obj_mesa_mod,obj_colisao,obj_miniporta_elevador,obj_minigrade,obj_miniportao_ferro]
global.colisao_materiais_piso	= [obj_colisao_concreto,obj_colisao_grama]
global.colisao_materiais_sons	= [[snd_player_piso_concreto1,snd_player_piso_concreto2,snd_player_piso_concreto3,snd_player_piso_concreto4,snd_player_piso_concreto5,snd_player_piso_concreto6,snd_player_piso_concreto7],[snd_player_piso_grama1,snd_player_piso_grama2]]
global.colisao_materiais_vol	= [.1,.8]

var colv				= retira_da_array(global.colisao_normal,[obj_colisao])

global.colisao_visao	= adiciona_na_array(colv,obj_miniporta)
global.portas			= [obj_porta,obj_porta_grade,obj_mesa_mod,obj_arma_item]

#endregion

#region Configurações

global.reca_auto = 1
global.corrida = 0
global.mao_desenha = 1
global.configs = [[50,50],[0],[0],[0,0,2]]

global.shakes = [1,.5,0]

#endregion

#region Debugstoc

global.debug = 0

global.cria_inimigos = 0
global.cria_npcs = 1
global.mostra_visao = 1
global.inicio = 1

#endregion

#region Importantes

global.portas_abrir = -4
global.musica_inicia = 0
global.destino = rm_jogo1
global.dinheiro = 1000000

#endregion

#region Controlador

global.zerou = 0
global.rodada = -1
global.capitulo = 0
global.destinos = [rm_jogo1]
global.trilho_ord = 0
global.pause = 0
global.controle = 0
global.mods_atualiza = 5

#endregion

#region Armas

#region Stats e infos

global.armas_nome_tipo = ["Revolver" ,"Pistola","Submetralhadora","Shotgun","Fuzil de assalto","Fuzil"]																																																																																																																													
global.armas_tipo = [0							,0								,0									,0								,1											,1											,1								,1											,1								,2															,2									,2									,2											,2										,1								,3									,3								,3								,3								,3									,4							,4								,4								,4								,4																,4								,4								,4											,4								,4								,4								,4									,5								,5							,5											,5											,5											,5										]
global.armas_nome = ["RT 85"					,"Colt Python"					,"Rhino"							,"M500"							,"M1911"									,"Glock 18"									,"Berreta M9"					,"HK USP"									,"FN FNX 45"					,"Desert Eagle"												,"MP9"								,"Uzi"								,"Mac-10"									,"Kriss Vector"							,"PP-19"						,"M1897"							,"Benelli M1014"				,"A-681"						,"DP-12"						,"Saiga 12"							,"Ak-47"					,"FN Fal"						,"HK G3"						,"AEK-971"						,"AR-15"														,"M4A1"							,"Ak-12"						,"HK416"									,"Bushmaster ACR"				,"Scar-H"						,"XM-7"							,"Imbel IA2"						,"BAR M1918"					,"M1 GARAND"				,"Winchester 1894"							,"Lee Enfield"								,"KAR 98K"									,"M249"									]
global.armas_cliq = [1							,1								,1									,1								,1											,0											,1								,1											,1								,1															,0									,0									,0											,0										,0								,0									,1								,1								,1								,1									,0							,1								,0								,0								,0																,0								,0								,0											,0								,0								,0								,0									,0								,1							,1											,1											,1											,0										]
global.armas_aval = [1							,0								,0									,0								,0											,0											,0								,0											,0								,0															,0									,0									,0											,0										,0								,0									,0								,0								,0								,0									,0							,0								,0								,0								,0																,0								,0								,0											,0								,0								,0								,0									,0								,0							,0											,0											,0											,0										]
global.armas_munc = [5							,6								,6									,5								,8											,18											,16								,16											,16								,8															,31									,51									,33											,31										,64								,6									,9								,2								,14								,10									,31							,21								,21								,31								,31																,31								,31								,31											,31								,21								,21								,31									,21								,10							,14											,10											,5											,201									]
global.armas_dano = [2.5						,4								,4									,8								,2.5										,1.25										,2								,1.5										,2.5							,5															,1.5								,1.5								,1.5										,1.5									,1.5							,5									,5								,7								,4								,4									,5							,6								,6								,3								,3																,3.5							,4								,3.5										,3.5							,6								,5								,3									,6								,5							,6.5										,8											,8.5										,4										]
global.armas_prec = [11							,13								,8									,12								,7											,6.5										,8								,4											,10								,20															,7									,6									,6											,3										,9								,5.5								,6								,12								,8								,12									,10							,8.5							,6.5							,3.5							,6																,5								,6								,4.5										,5								,7.5							,6								,6									,15								,10							,9											,12											,16											,8										]
global.armas_precin=[1							,2								,1									,6								,1											,1											,1								,1											,2								,1															,1									,1									,1											,1										,1								,5									,6								,8								,6								,7									,3							,3								,3								,1								,2																,1								,1								,1											,1								,3								,3								,3									,1								,1							,2											,1											,1											,4										]
global.armas_reca = [30							,30								,30									,45								,60											,60											,60								,60											,90								,120														,45									,55									,30											,60										,60								,30									,45								,20								,45								,60									,75							,75								,90								,90								,60																,75								,90								,90											,90								,90								,90								,60									,140							,120						,20											,60											,75											,30										]
global.armas_recn = [40							,35								,45									,60								,80											,80											,80								,80											,120							,150														,75									,100								,75											,90										,150							,45									,60								,30								,60								,150								,120						,150							,180							,180							,120															,150							,150							,150										,150							,200							,150							,135								,300							,140						,30											,75											,90											,500									]
global.armas_recz = [60							,60								,60									,90								,180										,180										,180							,180										,240							,240														,180								,180								,180										,260									,500							,90									,90								,40								,80								,240								,300						,300							,400							,240							,240															,240							,240							,240										,240							,300							,300							,300								,450							,240						,60											,120										,150										,900									]
global.armas_rext = [1							,1								,1									,1								,7											,17											,15								,15											,15								,7															,30									,50									,32											,30										,63								,1									,1								,1								,1								,9									,30							,20								,20								,30								,30																,30								,30								,30											,30								,20								,20								,30									,20								,10							,1											,5											,5											,200									]
global.armas_retr = [0							,0								,0									,0								,0											,0											,0								,0											,0								,0															,0									,0									,0											,0										,0								,0									,0								,0								,0								,0									,0							,0								,0								,0								,0																,0								,0								,0											,0								,0								,0								,0									,0								,0							,0											,1											,1											,0										]
global.armas_cade = [15							,5								,5									,30								,8											,4											,5								,4											,7								,6															,3									,3									,2											,2										,3								,21									,7								,2								,30								,6									,5							,15								,6								,4								,4																,3								,4								,4											,4								,5								,4								,3									,6								,5							,2											,5											,5											,4										]
global.armas_cadn = [20							,30								,25									,60								,20											,6											,15								,12											,25								,20															,5									,5									,4											,4										,5								,40									,15								,20								,45								,12									,7							,25								,9								,6								,6																,5								,6								,6											,6								,7								,6								,5									,9								,15							,35											,30											,30											,6										]
global.armas_cadr = [0							,0								,0									,7								,3											,1											,2								,2											,3								,7															,0									,0									,0											,0										,0								,3									,5								,0								,3								,5									,0							,2								,1								,0								,0																,0								,0								,0											,1								,0								,0								,0									,0								,3							,2.5										,0											,0											,0										]
global.armas_bala = [1							,1								,1									,1								,1											,1											,1								,1											,1								,1															,1									,1									,1											,1										,1								,4									,4								,5								,4								,4									,1							,1								,1								,1								,1																,1								,1								,1											,1								,1								,1								,1									,1								,1							,1											,1											,1											,1										]
global.armas_raja = [0							,3								,0									,0								,0											,0											,0								,0											,0								,0															,0									,0									,0											,0										,0								,0									,0								,0								,0								,0									,0							,3								,0								,0								,0																,0								,0								,0											,0								,0								,0								,0									,0								,0							,0											,0											,0											,0										]
global.armas_raca = [0							,4								,0									,0								,0											,0											,0								,0											,0								,0															,0									,0									,0											,0										,0								,0									,0								,0								,0								,0									,0							,4								,0								,0								,0																,0								,0								,0											,0								,0								,0								,0									,0								,0							,0											,0											,0											,0										]
global.armas_prep = [1							,1								,1									,1								,-1											,-1											,-1								,-1											,-1								,-1															,-1									,-1									,-1											,-1										,-1								,1									,-1								,1								,2								,-1									,-1							,-1								,-1								,-1								,-1																,-1								,-1								,-1											,-1								,-1								,-1								,-1									,-1								,-1							,1											,1											,1											,-1										]
global.armas_coix = [7							,11								,9									,23								,9											,3											,7								,5											,8								,15															,2									,2.5								,2											,1										,4								,5									,5								,7								,5								,6									,6							,8								,7								,3								,5																,4								,5								,4											,4								,7								,5								,4									,9								,6							,6											,8											,10											,7										]
global.armas_coiy = [6							,9								,8									,21								,8											,3											,7								,5											,7								,13															,2									,2.5								,2											,1										,4								,4									,7								,7								,5								,5									,6							,8								,7								,4								,4																,3								,4								,3											,3								,6								,5								,3									,9								,5							,5											,8											,10											,7										]
global.armas_shak = [5							,5								,4									,14								,6											,3											,4								,3											,7								,16															,3									,3.5								,3											,1.5									,3								,6									,8								,14								,7								,9									,5							,6								,5.5							,3								,5																,4								,4								,3.5										,4								,6								,5								,5									,9								,10							,8											,11											,11											,8										]
global.armas_peso = [.1							,.2								,.2									,.4								,.15										,.12										,.14							,.11										,.25							,.3															,.17								,.33								,.15										,.3										,.35							,.4									,.45							,.2								,.525							,.475								,.45						,.5								,.48							,.45							,.35															,.4								,.45							,.42										,.44							,.45							,.44							,.33								,.6								,.55						,.40										,.55										,.58										,.7										]
global.armas_gira = [.3							,.4								,.35								,2								,.1											,.06										,.04							,.03										,.075							,.5															,.04								,.065								,.1											,.025									,.05							,.25								,.35							,.45							,.375							,.4									,.275						,.4								,.325							,.15							,.225															,.2								,.21							,.2											,.22							,.35							,.25							,.2									,.45							,.5							,.45										,.65										,.65										,.4										]
global.armas_trav = [.35						,.45							,.45								,.45							,.85										,.75										,1								,1											,1.25							,2.5														,.3									,.35								,.3											,.4										,.2								,2									,3								,.4								,4								,5									,.05						,.5								,.4								,.35							,.4																,.5								,.35							,.3											,.4								,.375							,.45							,.35								,.5								,2							,2.5										,.5											,.5											,.8										]
global.armas_sprt = [spr_rt_85					,spr_colt_python				,spr_rhino							,spr_m500						,spr_m1911									,spr_glock									,spr_berreta_m9					,spr_hk_usp									,spr_fnx						,spr_desert_eagle											,spr_mp9							,spr_uzi							,spr_mac_10									,spr_vector								,spr_pp_19						,spr_m1897							,spr_benelli_m1014				,spr_a_681						,spr_dp_12						,spr_saiga_12						,spr_ak_47					,spr_fal						,spr_g3							,spr_aek_971					,spr_ar_15														,spr_m4a1						,spr_ak12						,spr_hk416									,spr_acr						,spr_scarh						,spr_xm8						,spr_imbel_ia2						,spr_bar						,spr_m1_garand				,spr_winchester_1894						,spr_lee_enfield							,spr_kar_98k								,spr_m249								]
global.armas_maox = [[0,0]						,[0,0]							,[0,0]								,[0,0]							,[0,0]										,[0,1]										,[-1,0]							,[0,0]										,[1,0]							,[1,0]														,[0,0]								,[5,0]								,[2,0]										,[0,0]									,[5,0]							,[0,0]								,[0,0]							,[0,0]							,[2,0]							,[4 ,0]								,[0,0]						,[0,0]							,[-1,0]							,[ 2,0]							,[ 2,0]															,[ 0,0]							,[01,0]							,[01,0]										,[-1,0]							,[ 3,0]							,[ 3,0]							,[-1,0]								,[0,0]							,[0,0]						,[0,0]										,[0,0]										,[0,0]										,[0,0]									]
global.armas_maoy = [[0,0]						,[0,0]							,[0,0]								,[0,0]							,[0,0]										,[0,0]										,[0,0]							,[0,0]										,[0,0]							,[0,0]														,[0,0]								,[3,0]								,[1,0]										,[0,0]									,[3,0]							,[0,0]								,[0,0]							,[0,0]							,[0,0]							,[-1,0]								,[0,0]						,[0,0]							,[-2,0]							,[-3,0]							,[-2,0]															,[-2,0]							,[-3,0]							,[-2,0]										,[-2,0]							,[-2,0]							,[-3,0]							,[-2,0]								,[0,0]							,[0,0]						,[0,0]										,[0,0]										,[0,0]										,[0,0]									]
global.armas_maos = [[spr_maot_rt,spr_maor_rt]	,[spr_maot_colt,spr_maor_colt]	,[spr_maot_rhino,spr_maor_rhino]	,[spr_maot_m500,spr_maor_m500]	,[spr_maot_pist,spr_maor_pist]				,[spr_maot_pist,spr_maor_pist]				,[spr_maot_pist,spr_maor_pist]	,[spr_maot_pist,spr_maor_pist]				,[spr_maot_pist,spr_maor_pist]	,[spr_maot_pist,spr_maor_desert]							,[spr_maot_sub,spr_maor_mp9_1]		,[spr_maot_sub,spr_maor_uzi_1]		,[spr_maot_sub,spr_maor_mac_1]				,[spr_maot_vector,spr_maor_vector_1]	,[spr_maot_sub,spr_maor_pp]		,[spr_maot_m1897,spr_maor_m1897]	,[spr_maot_shot,spr_maor_m1014]	,[spr_maot_a681,spr_maor_a681]	,[spr_maot_shot,spr_maor_dp12]	,[spr_maot_shot,spr_maor_saiga]		,[spr_maot_ak,spr_maor_ak]	,[spr_maot_geral,spr_maor_fal]	,[spr_maot_geral,spr_maor_g3]	,[spr_maot_geral,spr_maor_aek]	,[spr_maot_geral,spr_maor_ar]									,[spr_maot_geral,spr_maor_m4]	,[spr_maot_geral,spr_maor_ak12]	,[spr_maot_geral,spr_maor_hk]				,[spr_maot_geral,spr_maor_acr]	,[spr_maot_geral,spr_maor_scar]	,[spr_maot_geral,spr_maor_xm8]	,[spr_maot_geral,spr_maor_ia2]		,[spr_maot_bar,spr_maor_bar]	,[spr_maot_m1,spr_maor_m1]	,[spr_maot_win,spr_maor_win,spr_maor_win_1]	,[spr_maot_lee,spr_maor_lee,spr_maor_lee_1]	,[spr_maot_kar,spr_maor_kar,spr_maor_kar_1]	,[spr_maot_m249,spr_maor_m249			]								]
global.armas_baru = [250						,500							,350								,600							,400										,250										,325							,200										,500							,500														,300								,350								,250										,175									,300							,900								,800							,1250							,850							,1100								,600						,725							,725							,300							,500															,450							,500							,425										,400							,700							,500							,400								,800							,600						,400										,650										,700										,500									]
global.armas_part = [[0,1,0]					,[0,1,0]						,[0,1,0]							,[0,1,0]						,[1,0,0]									,[1,0,0]									,[1,0,0]						,[1,0,0]									,[1,0,0]						,[1,0,0]													,[1,0,0]							,[1,0,0]							,[1,0,0]									,[1,0,0]								,[1,0,0]						,[0,0,1]							,[1,0,0]						,[0,1,0]						,[0,0,2]						,[1,0,0]							,[1,0,0]					,[1,0,0]						,[1,0,0]						,[1,0,0]						,[1,0,0]														,[1,0,0]						,[1,0,0]						,[1,0,0]									,[1,0,0]						,[1,0,0]						,[1,0,0]						,[1,0,0]							,[1,0,0]						,[1,0,0]					,[0,0,1]									,[0,0,1]									,[0,0,1]									,[1,0,0]								]//atirando, recarregando,preparando																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																							
global.tiros_velo = [9							,11								,11									,12								,11											,8											,9								,8											,10								,12															,9									,8.5								,9											,9										,9								,13									,13								,12								,12								,12									,13							,13								,13								,11								,11																,11								,12								,11.5										,11.25							,12								,12								,11									,13								,12.5						,11											,12.5										,14											,14										]    																																																																																																																																																																																																																																													
global.tiros_sprt = [spr_tiro					,spr_tiro						,spr_tiro							,spr_tiro						,spr_tiro									,spr_tiro									,spr_tiro						,spr_tiro									,spr_tiro						,spr_tiro													,spr_tiro							,spr_tiro							,spr_tiro									,spr_tiro								,spr_tiro						,spr_chumbo							,spr_chumbo						,spr_chumbo						,spr_chumbo						,spr_chumbo							,spr_tiro					,spr_tiro						,spr_tiro						,spr_tiro						,spr_tiro														,spr_tiro						,spr_tiro						,spr_tiro									,spr_tiro						,spr_tiro						,spr_tiro						,spr_tiro							,spr_tiro						,spr_tiro					,spr_tiro									,spr_tiro									,spr_tiro									,spr_tiro								]																																																																																																																																																																																																																																														
global.tiros_part = [spr_capsula				,spr_capsula					,spr_capsula						,spr_capsula					,spr_capsula								,spr_capsula								,spr_capsula					,spr_capsula								,spr_capsula					,spr_capsula												,spr_capsula						,spr_capsula						,spr_capsula								,spr_capsula							,spr_capsula					,spr_gauge							,spr_gauge						,spr_gauge						,spr_gauge						,spr_gauge							,spr_capsula				,spr_capsula					,spr_capsula					,spr_capsula					,spr_capsula													,spr_capsula					,spr_capsula_ak					,spr_capsula								,spr_capsula					,spr_capsula					,spr_capsula_xm8				,spr_capsula						,spr_capsula					,spr_capsula				,spr_capsula								,spr_capsula								,spr_capsula								,spr_capsula							]
global.armas_sprm = [[0]						,[0]							,[0]								,[0]							,[spr_m1911_pente_1	,spr_m1911_pente_3	]	,[spr_glock_pente_1	,spr_glock_pente_1	]	,[spr_berreta_m9_pente_1]		,[spr_hk_usp_pente_2,spr_hk_usp_pente_3	]	,[spr_fnx_pente_1	]			,[spr_desert_eagle_pente_2	,spr_desert_eagle_pente_3	]	,[spr_mp9_pente_1	]				,[spr_uzi_pente_1	]				,[spr_mac_10_pente_2,spr_mac_10_pente_3	]	,[spr_vector_pente_1]					,[spr_pp_19_pente	]			,[0]								,[0]							,[0]							,[0]							,[spr_saiga_12_pente_1	]			,[spr_ak_47_pente_1	]		,[spr_fal_pente_1	]			,[spr_g3_pente_1	]			,[spr_aek_971_pente_1	]		,[spr_ar_15_pente_1	,spr_ar_15_pente_3	,spr_ar_15_pente_5	]	,[spr_m4a1_pente_1]				,[spr_ak12_pente	]			,[spr_hk416_pente	,spr_hk416_pente_1	]	,[spr_acr_pente_1]				,[spr_scar_pente_1	]			,[spr_xm8_pente	]				,[spr_imbel_ia2_pente_1	]			,[spr_bar_pente_1	]			,[spr_m1_garand_ping]		,[0]										,[0]										,[0]										,[spr_m249_pente,spr_m249_pente_1	]	]
global.armas_sprf = [[0]						,[0]							,[0]								,[0]							,[0					,0					]	,[0					,0					]	,[0						]		,[0					,0					]	,[0					]			,[0							,0							]	,[0				]					,[0					]				,[0					,0					]	,[0					]					,[0					]			,[0]								,[0]							,[0]							,[0]							,[0						]			,[0					]		,[0					]			,[0					]			,[0						]		,[0					,0					,0					]	,[0				]				,[0					]			,[0					,0					]	,[0				]				,[0					]			,[0				]				,[0						]			,[0					]			,[spr_m1_garand_ping]		,[0]										,[0]										,[0]										,[0				,0					]	]

#endregion
		
#region Modificações

global.armas_mods = []
global.armas_modi = []	
global.armas_moda = []	
	
function ace_seta(){

	#region Vars
	
	#region Vars 

	var a	= global.acessorios
	var tc	= global.textos[texto.acesso][acessorios.ace_cor	]
	var ta	= global.textos[texto.acesso][acessorios.ace_mods	]
	var i	= global.configs[2][0]
	
	#endregion
	
	#region Cors
	
	var a_pret		= tc[acesso_cor.a_pret		][global.configs[2][0]]
	var a_larj		= tc[acesso_cor.a_larj		][global.configs[2][0]]
	var a_m16		= tc[acesso_cor.a_m16		][global.configs[2][0]]
	var a_clas		= tc[acesso_cor.a_clas		][global.configs[2][0]]
	var a_neve		= tc[acesso_cor.a_neve		][global.configs[2][0]]
	var a_seprt		= tc[acesso_cor.a_seprt		][global.configs[2][0]]
	var a_lima		= tc[acesso_cor.a_lima		][global.configs[2][0]]
	var a_camu		= tc[acesso_cor.a_camu		][global.configs[2][0]]
	var a_vedc		= tc[acesso_cor.a_vedc		][global.configs[2][0]]
	var a_bege		= tc[acesso_cor.a_bege		][global.configs[2][0]]
	var a_verd		= tc[acesso_cor.a_verd		][global.configs[2][0]]
	var a_arei		= tc[acesso_cor.a_arei		][global.configs[2][0]]
	var a_arid		= tc[acesso_cor.a_arid		][global.configs[2][0]]
	var a_prtcz		= tc[acesso_cor.a_prtcz		][global.configs[2][0]]
	var a_madn		= tc[acesso_cor.a_madn		][global.configs[2][0]]
	var a_madv		= tc[acesso_cor.a_madv		][global.configs[2][0]]
	var a_brac		= tc[acesso_cor.a_brac		][global.configs[2][0]]
	var a_cinz		= tc[acesso_cor.a_cinz		][global.configs[2][0]]
	var a_mad		= tc[acesso_cor.a_mad		][global.configs[2][0]]
	var a_cinzbr	= tc[acesso_cor.a_cinzbr	][global.configs[2][0]]
	var a_prat		= tc[acesso_cor.a_prat		][global.configs[2][0]]
	var a_ouro		= tc[acesso_cor.a_ouro		][global.configs[2][0]]
	
	#endregion
	
	#region Mods
	
	var tm_ger	= ta[acesso_mod.a_geral		]
	var tm_pen	= ta[acesso_mod.a_pentes	]
	var tm_cor	= ta[acesso_mod.a_coronhas	]
	var tm_mir	= ta[acesso_mod.a_miras		]
	var tm_for	= ta[acesso_mod.a_fores		]
	var tm_con	= ta[acesso_mod.a_conversao	]
	var tm_gat	= ta[acesso_mod.a_gatilho	]
	var tm_gua	= ta[acesso_mod.a_guarda	]
	var tm_bal	= ta[acesso_mod.a_balas		]
	var tm_boc	= ta[acesso_mod.a_bocas		]

	#endregion
	
	#endregion
	
	#region Mods
	
	//salva vidas 1																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																		

	global.armas_modx = [[[],[1,4								]		,[]	,[],[3,1																]	,[],[],[5,2							],[],[],[],[],[],[],[4,2]				]					,[[],[],[],[],[],[],[],[6,2																		],[],[],[],[],[15,1					],[],[-700,0]					]			,[[],[],[],[6,1																	],[],[],[],[8,3																						],[],[],[],[],[15,1					]	,[],[-40,-540]				]				,[[],[2,6]									,[],[],[],[],[],[8,2											],[],[],[],[],[13,2]														,[],[7,4]								],	[[],[4,6]											,[14,1						]												,[],[2,10]															,[],[],[7,2							],[],[],[],[],[],[],[9,1]											]	,[[],[],[13,2															]	,[3,1																]	,[2,6]																,[],[11,3]																															,[8,2						],[],[],[],[],[],[0,2]																	,[6,3]]												,[[],[2,7]															,[14,1]																								,[3,1]																,[1,10								],[],[11,3]																,[8,1						],[],[],[],[],[],[],[7,3]													]	,[[],[],[13,2]																,[2,1]																,[1,9]																			,[],[11,4]																,[6,2											],[],[],[],[],[],[],[4,3]											]	,[[],[],[16,1]																												,[3,1]																	,[2,10]								,[],[13,4]																								,[7,2						],[],[],[],[15,1]																,[9,2]											,[],[5,4]											]	,[[7,4]																		,[],[],[],[2,12]															,[],[],[5,2							],[],[],[],[],[],[],[9,2]]											,[[7,4]																	,[],[16,2]																,[3,1]																,[5,9					]			,[],[11,3]															,[6,2												]	,[],[],[],[],[],[0,2]																	,[9,2]]									,[[],[],[21,3]																,[13,0]																,[8,14					]				,[],[16,6]																															,[10,3]											,[],[],[]	,[],[],[],[0,4]																											,[9,7]]									,[[],[],[15,2]																,[7,0]																,[6,10]																	,[],[]	,[5,2]											,[],[],[],[],[],[0,2]																	,[8,3]]									,[[],[],[22,3]																,[11,2]																,[14,9					]			,[]	,[18,3]																																,[15,3]												,[],[]	,[]	,[],[],[]	,[8,4]]												,[[],[7,9]									,[23,4]											,[11,2]																,[18,7					]				,[],[],[12,4						]	,[]	,[],[],[]	,[19,4]					,[8,3]																												,[-40,-540]					]			,[[],[],[],[],[],[],[],[14,2																								],[],[],[],[],[32,2]					,[],[-40,-540]					]			,[[],[],[],[16,1]																,[],[],[29,4]																														,[15,3																									],[],[],[],[],[],[3,3]																,[13,3]]								,[[],[3,-400]	,[],[],[],[],[],[11,2																								],[],[],[],[],[],[],[15,2]		]							,[[],[]	,[28,2]																							,[18,1]																,[],[],[25,1]																								,[20,2																									],[24,5]																								,[],[],[],[],[]	,[15,3]						]			,[[16,4]																	,[12,8]								,[35,3]																,[18,1]																								,[22,9					]				,[],[27,4]																															,[21,2																									],[],[],[],[],[],[3,4]																			,[23,3]									],[[],[],[],[18,0																																],[21,8					]				,[],[23,4]																																																			,[15,2						],[],[],[20,2																],[24,3												]											,[],[],[-40,-540]					]		,[[12,7]																										,[10,9								],[35,5]																								,[18,3																																																								],[17,10								],[],[25,5]																																														,[15,5						],[],[],[13,5]												,[22,4]													,[30,5]																											,[4,6]																		,[16,6]											]	,[[],[9,6										],[35,2]																,[10,1																],[16,7										],[],[28,3																]	,[17,2						],[],[],[]	,[24,3]											,[30,2]															,[3,4]																		,[13,2]									]	,[[],[],[32,3]																								,[16,0]																																,[21,8								],[],[],[15,2						],[],[],[],[],[],[],[14,3]]									,[[14,5]																										,[12,6]										,[33,2]																								,[15,1]																																									,[19,7																													],[],[26,4]																																												,[18,4]																	,[28,2]																									,[31,4]																																	,[],[],[24,3]																														,[4,4]																										,[-40,-540]					]			,[[],[9,7]									,[30,3]																								,[13,2]																																	,[17,7]										,[27,3]																								,[20,3]																																			,[15,3						],[21,2]																								,[],[],[],[23,3]								,[4,4]																	,[14,4]								]	,[[],[10,6]									,[33,3]																								,[14,1]																																									,[18,7]									,[],[21,4]																															,[16,2											],[23,1]																								,[],[],[22,3														],[],[4,4																																				]	,[17,3]				]					,[[]	,[10,7]									,[29,3]																,[15,1]																																	,[19,8]																		,[27,3]																								,[22,3]																													,[18,3						],[23,2]																																,[29,2]																								,[],[],[25,3]																										,[3,4]																	,[16,3]									],[[11,5]																	,[8,7]									,[29,2]																								,[15,1]																																																			,[16,8]									,[],[20,4]																																					,[14,3]																					,[23,1]																																,[31,4	]															,[],[],[22,3]																																						,[2,4																											]	,[12,4]									]	,[[]	,[]	,[33,3]																,[16,1]																																	,[19,8									]	,[]	,[23,4]																																												,[18,3						],[25,2]																																,[],[],[],[]	,[]	,[17,4]									],[[]	,[12,7]									,[33,1]																								,[17,0]																																,[21,7]									,[29,3]																								,[25,3]																														,[19,1						],[24,0]																																,[],[],[],[27,1]									,[5,3]										,[16,2]								],[[]	,[],[31,2]																								,[15,1]																								,[16,8					]							,[],[26,4]																										,[14,3						],[23,1]																																,[],[],[],[],[5,3]																		,[-40,-540]							],[[]	,[]	,[35,2]																	,[16,1]																	,[18,6					]			,[]	,[23,4]																,[19,2						]	,[],[],[],[]	,[]	,[],[-40,-540]				]		,[[]	,[]	,[33,1]											,[16,0]											,[],[],[]	,[11,1						]	,[],[],[],[]	,[],[]	,[-40,-540]					],[[]	,[]	,[],[19,0]								,[]	,[],[]	,[15,2						],[],[],[]	,[],[],[]	,[-40,-540]					]	,[[]	,[]	,[35,1]													,[21,0]														,[],[]	,[]	,[12,1						]	,[],[],[],[]	,[]	,[],[-40,-540]					],[[]	,[]	,[33,2]													,[19,1]									,[],[]	,[],[15,1						]	,[]	,[],[],[]	,[],[]	,[-40,-540]					],[[]	,[]	,[33,5]										,[16,4]																									,[17.5,11]										,[]	,[21.5,9]																				,[15,6						]	,[26,5]																										,[],[],[],[]	,[]	,[-40,-540]					]]
	global.armas_modn = [[[],[tm_ger[acesso_geral.ag_grip][i]	]		,[]	,[],[tm_pen[acesso_pentes.ap_um][i],tm_pen[acesso_pentes.ap_speed][i]	]	,[],[],[".38 Special"				],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]]		,[[],[],[],[],[],[],[],[".357 Magnum"				,".38 Special"			,".38 Special +P"	],[],[],[],[],["6\"","8\""			],[],[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[],[],[tm_ger[acesso_geral.ag_miraf][i],tm_ger[acesso_geral.ag_miraa1][i]	],[],[],[],[".357 Magnum"							,".38 Special"			,".44 Magnum"			],[],[],[],[],["4\"","6\""			]	,[],[tm_ger[acesso_geral.ag_cores][i]]]		,[[],[tm_ger[acesso_geral.ag_grip][i]]		,[],[],[],[],[],[".500 Special"				,".500 S&W"			],[],[],[],[],["\"10.5"			,"\"7.5"			,"\"4"]					,[],[tm_ger[acesso_geral.ag_cores][i]]	],	[[],[tm_ger[acesso_geral.ag_grip][i]]				,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]		]	,[],[tm_pen[acesso_pentes.ap_7][i],tm_pen[acesso_pentes.ap_15][i]]	,[],[],[".45 ACP"					],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]				]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]	]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]	]	,[tm_pen[acesso_pentes.ap_17][i],tm_pen[acesso_pentes.ap_22][i]]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_lant][i],tm_for[acesso_fore.af_pente][i],tm_for[acesso_fore.af_rk][i]]	,["9x19mm"					],[],[],[],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_cor[acesso_coronha.acr_estend][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]				,[[],[tm_ger[acesso_geral.ag_cores][i]]								,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_ger[acesso_geral.ag_pente][i]	],[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i]]	,[".40 S&W"					],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cor][i]]						]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_pen[acesso_pentes.ap_15][i]		,tm_pen[acesso_pentes.ap_22][i]]		,[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i]]	,["9x19mm",".45 ACP"							],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]				]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i]		,tm_boc[acesso_boca.ab_sile][i]]			,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]		,[tm_pen[acesso_pentes.ap_15][i]]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[".45 ACP"					],[],[],[],[tm_ger[acesso_geral.ag_nada][i]	,tm_boc[acesso_boca.ab_rosca][i]]	,[tm_ger[acesso_geral.ag_cores][i]]				,[],[tm_ger[acesso_geral.ag_cores][i]]				]	,[[tm_con[acesso_convers.acv_semi][i],tm_con[acesso_convers.acv_auto][i]]	,[],[],[],[tm_pen[acesso_pentes.ap_7][i],tm_pen[acesso_pentes.ap_11][i]]	,[],[],[".50 AE"					],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]]				,[[tm_gat[acesso_gatilho.ag_pad][i]	,tm_gat[acesso_gatilho.ag_suav][i]]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_ger[acesso_geral.ag_pente][i]]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_rk][i]]	,["9mm"							,"10mm Auto"		]	,[],[],[],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_cor[acesso_coronha.acr_estend][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_ger[acesso_geral.ag_pente][i]	]	,[],[tm_ger[acesso_geral.ag_nada][i]							,tm_for[acesso_fore.af_afg][i],tm_ger[acesso_geral.ag_laser][i]]	,["9mm",".45 ACP"]								,[],[],[]	,[],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_cor[acesso_coronha.acr_tatica][i],tm_cor[acesso_coronha.acr_madeira][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_pen[acesso_pentes.ap_32][i]	,tm_pen[acesso_pentes.ap_40][i]]	,[],[]	,["9mm",".45 ACP"]								,[],[],[],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_cor[acesso_coronha.acr_estend][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_ger[acesso_geral.ag_pente][i]]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_rk][i],tm_for[acesso_fore.af_afg][i]]										,["9mm",".45 ACP"]									,[],[]	,[]	,[],[],[]	,[tm_ger[acesso_geral.ag_cores][i]]]				,[[],[tm_ger[acesso_geral.ag_grip][i]]		,["9\"",tm_boc[acesso_boca.ab_sile][i]]			,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i]]	,[tm_ger[acesso_geral.ag_pente][i]	]	,[],[],["7.62x25 Tok"				]	,[]	,[],[],[]	,["9\"","13.5\""]		,[tm_cor[acesso_coronha.acr_estend][i],tm_cor[acesso_coronha.acr_retrai][i],tm_cor[acesso_coronha.acr_tatica][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[],[],[],[],[],[],[tm_bal[acesso_balas.abl_buck][i],tm_bal[acesso_balas.abl_slug][i],tm_bal[acesso_balas.abl_bird][i]	],[],[],[],[],["20\"","30\""]			,[],[tm_ger[acesso_geral.ag_cores][i]]	]	,[[],[],[],[tm_ger[acesso_geral.ag_miraa1][i],tm_mir[acesso_miras.am_red][i]]	,[],[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_rk][i],tm_for[acesso_fore.af_afg][i]]									,[tm_bal[acesso_balas.abl_buck][i],tm_bal[acesso_balas.abl_slug][i],tm_bal[acesso_balas.abl_bird][i]	],[],[],[],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_pen[acesso_pentes.ap_mun][i]]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[],[""]		,[],[],[],[],[],[tm_bal[acesso_balas.abl_buck][i],tm_bal[acesso_balas.abl_slug][i],tm_bal[acesso_balas.abl_bird][i]	],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]]		,[[],[]	,[tm_boc[acesso_boca.ab_dp1][i],tm_boc[acesso_boca.ab_dp2][i],tm_boc[acesso_boca.ab_dp3][i]]	,[tm_ger[acesso_geral.ag_miraa1][i],tm_mir[acesso_miras.am_red][i]]	,[],[],[tm_ger[acesso_geral.ag_nada][i]	,tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_bal[acesso_balas.abl_buck][i],tm_bal[acesso_balas.abl_slug][i]	,tm_bal[acesso_balas.abl_bird][i]	],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[],[],[],[],[]	,[tm_ger[acesso_geral.ag_cores][i]	]]	,[[tm_con[acesso_convers.acv_semi][i],tm_con[acesso_convers.acv_auto][i]]	,[tm_ger[acesso_geral.ag_grip][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i],tm_mir[acesso_miras.am_red][i],tm_mir[acesso_miras.am_holo][i]]	,[tm_ger[acesso_geral.ag_pente][i]	]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_ger[acesso_geral.ag_laser][i]]	,[tm_bal[acesso_balas.abl_buck][i],tm_bal[acesso_balas.abl_slug][i],tm_bal[acesso_balas.abl_bird][i]	],[],[],[],[],[],[tm_cor[acesso_coronha.acr_estend][i],tm_cor[acesso_coronha.acr_retrai][i]]	,[tm_ger[acesso_geral.ag_cores][i]]		],[[],[],[],[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_red][i],tm_mir[acesso_miras.am_1P87][i],tm_mir[acesso_miras.am_acog][i]	],[tm_ger[acesso_geral.ag_pente][i]]	,[],[tm_ger[acesso_geral.ag_nada][i]					,tm_ger[acesso_geral.ag_gran][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_ger[acesso_geral.ag_laser][i]]								,["7.62x39mm"				],[],[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_pica2][i]	],[tm_ger[acesso_geral.ag_nada][i]						,tm_ger[acesso_geral.ag_pica2][i]	]	,[],[],[tm_ger[acesso_geral.ag_cores][i]]]	,[[tm_con[acesso_convers.acv_raja][i],tm_con[acesso_convers.acv_semi][i],tm_con[acesso_convers.acv_auto][i]]	,["Grips"							],[tm_ger[acesso_geral.ag_nada][i]	,tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_mir[acesso_miras.am_alcafn][i],tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_l2a2][i],tm_mir[acesso_miras.am_red][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_teles][i]	],[tm_ger[acesso_geral.ag_pente][i]		],[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_gran][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_ger[acesso_geral.ag_laser][i]]								,["7.62x51 NATO"			],[],[],[a_mad,tm_ger[acesso_geral.ag_pica1][i]]			,[a_mad,tm_ger[acesso_geral.ag_pica1][i]]				,["18\""								,"14\""								,"21\""							]	,[tm_cor[acesso_coronha.acr_pesada][i],tm_cor[acesso_coronha.acr_dobra][i]]	,[tm_ger[acesso_geral.ag_cores][i]]				]	,[[],["Grips"									],[tm_ger[acesso_geral.ag_nada][i]	,tm_boc[acesso_boca.ab_sile][i]	]	,[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_hkg][i]	],[tm_ger[acesso_geral.ag_pente][i]			],[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_bipe][i]	]	,["7.62x51 NATO"			],[],[],[]	,[tm_gua[acesso_guarda.agm_guarda][i]]			,["18\""								,"12\""				]	,[tm_ger[acesso_geral.ag_miraf][i],tm_cor[acesso_coronha.acr_retrai][i]]	,[tm_ger[acesso_geral.ag_cores][i]]		]	,[[],[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa2][i],tm_mir[acesso_miras.am_red][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i]]	,[tm_ger[acesso_geral.ag_pente][i]	],[],[],["5.45x39mm"				],[],[],[],[],[],[],[tm_ger[acesso_geral.ag_cores][i]]]		,[[tm_con[acesso_convers.acv_auto][i],tm_con[acesso_convers.acv_raja][i],tm_con[acesso_convers.acv_semi][i]]	,[tm_ger[acesso_geral.ag_grip][i]]			,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i]	,tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_alca][i],tm_mir[acesso_miras.am_teles][i]]	,[tm_pen[acesso_pentes.ap_30][i],tm_pen[acesso_pentes.ap_40][i],tm_pen[acesso_pentes.ap_20][i]							],[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_ger[acesso_geral.ag_laser][i]]														,["5.56x45mm NATO"			,".300 ACC Blackout","7.62x39"]				,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_mag3][i],tm_ger[acesso_geral.ag_laser][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i],tm_for[acesso_fore.af_bipe][i]]		,[],[],["16\"","13.5\"","20\""]																										,[tm_ger[acesso_geral.ag_miraf][i],tm_ger[acesso_geral.ag_ajust][i],tm_cor[acesso_coronha.acr_leve][i]]		,[tm_ger[acesso_geral.ag_cores][i]]	]	,[[],[tm_ger[acesso_geral.ag_grip][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i]	,tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_alca][i]]	,[tm_ger[acesso_geral.ag_pente][i]]			,[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_ger[acesso_geral.ag_gran][i]]					,["5.56x45mm NATO"			],[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag4][i],tm_ger[acesso_geral.ag_laser][i]]	,[],[],[],[tm_ger[acesso_geral.ag_cano][i]]		,[tm_ger[acesso_geral.ag_ajust][i],tm_ger[acesso_geral.ag_tatic][i]]	,[tm_ger[acesso_geral.ag_cores][i]]	]	,[[],[tm_ger[acesso_geral.ag_grip][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i]	,tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_pk][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_alca][i]	]	,[tm_ger[acesso_geral.ag_pente][i]]		,[],[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i]]									,["5.45x39mm"				,"7.62x39mm"		],[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag3][i],tm_ger[acesso_geral.ag_laser][i]]	,[],[],[tm_ger[acesso_geral.ag_pica2][i]			,a_mad			],[],[tm_cor[acesso_coronha.acr_normal][i],tm_cor[acesso_coronha.acr_leve][i],tm_cor[acesso_coronha.acr_ajust][i],tm_cor[acesso_coronha.acr_madeira][i]	]	,[tm_ger[acesso_geral.ag_cores][i]]]	,[[]	,[tm_ger[acesso_geral.ag_grip][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i]	,tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_prisma][i],tm_mir[acesso_miras.am_alca][i]]	,[tm_pen[acesso_pentes.ap_30][i],tm_pen[acesso_pentes.ap_60][i]]			,[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i]]							,["5.56x45mm NATO"			],[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag4][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[],[],["14.5\""							,"16.5\""							,"20\""]							,[tm_ger[acesso_geral.ag_coron][i],tm_cor[acesso_coronha.acr_leve][i]]	,[tm_ger[acesso_geral.ag_cores][i]]		],[[tm_con[acesso_convers.acv_auto][i],tm_con[acesso_convers.acv_semi][i]]	,[tm_ger[acesso_geral.ag_grip][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_alca][i],tm_mir[acesso_miras.am_teles6x][i],tm_mir[acesso_miras.am_teles410x][i]]	,[tm_pen[acesso_pentes.ap_30][i]]		,[],[tm_ger[acesso_geral.ag_nada][i]	,tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i]						,tm_ger[acesso_geral.ag_gran][i]]	,["5.56x45mm NATO"			,"6.8 Remington SPC",".300 ACC Blackout","7.62x39"]			,[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag5][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_bipe][i]]	,[],[],["14.5\""							,"10.5\""							,"16.5\""								,"18\""									]	,[tm_cor[acesso_coronha.acr_normal][i],tm_cor[acesso_coronha.acr_dobra][i],tm_cor[acesso_coronha.acr_pesada][i]	]	,[tm_ger[acesso_geral.ag_cores][i]]		]	,[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_miraa1][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_prisma][i],tm_mir[acesso_miras.am_teles][i]]	,[tm_ger[acesso_geral.ag_pente][i]		]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i],tm_for[acesso_fore.af_bipe][i],tm_ger[acesso_geral.ag_gran][i]]						,["7.62x51 NATO"			],[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_mag4][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[],[],[],[]	,[]	,[tm_ger[acesso_geral.ag_cores][i]]		],[[]	,[tm_ger[acesso_geral.ag_grip][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i],tm_mir[acesso_miras.am_teles][i]]	,[tm_ger[acesso_geral.ag_pente][i]]		,[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_afg][i],tm_for[acesso_fore.af_rk][i]]								,["6.8x51mm"				],[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag5][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[],[],[],[tm_ger[acesso_geral.ag_cano][i]]			,[tm_ger[acesso_geral.ag_coron][i]]			,[tm_ger[acesso_geral.ag_cores][i]]	],[[]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_boc[acesso_boca.ab_sile][i]]	,[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i]]	,[tm_ger[acesso_geral.ag_pente][i]				]	,[],[tm_ger[acesso_geral.ag_nada][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]			,["5.56x45mm NATO"			],[tm_ger[acesso_geral.ag_nada][i],tm_mir[acesso_miras.am_mag5][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]	,[],[],[],[],[tm_cor[acesso_coronha.acr_normal][i],tm_cor[acesso_coronha.acr_dobra][i]]	,[tm_ger[acesso_geral.ag_cores][i]]	],[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]		,[tm_ger[acesso_geral.ag_miraa2][i],tm_mir[acesso_miras.am_teles8x][i]]	,[tm_ger[acesso_geral.ag_pente][i]]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_for[acesso_fore.af_bipe][i]]	,[".30-06 Springfield"		]	,[],[],[],[]	,[]	,[],[tm_ger[acesso_geral.ag_cores][i]]				]		,[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_ger[acesso_geral.ag_gran_m7][i]]	,[tm_ger[acesso_geral.ag_miraa2][i],tm_mir[acesso_miras.am_teles10x][i]]	,[],[],[]	,[".30-06 Springfield"		]	,[],[],[],[]	,[],[]	,[tm_ger[acesso_geral.ag_cores][i]]					],[[]	,[]	,[],[tm_ger[acesso_geral.ag_miraf][i],tm_ger[acesso_geral.ag_miraa2][i]]	,[]	,[],[]	,[".30-30 Winchester"		],[],[],[]	,[],[],[]	,[tm_ger[acesso_geral.ag_cores][i]]					]	,[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_freio][i],tm_ger[acesso_geral.ag_gran][i]]		,[tm_ger[acesso_geral.ag_miraf][i],tm_ger[acesso_geral.ag_miraa2][i],tm_mir[acesso_miras.am_teles8x][i]]	,[],[]	,[]	,[".303 British"			]	,[],[],[],[]	,[]	,[],[tm_ger[acesso_geral.ag_cores][i]]					],[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i],tm_ger[acesso_geral.ag_gran_m7][i]]			,[tm_ger[acesso_geral.ag_miraf][i],tm_mir[acesso_miras.am_teles9x][i]]	,[],[]	,[],["7.92x57mm Mauser"			]	,[]	,[],[],[]	,[],[]	,[tm_ger[acesso_geral.ag_cores][i]]					],[[]	,[]	,[tm_ger[acesso_geral.ag_nada][i],tm_boc[acesso_boca.ab_sile][i]]						,[tm_ger[acesso_geral.ag_miraa1][i]		,tm_mir[acesso_miras.am_red][i],tm_mir[acesso_miras.am_holo][i],tm_mir[acesso_miras.am_acog][i]]									,[tm_pen[acesso_pentes.ap_200][i],tm_pen[acesso_pentes.ap_100][i]]								,[]	,[tm_for[acesso_fore.af_bipe][i],tm_for[acesso_fore.af_rk][i],tm_for[acesso_fore.af_tripe][i]]																,["5.56x45mm NATO"			]	,[tm_ger[acesso_geral.ag_miraf][i],tm_ger[acesso_geral.ag_laser][i],tm_ger[acesso_geral.ag_lant][i]]																			,[],[],[],[]	,[]	,[tm_ger[acesso_geral.ag_cores][i]]					]]
	//0 conversao, 1 grip,2 boca do cano, 3 mira, 4 pente,5 meio cano,6 guarda mao ,7 calibre,8	cima cano,9 cima cano2,10 picatinny extra meio,11 picatinny extra cano	,	12 cano,13 coronha,14 skin																																																																																																																																																																																																																				,ca																										 	 																								]																																					  																											,ca,[]																																														,[]								,c						a																																																					,ca																						  																										,[]							,ca																																																																																																																					,ca																			,ca,[]																																																																	,ca												,ca,[]																																																																,ca									,ca																																																																																	,ca											,ca,[]																																																	,[]																													,ca			,ca																				,ca,[]																																																																																																																																																									 						,ca																																																																																																																									  ]																				,																																																						,ca							,ca,[]																																																										[]																																										,ca,[]																																																																																																	,ca,[]																									,ca,[]									]	]	]	]																																																																																																																																																																													,ca,[]																																																																																																																																																																																													]																																																																																																							,ca,[]																																																																																																																																																																																																																																																																																																																																																																																		]																	  																																																																																																																													,						,						,																																							 																					,ca																		,																																																																																																																																																 																					,ca																																																																																																																																																																									,						,																																													 													 												,ca,[]																																																																																								,																																																													 																						,ca																																																												 																																																																																																			   																	,ca,[]																																																																										]									]														]													,ca,[]																																																																																																																																																																																 															,ca				]																																																]																																																																																																																																																																							 								 																																																																																																				  																																																																																																																																																																																																																																																																																																																																																											
	global.armas_modp = [[[],[spr_rt_85_grip2					]		,[]	,[],[0			,spr_rt_85_pente										]	,[],[],[0							],[],[],[],[],[],[],[spr_rt_85_cor		]	]				,[[],[],[],[],[],[],[],[0,0,0																	],[],[],[],[],[0,spr_colt_cano		],[],[spr_colt_python		]	]			,[[],[],[],[0,spr_rhino_mira													],[],[],[],[0,0,0																					],[],[],[],[],[0,spr_rhino_cano		]	,[],[spr_rhino				]	]			,[[],[spr_m500_grip]						,[],[],[],[],[],[0,0											],[],[],[],[],[spr_m500_cano	,spr_m500_cano_1	,spr_m500_cano_2]		,[],[spr_m500_cores]					],	[[],[spr_m1911_grip]								,[0,spr_m1911_silenciador	]												,[],[spr_m1911_pente		,spr_m1911_pente_2	]					,[],[],[0							],[],[],[],[],[],[],[spr_m1911_cor								]	]	,[[],[],[0,spr_geral_silenciador										]	,[0,spr_pistola_mira												]	,[spr_glock_pente		,spr_glock_pente_2					]		,[],[0,spr_geral_lanterna								,spr_glock_pente_extra		,spr_pistola_foregrip	]						,[0							],[],[],[],[],[],[0,spr_glock_coronha]													,[spr_glock_cor]]									,[[],[spr_berreta_m9_grip]											,[0,spr_pistola_freio		,spr_geral_silenciador]													,[0,spr_pistola_mira]												,[spr_berreta_m9_pente				],[],[0,spr_geral_laser]												,[0							],[],[],[],[],[],[],[spr_berreta_m9_cor]									]	,[[],[],[0,spr_geral_silenciador]											,[0,spr_pistola_mira]												,[spr_hk_usp_pente_1					,spr_hk_usp_pente]						,[],[0,spr_geral_laser]													,[0,0											],[],[],[],[],[],[],[spr_hk_usp_cor]								]	,[[],[],[0,spr_fnx_freio		,spr_geral_silenciador						]												,[0,spr_pistola_mira]													,[spr_fnx_pente			]			,[],[0,spr_geral_laser							,spr_geral_lanterna								]		,[0							],[],[],[],[0							,spr_fnx_pica		]					,[spr_fnx_cano]									,[],[spr_fnx_cor]									]	,[[0,spr_desert_eagle_auto]													,[],[],[],[spr_desert_eagle_pente_1	,spr_desert_eagle_pente]				,[],[],[0							],[],[],[],[],[],[],[spr_desert_eagle_cor]	]						,[[spr_mp9_gati_1	,spr_mp9_gati]										,[],[0,spr_geral_silenciador]											,[0,spr_sub_mira]													,[spr_mp9_pente			]			,[],[0,spr_sub_foregrip]											,[0								,spr_mp9_bala		]	,[],[],[],[],[],[0,spr_mp9_coronha]														,[spr_mp9_cor]]							,[[],[],[0,spr_geral_silenciador]											,[0,spr_sub_mira]													,[spr_uzi_pente			]				,[],[0,spr_geral_foregrip_1										,spr_geral_laser]													,[0,spr_nada]									,[],[],[]	,[],[],[],[0,spr_uzi_coronha,spr_uzi_coronha_1]																			,[spr_uzi_cor]]							,[[],[],[0,spr_geral_silenciador]											,[0,spr_sub_mira]													,[spr_mac_10_pente_1	,spr_mac_10_pente]								,[],[]	,[0,spr_mac_10_bala]							,[],[],[],[],[],[spr_mac_10_coronha_1,spr_mac_10_coronha]								,[spr_mac_10_cor]]						,[[],[],[0,spr_geral_silenciador]											,[0,spr_sub_mira]													,[spr_vector_pente		]			,[]	,[0,spr_sub_foregrip,spr_geral_foregrip_1]																							,[0,spr_nada]										,[],[]	,[]	,[],[],[]	,[spr_vector_cor]]									,[[],[spr_pp_19_grip]						,[0,spr_geral_silenciador]						,[0,spr_sub_mira]													,[spr_pp_19_pente		]				,[],[],[0							]	,[]	,[],[],[]	,[0,spr_pp_19_cano]		,[spr_pp_19_coronha,spr_pp_19_coronha_2,spr_pp_19_coronha_1]														,[spr_pp_19_cor			]			]	,[[],[],[],[],[],[],[],[0,0,0																								],[],[],[],[],[0,spr_m1897_cano]		,[],[spr_m1897				]	]			,[[],[],[],[0,spr_shotgun_mira]													,[],[],[0,spr_geral_foregrip,spr_geral_foregrip_1]																					,[0,0,0																									],[],[],[],[],[],[0,spr_benelli_m1014_coronha]										,[spr_benelli_m1014_cor]]				,[[],[0]		,[],[],[],[],[],[0,0,0																								],[],[],[],[],[],[],[spr_a_681_cor]]						,[[],[]	,[0,spr_dp_12_choke		,spr_dp_12_choke_1]														,[0,spr_shotgun_mira			]									,[],[],[0		,spr_geral_laser						,spr_geral_lanterna	]								,[0,0,0																									],[0,spr_geral_laser						,spr_geral_lanterna	]										,[],[],[],[],[]	,[spr_dp_12_cor]			]			,[[0,spr_saiga_12_auto]														,[spr_saiga_12_grip]				,[0,spr_geral_silenciador]											,[0,spr_shotgun_mira						,spr_saiga_12_mira_1]									,[spr_saiga_12_pente	]				,[],[0,spr_geral_foregrip_1						,spr_geral_foregrip						,spr_geral_laser						]	,[0,0,0																									],[],[],[],[],[],[spr_saiga_12_coronha,0]														,[spr_saiga_12_cor]						],[[],[],[],[0						,spr_cab_mira							,spr_ak_47_mira							,spr_m4a1_mira_1			],[spr_ak_47_pente		]				,[],[0							,spr_ak_47_granada	,spr_geral_foregrip_1					,spr_geral_foregrip						,spr_geral_laser								]								,[0							],[],[],[0							,spr_ak_47_pica							],[0							,spr_ak_47_pica_1	]											,[],[],[spr_ak_47				]	]		,[[0,0,0]																										,[spr_fal_grip						],[0		,spr_fal_freio		,spr_geral_silenciador				]									,[spr_fal_mira		,0					,spr_fal_mira1		,spr_cab_mira							,spr_cab_mira_1							,spr_m4a1_mira_1	,spr_scar_mira														],[spr_fal_pente						],[],[0,spr_fal_granada			,spr_geral_foregrip_1					,spr_geral_foregrip						,spr_geral_laser								]								,[0							],[],[],[0							,spr_fal_pica]			,[0								,spr_fal_pica1]			,[spr_fal_cano							,spr_fal_cano1						,spr_fal_cano2					]	,[spr_fal_coronha							,spr_fal_coronha1]				,[spr_fal_cor								]	]	,[[],[spr_g3_grip								],[0		,spr_geral_silenciador				]						,[0					,spr_g3_mira									],[spr_g3_pente								],[],[0						,spr_g3_fore								]	,[0							],[],[],[]	,[spr_g3_pica]									,[spr_g3_cano							,spr_g3_cano1		]	,[spr_g3_coronha									,spr_g3_coronha1]		,[spr_g3_cor						]	]	,[[],[],[0,spr_cab_freio		,spr_geral_silenciador]														,[0,spr_cab_mira,spr_cab_mira_1,spr_m4a1_mira_1]																					,[spr_aek_971_pente					],[],[],[0							],[],[],[],[],[],[],[spr_aek_971_cor]]						,[[0,spr_ar_15_raja,spr_ar_15_semi]																				,[spr_ar_15_grip]							,[0,spr_cab_freio		,spr_geral_silenciador]														,[0					,spr_cab_mira_1							,spr_m4a1_mira_1	,spr_ar_15_mira_4	,spr_scar_mira							]							,[spr_ar_15_pente							,spr_ar_15_pente_2						,spr_ar_15_pente_4					],[],[0						,spr_geral_foregrip_1					,spr_geral_foregrip						,spr_geral_laser]															,[0							,spr_ar_15_calibre,spr_ar_15_calibre_1]		,[spr_ar_15_mira_5,spr_cab_magf	,spr_geral_laser]														,[0,spr_geral_laser,spr_geral_lanterna,spr_scar_fore]																					,[],[],[spr_ar_15_cano,spr_ar_15_cano_1,spr_ar_15_cano_2]																			,[spr_ar_15_coronha,spr_ar_15_coronha_1,spr_ar_15_coronha_2]												,[spr_ar_15_cor			]	]			,[[],[spr_m4a1_grip]						,[0,spr_cab_freio		,spr_geral_silenciador					]									,[0					,spr_cab_mira_1							,spr_m4a1_mira_1	,spr_ar_15_mira_4	]									,[spr_m4a1_pente]							,[0,spr_geral_laser,spr_m4a1_lanterna]																,[0,spr_geral_foregrip_1						,spr_geral_foregrip						,spr_m4a1_granada]										,[0							],[0,spr_cab_magf							,spr_geral_laser]											,[],[],[],[spr_m4a1_cano]						,[spr_m4a1_coronha_1,spr_m4a1_coronha]									,[spr_m4a1_cor]						]	,[[],[spr_ak12_grip]						,[0,spr_ak12_freio							,spr_geral_silenciador]									,[0					,spr_cab_mira_1							,spr_ak12_mira		,spr_m4a1_mira_1		,spr_ar_15_mira_4	]											,[spr_ak12_pente]						,[],[0,spr_geral_foregrip_1	,spr_geral_foregrip]																					,[0							,0					],[0,spr_cab_magf								,spr_geral_laser]										,[],[],[0							,spr_ak12_guarda				],[],[spr_ak12_coronha_1	,spr_ak12_coronha		,spr_ak12_coronha_2		,spr_ak12_coronha_3															]	,[spr_ak12_cor]		]					,[[]	,[spr_hk416_grip]						,[0	,spr_geral_silenciador]											,[spr_hk416_mira	,spr_cab_mira_1							,spr_hk416_mira_2	,spr_ar_15_mira_4	]									,[spr_hk416_pente,spr_hk416_pente_1]										,[0,spr_geral_laser,spr_geral_lanterna]																,[0,spr_geral_foregrip_1	,spr_geral_foregrip]																		,[0							],[0,spr_cab_magf							,spr_geral_laser						,spr_geral_lanterna]								,[0						,spr_geral_laser							,spr_geral_lanterna]			,[],[],[spr_hk416_cano						,spr_hk416_cano_1					,spr_hk416_cano_2]					,[spr_hk416_coronha,spr_hk416_coronha_1]								,[spr_hk416_cor]						],[[0,spr_acr_semi]															,[spr_acr_grip]							,[0,spr_cab_freio		,spr_geral_silenciador					]									,[spr_acr_mira_1		,spr_cab_mira_1								,spr_hk416_mira_2		,spr_ar_15_mira_4	,spr_scar_mira							,spr_acr_mira							]				,[spr_acr_pente]						,[],[0		,spr_geral_foregrip_1					,spr_geral_foregrip						,spr_acr_granada]												,[0							,spr_acr_calibre	,spr_acr_calibre_2	,spr_acr_calibre_1]	,[0,spr_cab_magf							,spr_geral_laser							,spr_geral_lanterna]						,[0,spr_acr_fore											]		,[],[],[spr_acr_cano						,spr_acr_cano_1						,spr_acr_cano_2							,spr_acr_cano_3							]	,[spr_acr_coronha							,spr_acr_coronha_1						,spr_acr_coronha_2			]	,[spr_acr_cor]							]	,[[]	,[]	,[0	,spr_geral_silenciador]											,[spr_scar_mira_1		,spr_cab_mira_1							,spr_hk416_mira_2	,spr_scar_mira							]			,[spr_scar_pente						]	,[]	,[0,spr_geral_foregrip_1				,spr_geral_foregrip						,spr_scar_fore							,spr_scar_granada]											,[0							],[0,spr_cab_magf								,spr_geral_laser						,spr_geral_lanterna]							,[],[],[],[]	,[]	,[spr_scar_cor]							],[[]	,[spr_xm8_grip]							,[0	,spr_cab_freio,spr_geral_silenciador]															,[0,spr_cab_mira_1							,spr_m4a1_mira_1	,spr_xm8_mira]														,[spr_xm8_pente]						,[0,spr_geral_laser,spr_geral_lanterna]																,[0,spr_geral_foregrip_1	,spr_geral_foregrip]																			,[0							],[0,spr_cab_magf								,spr_geral_laser							,spr_geral_lanterna]						,[],[],[],[spr_xm8_cano]							,[spr_xm8_coronha]							,[spr_xm8_cor]						],[[]	,[],[0	,spr_cab_freio,spr_geral_silenciador]															,[0,spr_cab_mira_1							,spr_m4a1_mira_1	]									,[spr_imbel_ia2_pente	]							,[],[0,spr_geral_laser,spr_geral_lanterna]												,[0						],[0,spr_cab_magf							,spr_geral_laser							,spr_geral_lanterna]														,[],[],[],[],[spr_imbel_ia2_coronha,spr_imbel_ia2_coronha_1]							,[spr_imbel_ia2			]			],[[]	,[]	,[0	,spr_bar_silenciador]												,[0	,spr_bar_mira]														,[spr_bar_pente			]			,[]	,[0,spr_bar_fore		]											,[0							]	,[],[],[],[]	,[]	,[],[spr_bar				]	]	,[[]	,[]	,[0	,spr_m1_garand_frei	,spr_m1_garand_granada]	,[0	,spr_m1_garand_mira]						,[],[],[]	,[0							]	,[],[],[],[]	,[],[]	,[spr_m1_garand			]	],[[]	,[]	,[],[0	,spr_winchester_1894_mira]		,[]	,[],[]	,[0							],[],[],[]	,[],[],[]	,[spr_winchester_1894	]	]	,[[]	,[]	,[0	,spr_lee_enfield_freio	,spr_lee_enfield_granada]	,[0	,spr_lee_enfield_mira_1,spr_lee_enfield_mira]			,[],[]	,[]	,[0							]	,[],[],[],[]	,[]	,[],[spr_lee_enfield		]	],[[]	,[]	,[0	,spr_kar_98k_silenciador	,spr_kar_98k_granada]	,[0	,spr_kar_98k_mira]					,[],[]	,[],[0							]	,[]	,[],[],[]	,[],[]	,[spr_kar_98k			]	],[[]	,[]	,[0	,spr_geral_silenciador]					,[0,spr_cab_mira					,spr_cab_mira_1		,spr_m4a1_mira_1				]				,[spr_m249_pente,spr_m249_pente_1]				,[]	,[spr_m249_fore_1		,spr_geral_foregrip						,spr_m249_fore	]		,[0							]	,[spr_m249_mira			,spr_geral_laser						,spr_geral_lanterna]						,[],[],[],[]	,[]	,[spr_m249]					]]
	//id : 0 = conversao, 1 = grip, 2 = cano_maior, 3 = freio de boca, 4 = silenciador, 5 = mira, 6 = pente , 7 = pente skin, 8 = lanterna, 9 = laser, 10 = foregrip, 11	 = lança granada, 12 = pente extra,															13 = coronha mudada, 14 = coronha skin, 15 = skin, 16 = calibre, 17	 = magnificador,18, 19 = cano skin, 20 = mira telescopica,	21 = cano mudado2, 22 = bipé, 23 = picatinny meio bloq, 24 = picatinny meio																																									io, 25 = picatinny	guarda mao, 26 = speed loader																																																																																																																																																																]																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																											,																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																								]																																																																																																																																																																																																																																																																																																																																																																																																																																	]																																																																																																																																																														,						,						,																																																																																																																					0																																																																																														,																																																																																	[]																																		]																																																																																																																																										,						,																																															 																																																																																																																																																																			 																																																																																														   																																																																																				]										]										]																																																		]																																																																																																																																0																																												]																																																																																																																																																																																																																																																																																																																																																														 														  																																																																																																																																													  																																																			 																																																																																															  							
	//id cliq,munc,dano,prec,reca,coix,coiy,shak,raja,raca,cade,mira,peso,vol,xestra,yestra,idbloq,xbloq,baru								ca,ca,ca,ca,ca,ca,ca,																											q,	baru								ca,c																																			q	q,	baru																																																																																aru																																								[																																		e,m																																				[																																														]																														e,m																		,[]																																											 							,[]																				e,m																																					e,m																																e,m																																															e,m																									e,m																														e								,[],[]			,m								,[],[]																																																					e,m				e,m																																																																																												e,m																e,m																																																																																																																						e,m																																																																																							[]																	e,m			 																						 																																			 																																																				 																																																																																																							e,m																				  ]																																																														e,m															e,me,m																																																																								e,m																																																																																																																															,																																																														e,m																																																																										e,m																																																																																			e,m																													e,m					   	e,m									   											   		e,m					   		 []																																																														,[]																							,[],[],[],[],[],[]														,m																																																									e,m																																																																																																																																															,[]																					,[],[],[],[],[],[]																																																																e,m																																		e,m																																																																																																																	e,m																											]																																																																																														 																																e,m																																		e,m																																																																																																																																																																																																																																																																						 									]																																																																																																																																						0																				 				,		 							,		 											,		 																													 																																																																																																										0																																																		,																									 																																																																																																																				[]																											]																																																																																																																																	,						,																																																																																																																																																																														 																																	 																																																																																											   																																																																																						]									]										]																																																								]																																																																																																																																																																														]																																																								 																																																																																																																																																																																																																																																																																																							 																																																																																																											  																																																			 																																																																																															  							
	global.armas_mode = [[[],[a.rt_grip([0,0,[a_mad,a_pret]])	]		,[]	,[],[0			,a.rt_pente([0,0])										]	,[],[],[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[],[a.rt_verde([0,0,[a_cinz,a_brac]])]]	,[[],[],[],[],[],[],[],[a.nada_bloqx([0,0],-1,16)	,a.colt_bala([0,0])		,a.colt_bala2([0,0])],[],[],[],[],[2,a.colt_cano([0,0])	],[],[a.nada_bloqx([0,0],2)	]	]			,[[],[],[],[0,a.rhino_mira([0,0])												],[],[],[],[a.nada_bloqx([0,0],-1,16)				,a.rhino_bala([0,0])	,a.rhino_bala2([0,0])	],[],[],[],[],[0,a.rhino_cano([0,0])]	,[],[a.nada_bloqx([0,0],2)	]	]			,[[],[a.m500_grip([0,0,[a_pret,a_mad]])]	,[],[],[],[],[],[a.nada_bloqx([0,0],-1,16)	,a.m500_bala([0,0])	],[],[],[],[],[a.rev_cano([0,0]),a.m500_cano([0,0])	,a.m500_cano2([0,0])]	,[],[a.rev_cor([0,0])]					],	[[],[a.pistola_grip([0,0,[a_prtcz,a_madn,a_madv]])]	,[0,a.m1911_silenciador([0,0])]												,[],[a.geral_pente([0,0])	,a.m1911_pente([0,0])]					,[],[],[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[],[a.nada_bloqx([0,0,[a_cinzbr,a_prtcz]],-10)	]	]	,[[],[],[0,a.glock_silenciador([14,1,[a_pret,a_arid]])					]	,[0,a.pistola_mira([0,0,[a_pret,a_arid]])							]	,[a.geral_pente([0,0])	,a.glock_pente([0,0])				]		,[],[0,a.pistola_lanterna([10,4,[a_pret,a_arid]])		,a.glock_pente_extra([0,0])	,a.glock_fore([10,4],,[spr_maor_gloc,0,0])	]	,[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[0,a.glock_coronha([0,0])	]											,[a.pistola_cor([0,0,[a_verd,a_prat,a_pret]])	]]	,[[],[a.pistola_grip([0,0,[a_pret,a_mad,a_bege,a_verd,a_arei]])]	,[0,a.berreta_freio([14,1])	,a.berreta_silenciador([14,1,[a_pret,a_arid]])]							,[0,a.pistola_mira([0,0,[a_pret,a_arid]])]							,[a.geral_pente([0,0])				],[],[0,a.pistola_laser([9,4,[a_pret,a_arid]])]							,[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[],[a.pistola_cor([0,0,[a_pret,a_bege,a_arei,a_brac]])]	]	,[[],[],[0,a.usp_silenciador([13,1,[a_pret,a_arid]])]						,[0,a.pistola_mira([0,0,[a_pret,a_arid]])]							,[a.geral_pente([0,0,[a_pret,a_arid]])	,a.usp_pente([0,0,[a_pret,a_arid]])]	,[],[0,a.pistola_laser([9,4,[a_pret,a_arid]])]							,[a.nada_bloqx([0,0],-1,16),a.usp_bala([0,0])	],[],[],[],[],[],[],[a.pistola_cor([0,0,[a_pret,a_arid,a_vedc]])]	]	,[[],[],[0,a.fnx_freio([0,0])	,a.fnx_silenciador([16,1,[a_pret,a_arid]])]													,[0,a.pistola_mira([0,0,[a_pret,a_arid]])]								,[a.geral_pente([0,0])	]			,[],[0,a.pistola_laser([11,4,[a_pret,a_arid]]),a.pistola_lanterna([11,4,[a_pret,a_arid]])	]			,[a.nada_bloqx([0,0],-1,16)	],[],[],[],[a.nada_bloqx([0,0],-30,25),a.fnx_pica([0,0])	]					,[a.fnx_cano([0,0,[a_pret,a_arid,a_cinz]])]		,[],[a.pistola_cor([0,0,[a_arid,a_pret,a_cinz]])]	]	,[[0,a.desert_auto([0,0])]													,[],[],[],[a.geral_pente([0,0])		,a.desert_pente([0,0])]					,[],[],[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[],[a.pistola_cor([0,0,[a_prat,a_ouro,a_pret]])]]	,[[a.hk_mira([0,0])	,a.mp9_gati([0,0])		]							,[],[0,a.sub_silenciador([15,2,[a_pret,a_arid]])]						,[0,a.sub_mira([3,-1,[a_pret,a_arid]])	]							,[a.geral_pente([0,0])	]			,[],[0,a.mp9_fore([11,4])]											,[a.nada_bloqx([0,0],-1	,16)	,a.mp9_bala([0,0])	]	,[],[],[],[],[],[0,a.mp9_coronha([0,0])]												,[a.sub_cor([0,0,[a_pret,a_arid]])]	]	,[[],[],[0,a.sub_silenciador([21,3,[a_pret,a_arid]])]						,[0,a.sub_mira([12,0,[a_pret,a_arid]])]								,[a.geral_pente([0,0])	]				,[],[0,a.sub_fore([15,6,[a_pret,a_arid]],,[spr_maor_uzi_2,0,0])	,a.sub_laser([15,6,[a_pret,a_arid]])]								,[a.nada_bloqx([0,0],-1,16)	,a.uzi_bala([0,0])]	,[],[],[]	,[],[],[],[0,a.uzi_coronha([0,0])	,a.uzi_coronha1([0,0])]																,[a.sub_cor([0,0,[a_pret,a_camu]])]	]	,[[],[],[0,a.mac_silenciador([14,2,[a_pret,a_arid]])]						,[0,a.sub_mira([7,-1,[a_pret,a_arid]])]								,[a.geral_pente([0,0])	,a.mac_pente([0,0])	]							,[],[]	,[a.nada_bloqx([0,0],-1,16)	,a.mac_bala([0,0])]	,[],[],[],[],[],[a.mac_coronha([0,0])	,a.mac_coronha1([0,0])]							,[a.sub_cor([0,0,[a_pret,a_lima]])]]	,[[],[],[0,a.vector_silenciador([21,2,[a_pret,a_arid]])]					,[0,a.sub_mira([11,0,[a_pret,a_arid]])]								,[a.geral_pente([0,0])	]			,[]	,[0,a.vector_fore([18,4,[a_pret,a_arid]],,[spr_maor_vector_2,0,0])	,a.sub_fore([18,4,[a_pret,a_arid]],,[spr_maor_vector_2,0,0])]	,[a.nada_bloqx([0,0],-1,16)	,a.vector_bala([0,0])]	,[],[]	,[]	,[],[],[]	,[a.sub_cor([0,0,[a_arid,a_neve,a_seprt,a_pret]])]]	,[[],[a.pp_grip([0,0,[a_pret,a_mad]])]		,[0,a.pp_silenciador([22,3,[a_pret,a_arid]])]	,[0,a.sub_mira([11,0,[a_pret,a_arid]])]								,[a.geral_pente([0,0])	]				,[],[],[a.nada_bloqx([0,0],-1,16)	]	,[]	,[],[],[]	,[0,a.pp_cano([0,0])]	,[a.pp_coronha([0,0])	,a.pp_coronha1([0,0])	,a.pp_coronha2([0,0])]												,[a.nada_bloqx([0,0],6)	]			]	,[[],[],[],[],[],[],[],[a.nada_bloqx([0,0],-1,16)	,a.sho_bala([0,0])	,a.sho_bala2([0,0])									],[],[],[],[],[2,a.m1897_cano([0,0])]	,[],[a.nada_bloqx([0,0],2)	]	]			,[[],[],[],[0,a.sho_mira([14,-1,[a_pret,a_arid]])]								,[],[],[0,a.sho_fore1([29,5,[a_pret,a_arid]],,[spr_maor_m1014_1,0,0]),a.sho_fore([28,5,[a_pret,a_arid]],,[spr_maor_m1014_2,0,0])]	,[a.nada_bloqx([0,0],-1,16)	,a.sho_bala([0,0])	,a.sho_bala2([0,0])										],[],[],[],[],[],[0,a.m1014_coronha([0,0])]											,[a.sho_cor([0,0,[a_pret,a_clas]])]]	,[[],[0]		,[],[],[],[],[],[a.nada_bloqx([0,0],-1,16)	,a.sho_bala([0,0])	,a.sho_bala2([0,0])									],[],[],[],[],[],[],[a.sho_cor([0,0,[a_mad,a_pret]])]]		,[[],[]	,[0,a.dp_cano([0,0])	,a.  dp_cano1([0,0])]													,[0,a.sho_mira([17,-1,[a_pret,a_arid]])]							,[],[],[0		,a.sho_laser([23,-1,[a_pret,a_arid]])	,a.sho_lanterna([23,0,[a_pret,a_arid]])]			,[a.nada_bloqx([0,0],-1,16)	,a.sho_bala([0,0])	,a.sho_bala2([0,0])										],[0,a.sho_laser([22,5,[a_pret,a_arid]])	,a.sho_lanterna([22,5,[a_pret,a_arid]])]					,[],[],[],[],[]	,[a.sho_cor([0,0,[a_pret,a_arid]])]]	,[[0,a.sho_auto([0,0])]														,[a.sho_grip([0,0,[a_pret,a_mad]])	],[0,a.sho_sile([36,2,[a_pret,a_arid]])]							,[0,a.sho_mira([17,-1,[a_pret,a_arid]])	,a.saiga_mira([0,0,[a_pret,a_arid]])]						,[a.geral_pente([0,0])	]				,[],[0,a.sho_fore([27,5,[a_pret,a_arid]])	,a.sho_fore1([28,5,[a_pret,a_arid]])	,a.sho_laser([27,5,[a_pret,a_arid]])	]		,[a.nada_bloqx([0,0],-1,16)	,a.sho_bala([0,0])	,a.sho_bala2([0,0])										],[],[],[],[],[],[a.saiga_coronha1([0,0,[a_pret,a_mad]]),a.saiga_coronha([0,0])]				,[a.sho_cor([0,0,[a_pret,a_mad]])]		],[[],[],[],[a.nada_bloqx([0,0],23)	,a.ak_mira([15,-2,[a_pret,a_arid]])	,a.ak_mira1([0,-2])						,a.ak_mira2([5,-2])				],[a.geral_pente([0,0])	]				,[],[a.nada_bloqx([0,0],-10)	,a.ak_gran([0,0])	,a.ak_fore([22,5,[a_pret,a_arid]],,[spr_maor_ak_1,-2,0])	,a.ak_fore1([24,5,[a_pret,a_arid]],,[spr_maor_ak_2,1,0])	,a.ak_laser([23,5,[a_pret,a_arid]])]	,[a.nada_bloqx([0,0],-1,16)	],[],[],[a.nada_bloqx([0,0],-30,23)	,a.cab_pica([0,0])						],[a.nada_bloqx([0,0],-30,25)	,a.cab_pica1([0,0])	]											,[],[],[a.nada_bloqx([0,0],6)	]	]		,[[0,a.fal_semi([0,0]),a.fal_auto([0,0])]																		,[a.fal_grip([0,0,[a_mad,a_pret]])	],[0		,a.fal_freio([0,0])	,a.cab_sile([35,4,[a_pret,a_arid]])]									,[a.hk_mira([0,0])	,a.hk_mira([0,0])	,a.fal_mira1([0,0])	,a.ak_mira([15,2,[a_pret,a_arid]])	,a.ak_mira1([15,2,[a_pret,a_arid]])	,a.ak_mira2([2,2])	,a.fal_mira([-3,2,[a_pret,a_arid]])											],[a.geral_pente([0,0,[a_cinz,a_pret]])	],[],[0,a.ak_gran([0,0])		,a.ak_fore([21,6,[a_pret,a_arid]],,[spr_maor_fal_2,-2,0])	,a.ak_fore1([23,6,[a_pret,a_arid]],,[spr_maor_fal_1,1,0])	,a.ak_laser([22,6,[a_pret,a_arid]])	]	,[a.nada_bloqx([0,0],-1,16)	],[],[],[a.nada_bloqx([0,0],-30,23)	,a.cab_pica([0,0])	]	,[a.nada_bloqx([0,0],-30,25)	,a.cab_pica1([0,0])	]	,[a.cab_cano([0,0])						,a.fal_cano([0,0])					,a.fal_cano1([0,0])]				,[a.cab_coronha([0,0,[a_mad,a_pret]])	,a.fal_coronha([0,0])]				,[a.cab_cor([0,0,[a_mad,a_pret,a_verd]])]	]		,[[],[a.g3_grip([0,0,[a_pret,a_verd,a_mad]])	],[0		,a.cab_sile([35,1,[a_pret,a_arid]])]						,[a.hk_mira([0,0])	,a.g3_mira([0,0])								],[a.geral_pente([0,0,[a_verd,a_pret]])		],[],[a.nada_bloqx([0,0],-1),a.scar_fore([0,0])							]	,[a.nada_bloqx([0,0],-1,16)	],[],[],[]	,[a.cab_pica1([0,0,[a_mad,a_pret,a_verd]])]		,[a.cab_cano([0,0])						,a.g3_cano([0,0])	]	,[a.cab_coronha([0,0,[a_mad,a_pret,a_verd]])	,a.g3_coronha([0,0])]		,[a.cab_cor([0,0])					]	]	,[[],[],[0,a.cab_frei([33,3])	,a.cab_sile([33,2,[a_pret,a_arid]])]										,[0,a.cab_mira([14,-1,[a_pret,a_arid]])	,a.cab_mira1([16,-1,[a_pret,a_arid]]),a.cab_mira2([2,-1])]									,[a.geral_pente([0,0])				],[],[],[a.nada_bloqx([0,0],-1,16)	],[],[],[],[],[],[],[a.cab_cor([0,0,[a_pret,a_lima]])]]		,[[0,a.ar_raja([0,0]),a.ar_semi([0,0])]																			,[a.cab_grip([0,0,[a_arid,a_pret,a_m16]])]	,[0,a.cab_frei([33,2])	,a.cab_sile([32,2,[a_pret,a_arid]])]										,[0					,a.cab_mira1([14,0,[a_pret,a_arid]])	,a.cab_mira2([1,0])	,a.ar_mira([0,0])	,a.scar_mira([-4,0,[a_pret,a_arid]])	]							,[a.geral_pente([0,0,[a_arid,a_pret]])	,a.ar_pente([0,0,[a_arid,a_pret]])	,a.ar_pente1([0,0,[a_arid,a_pret,a_m16]])	],[],[a.nada_bloqx([0,0],-1),a.ar_fore([25,4,[a_pret,a_arid]],,[spr_maor_ar_2,0,0])	,a.ar_fore1([26,4,[a_pret,a_arid]],,[spr_maor_ar_1,0,0])	,a.ar_laser([24,4,[a_pret,a_arid]])]	,[a.nada_bloqx([0,0],-1,16)	,a.ar_bala([0,0]),a.ar_bala1([0,0])]		,[a.geral_mira([0,0])	,a.cab_magf([22,0,[a_pret,a_arid]])	,a.cab_laser([28,0,[a_pret,a_arid]])]		,[a.nada_bloqx([0,0],2),a.ar_laser1([30,4,[a_pret,a_arid]]),a.ar_lanterna([31,4,[a_pret,a_arid]]),a.ar_fore2([3,-1,[a_arid,a_pret]])]	,[],[],[a.cab_cano([0,0,[a_arid,a_pret,a_m16]])	,a.ar_cano([0,0,[a_arid,a_pret,a_m16]])	,a.ar_cano1([0,0,[a_arid,a_pret,a_m16]])]	,[a.cab_coronha([0,0,[a_arid,a_pret,a_m16]])	,a.ar_coronha([0,0,[a_arid,a_pret]]),a.ar_coronha1([0,0])]	,[a.nada_bloqx([0,0],6)]	]			,[[],[a.cab_grip([0,0,[a_pret,a_arid]])]	,[0,a.cab_frei([30,3])	,a.cab_sile([30,2,[a_pret,a_arid]])	]										,[a.hk_mira([0,0])	,a.cab_mira1([13,0,[a_pret,a_arid]])	,a.cab_mira2([0,0])	,a.ar_mira([-4,0])	]									,[a.cab_pente([0,0,[a_pret,a_arid]])]		,[0,a.m4_laser([25,4,[a_pret,a_arid]])	,a.m4_lanterna([0,0,[a_pret,a_arid]])]						,[0,a.cab_fore([20,4,[a_pret,a_arid]],,[spr_maor_m4_1,0,0])	,a.cab_fore1([21,4,[a_pret,a_arid]],,[spr_maor_m4_2,0,0])	,a.cab_gran([-2,0])]	,[a.nada_bloqx([0,0],-1,16)	],[0,a.cab_magf([19,0,[a_pret,a_arid]]),a.cab_laser([21,0,[a_pret,a_arid]])]							,[],[],[],[a.cab_cano([0,0,[a_pret,a_arid]])]	,[a.cab_coronha([0,0,[a_pret,a_arid]]),a.m4_coronha([0,0])]				,[a.cab_cor([0,0,[a_pret,a_arid]])]	]	,[[],[a.cab_pente([0,0,[a_pret,a_mad]])]	,[0,a.cab_frei([0,0,[a_pret,a_larj]])	,a.ak12_sile([33,1,[a_pret,a_arid]])]						,[a.hk_mira([0,-1])	,a.cab_mira1([13,-1,[a_pret,a_arid]])	,a.ak_mira([0,-1])	,a.cab_mira2([0,-1])	,a.ar_mira([-1,-1])	]											,[a.cab_pente([0,0,[a_pret,a_mad]])]	,[],[0,a.ak12_fore([22,4,[a_pret,a_arid]],,[spr_maor_ak12_1,0,0])	,a.ak12_fore1([22,4,[a_pret,a_arid]],,[spr_maor_ak12_2,0,0])]	,[a.nada_bloqx([0,0],-1,16)	,a.ak12_bala([0,0])	],[0,a.cab_magf([19,-1,[a_pret,a_arid]])	,a.cab_laser([23,-1,[a_pret,a_arid]])]						,[],[],[a.nada_bloqx([0,0])			,a.ak12_pica([0,0])				],[],[a.cab_coronha([0,0])	,a.ak_coronha([0,0])	,a.ak_coronha1([0,0])	,a.cab_coronha([0,0])														]	,[a.cab_cor([0,0])]	]					,[[]	,[a.cab_grip([0,0,[a_pret,a_arid]])]	,[0	,a.cab_sile([29,2,[a_pret,a_arid]])]							,[a.hk_mira([0,0])	,a.cab_mira1([15,0,[a_pret,a_arid]])	,a.cab_mira2([0,0])	,a.ar_mira([-1,0])	]									,[a.cab_pente([0,0,[a_pret,a_arid]])	,a.hk_pente([0,0,[a_pret,a_arid]])]	,[0,a.cab_laser([27,4,[a_pret,a_arid]])	,a.cab_lanterna([27,4,[a_pret,a_arid]])]					,[0,a.cab_fore([22,4,[a_pret,a_arid]],,[spr_maor_hk_2,0,0])	,a.cab_fore1([23,4,[a_pret,a_arid]],,[spr_maor_hk_1,0,0])]	,[a.nada_bloqx([0,0],-1,16)	],[0,a.cab_magf([20,0,[a_pret,a_arid]])	,a.cab_laser([23,0,[a_pret,a_arid]])	,a.cab_lanterna([25,1,[a_pret,a_arid]])]				,[a.nada_bloqx([0,0],2)	,a.hk_laser([29,0,[a_pret,a_arid]])	,a.hk_lanterna([30,1,[a_pret,a_arid]])]	,[],[],[a.cab_cano([0,0,[a_pret,a_arid]])	,a.hk_cano([0,0,[a_pret,a_arid]])	,a.hk_cano1([0,0,[a_pret,a_arid]])]	,[a.cab_coronha([0,0,[a_pret,a_arid]]),a.hk_coronha([0,0])]				,[a.cab_cor([0,0,[a_pret,a_arid]])]		],[[0,a.acr_semi([0,0])]													,[a.cab_grip([0,0,[a_arid,a_pret]])]	,[0,a.cab_frei([29,2])	,a.cab_sile([27,1,[a_pret,a_arid]])	]										,[a.scar_mira1([0,0])	,a.cab_mira1([14,-1,[a_pret,a_arid]])		,a.cab_mira2([-2,-1])	,a.ar_mira([-4,-1])	,a.acr_mira([-5,-1,[a_pret,a_arid]])	,a.scar_mira([0,0,[a_pret,a_arid]])	]					,[a.geral_pente([0,0,[a_arid,a_pret]])]	,[],[0		,a.cab_fore([19,4,[a_pret,a_arid]],,[spr_maor_acr_2,0,0])	,a.cab_fore1([20,4,[a_pret,a_arid]],,[spr_maor_acr_1,0,0])	,a.cab_gran([0,0])]		,[a.nada_bloqx([0,0],-1,16)	,a.acr_bala([0,0])	,a.ar_bala([0,0])	,a.ar_bala1([0,0])]	,[0,a.cab_magf([18,-1,[a_pret,a_arid]])	,a.cab_laser([23,-1,[a_pret,a_arid]])	,a.cab_lanterna([23,0,[a_pret,a_arid]])]			,[a.nada_bloqx([0,0],2)	,a.acr_fore([1,0,[a_pret,a_arid]])	]		,[],[],[a.cab_cano([0,0,[a_arid,a_pret]])	,a.acr_cano([0,0,[a_arid,a_pret]]),a.acr_cano1([0,0,[a_arid,a_pret]])	,a.acr_cano2([0,0,[a_arid,a_pret]])	]	,[a.cab_coronha([0,0,[a_arid,a_pret]])	,a.acr_coronha([0,0,[a_arid,a_pret]])	,a.acr_coronha1([0,0,[a_arid,a_pret]])	]	,[a.cab_cor([0,0,[a_arid,a_pret]])]		]	,[[]	,[]	,[0	,a.cab_sile([32,2,[a_pret,a_arid]])]							,[a.scar_mira1([0,0])	,a.cab_mira1([15,0,[a_pret,a_arid]])	,a.cab_mira2([2,0])	,a.scar_mira([-2,0,[a_pret,a_arid]])	]			,[a.geral_pente([0,0,[a_arid,a_pret]])	]	,[]	,[0,a.cab_fore([23,5,[a_pret,a_arid]],,[spr_maor_scar_1,0,0]),a.cab_fore1([24,5,[a_pret,a_arid]],,[spr_maor_scar_2,0,0])	,a.scar_fore([0,0,[a_arid,a_pret]])	,a.cab_gran([0,0])]	,[a.nada_bloqx([0,0],-1,16)	],[0,a.scar_magf([21,0,[a_pret,a_arid]])	,a.cab_laser([24,0,[a_pret,a_arid]])	,a.cab_lanterna([24,1,[a_pret,a_arid]])]			,[],[],[],[]	,[]	,[a.cab_cor([0,0,[a_arid,a_pret]])]		],[[]	,[a.cab_grip([0,0,[a_arid,a_pret]])]	,[0	,a.cab_frei([32,1])	,a.cab_sile([32,0,[a_pret,a_arid]])]										,[0,a.cab_mira1([15,-2,[a_pret,a_arid]])	,a.cab_mira2([2,-2]),a.xm8_mira([0,0,[a_arid,a_pret]])]									,[a.cab_pente([0,0,[a_arid,a_pret]])]	,[0,a.cab_laser([28,3,[a_pret,a_arid]])	,a.cab_lanterna([28,3,[a_pret,a_arid]])]					,[0,a.cab_fore([23,3,[a_pret,a_arid]],,[spr_maor_xm8_1,0,0])	,a.cab_fore1([24,3,[a_pret,a_arid]],,[spr_maor_xm8_2,0,0])]	,[a.nada_bloqx([0,0],-1,16)	],[0,a.cab_magf([22,-2,[a_pret,a_arid]])	,a.cab_laser([24,-2,[a_pret,a_arid]])	,a.cab_lanterna([26,-1,[a_pret,a_arid]])]			,[],[],[],[a.cab_cano([0,0,[a_arid,a_pret]])]		,[a.cab_coronha([0,0,[a_arid,a_pret]])]		,[a.cab_cor([0,0,[a_arid,a_pret]])]	],[[]	,[],[0	,a.cab_frei([31,2])	,a.cab_sile([31,1,[a_pret,a_arid]])]										,[0,a.cab_mira1([15,-1,[a_pret,a_arid]])	,a.cab_mira2([3,-1])]									,[a.geral_pente([0,0])	]							,[],[0,a.cab_laser([24,4,[a_pret,a_arid]]),a.cab_lanterna([24,4,[a_pret,a_arid]])]	,[a.nada_bloqx([0,0],-1,16)	],[0,a.cab_magf([20,-1,[a_pret,a_arid]])	,a.cab_laser([23,-1,[a_pret,a_arid]])	,a.cab_lanterna([24,0,[a_pret,a_arid]])]										,[],[],[],[],[a.cab_coronha([0,0])	,a.ia2_coronha([0,0])]								,[a.nada_bloqx([0,0],6)]			],[[]	,[]	,[0	,a.cab_sile([0,0])]													,[0	,a.bar_mira([0,0,])]												,[a.geral_pente([0,0])	]			,[]	,[0,a.scar_fore([0,0])	]											,[a.nada_bloqx([0,0],-1,16)	]	,[],[],[],[]	,[]	,[],[a.nada_bloqx([0,0],6)	]	]	,[[]	,[]	,[0	,a.cab_frei([0,0])	,a.cab_gran([0,0])]		,[5	,a.m1_mira([0,0,])]							,[],[],[]	,[a.nada_bloqx([0,0],-1,16)	]	,[],[],[],[]	,[],[]	,[a.nada_bloqx([0,0],5)]	],[[]	,[]	,[],[5	,a.win_mira([0,0,])]			,[]	,[],[]	,[a.nada_bloqx([0,0],-1,16)	],[],[],[]	,[],[],[]	,[a.nada_bloqx([0,0],5)]	]	,[[]	,[]	,[0	,a.cab_frei([0,0])		,a.cab_gran([0,0])]			,[5	,a.lee_mira([0,0,])	,a.m1_mira([0,0,])]					,[],[]	,[]	,[a.nada_bloqx([0,0],-1,16)	]	,[],[],[],[]	,[]	,[],[a.nada_bloqx([0,0],5)]		],[[]	,[]	,[0	,a.cab_frei([0,0])			,a.cab_gran([0,0])]		,[5	,a.m1_mira([0,0,])]					,[],[]	,[],[a.nada_bloqx([0,0],-1,16)	]	,[]	,[],[],[]	,[],[]	,[a.nada_bloqx([0,0],5)]	],[[]	,[]	,[0	,a.cab_sile([32,4,[a_pret,a_arid]])]	,[0,a.cab_mira([14,2,[a_pret,a_arid]]),a.cab_mira2([14,2,[a_pret,a_arid]])	,a.cab_mira2([1,2])]	,[a.m249_pente([0,0])	,a.m249_pente1([0,0])]	,[]	,[a.scar_mira1([0,0])	,a.cab_fore1([21,9,[a_pret,a_arid]],,[spr_maor_m249_1])	,a.scar_fore([0,0])]	,[a.nada_bloqx([0,0],-1,16)	]	,[a.scar_mira1([0,0])	,a.cab_laser([24,3,[a_pret,a_arid]])	,a.cab_lanterna([24,4,[a_pret,a_arid]])]	,[],[],[],[]	,[]	,[a.nada_bloqx([0,0],6)]	]]
	//salva vidas 2																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																	0										0										0										0										0										0										0										0										0										0										0										0										0										0										0								00																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																				

	global.armas_balas = ["10mm Auto","9mm","5.56x45mm NATO","7.92x57mm Mauser","6.8 Remington SPC",".300 ACC Blackout","7.62x39",".357 Magnum",".38 Special",".38 Special +P",".44 Magnum",".303 British",".500 Special",".500 S&W",".30-30 Winchester",".30-06 Springfield","6.8x51mm","5.56x45mm NATO","5.45x39mm","7.62x51 NATO","7.62x39mm","7.62x25 Tok",".50 AE",".40 S&W",".45 ACP","9x19mm"]
	
	#endregion
	
}

ace_seta()

#endregion

#region Sons e info 2

//tiro cock recc recf reff refff tirf jam_cock
global.armas_sons = [[snd_rt_tiro,snd_rt_cock,snd_rt_recc,snd_rt_recf,snd_revolvers_reff,snd_rt_refff],[snd_colt_tiro,snd_colt_cock,snd_rt_recc,snd_colt_recf,snd_revolvers_reff,snd_colt_reff],[snd_rhino_tiro,snd_rhino_cock,snd_rt_recc,snd_rhino_recf,snd_revolvers_reff],[[snd_m500_tiro1,snd_m500_tiro2],snd_m500_cock,snd_m500_recc,snd_m500_recf,snd_revolvers_reff,snd_colt_reff],[snd_m1911_tiro,snd_m1911_cock,snd_m1911_recc,snd_m1911_recf],[[snd_glock_tiro1,snd_glock_tiro2,snd_glock_tiro3,snd_glock_tiro4,snd_glock_tiro5,snd_glock_tiro6,snd_glock_tiro7],snd_glock_cock,snd_glock_recc,snd_glock_recf],[snd_m9_tiro,snd_m9_cock,snd_m9_recc,snd_m9_recf],[snd_usp_tiro,snd_usp_cock,snd_usp_recc,snd_usp_recf],[snd_fnx_tiro,snd_fnx_cock,snd_fnx_recc,snd_fnx_recf,-4,-4,-4,snd_fnx_jam],[snd_desert_eagle_tiro,snd_desert_eagle_cock,snd_desert_eagle_recc,snd_desert_eagle_recf],[snd_mp9_tiro,snd_mp9_cock,snd_mp9_recc,snd_mp9_recf],[snd_uzi_tiro,snd_uzi_cock,snd_uzi_recc,snd_uzi_recf],[snd_mac_tiro,snd_mac_cock,snd_mac_recc,snd_mac_recf],[snd_vector_tiro,snd_vector_cock,snd_vector_recc,snd_vector_recf],[snd_pp_tiro,snd_pp_cock,snd_pp_recc,snd_pp_recf],[snd_m1897_tiro,snd_m1897_cock,snd_m1897_recc,snd_shotgun_recf],[snd_m1014_tiro,snd_m1014_cock,snd_m1014_recc,snd_shotgun_recf],[snd_a681_tiro,snd_a681_cock,snd_aek_recc,snd_a681_recf],[snd_dp_tiro,snd_dp_cock,snd_dp_recc,snd_shotgun_recf],[snd_saiga_tiro,snd_saiga_cock,snd_saiga_recc,snd_saiga_recf],[snd_ak47_tiro,snd_ak47_cock,snd_ak47_recc,snd_ak47_recf],[snd_fal_tiro,snd_fal_cock,snd_fal_recc,snd_fal_recf],[[snd_g3_tiro3],[snd_g3_cock1,snd_g3_cock2],[snd_g3_recc1,snd_g3_recc2],[snd_g3_recf1,snd_g3_recf2]],[snd_aek_tiro,snd_aek_cock,snd_aek_recc,snd_aek_recf],[snd_ar_tiro,snd_ar_cock,snd_ar_recc,snd_ar_recf,-4,-4,-4,snd_m4a1_cock],[snd_m4a1_tiro,snd_m4a1_cock,snd_m4a1_recc,snd_m4a1_recf],[snd_ak12_tiro,snd_ak12_cock,snd_ak12_recc,snd_ak12_recf],[snd_hk416_tiro,snd_hk416_cock,snd_hk416_recc,snd_hk416_recf],[snd_acr_tiro,snd_acr_cock,snd_acr_recc,snd_acr_recf],[snd_scar_tiro,snd_scar_cock,snd_scar_recc,snd_scar_recf,-4,-4,-4,snd_scar_jam],[snd_xm8_tiro,snd_xm8_cock,snd_xm8_recc,snd_xm8_recf,-4,-4,-4,snd_scar_jam],[snd_ia_tiro,snd_ia_cock,snd_ia_recc,snd_ia_recf],[snd_bar_tiro,snd_bar_cock,snd_bar_recc,snd_bar_recf],[snd_m1_tiro,snd_m1_cock,snd_m1_recc,snd_m1_recf,0,0,snd_m1_tirf],[snd_win_tiro,snd_win_cock,snd_win_recc,snd_win_recf],[snd_lee_tiro,snd_lee_cock,snd_lee_recc,snd_lee_recf],[snd_kar_tiro,snd_kar_cock,snd_fuzil_recc,snd_lee_recf],[snd_249_tiro,snd_249_cock,snd_249_recc,snd_249_recf]]
global.balas_sons = [snd_bala_caindo_1,snd_bala_caindo_2,snd_bala_caindo_3,snd_bala_caindo_4,snd_bala_caindo_5,snd_bala_caindo_6,snd_bala_caindo_7,snd_bala_caindo_8,snd_bala_caindo_9,snd_bala_caindo_10,snd_bala_caindo_11,snd_bala_caindo_12,snd_bala_caindo_13,snd_bala_caindo_14]
global.arma = 0//irandom_range(0,array_length(global.armas_nome)-1)

#endregion

#endregion

#region Player

global.players = 1
global.player_ord = 0
global.spawn_aleatorio = 0

#endregion

#region Levels

#region Vars

var rt			= armas.rt			
var colt		= armas.colt			
var rhino		= armas.rhino			
var m500		= armas.m500			
var m1911		= armas.m1911			
var glock		= armas.glock			
var m9			= armas.m9			
var usp			= armas.usp			
var fnx			= armas.fnx			
var eagle		= armas.desert_eagle	
var mp9			= armas.mp9			
var uzi			= armas.uzi			
var mac			= armas.mac			
var vector		= armas.vector		
var pp			= armas.pp			
var m1897		= armas.m1897			
var m1014		= armas.m1014			
var a681		= armas.a681			
var dp			= armas.dp			
var saiga		= armas.saiga			
var ak_47		= armas.ak_47			
var fal			= armas.fal			
var aek			= armas.aek			
var ar			= armas.ar			
var m4a1		= armas.m4a1			
var ak_12		= armas.ak_12			
var hk416		= armas.hk416			
var acr			= armas.acr			
var scar		= armas.scar			
var xm7			= armas.xm7			
var ia			= armas.ia			
var bar			= armas.bar			
var m1			= armas.m1			
var win			= armas.win			
var lee			= armas.lee			
var kar			= armas.kar			
var m249		= armas.m249										
	
#endregion

#region Geral

#endregion

#region Zumbis

global.levels_zumbi = [rm_zumbi1,rm_zumbi2,rm_zumbi3]

#endregion

#region Humanos

global.levels = [rm_jogo1,rm_jogo2]
global.level = 0

global.levels_mods = [10000,1]

global.levels_armas = 
[
[rt,colt,rhino,m500,m1911,glock,m9,usp,fnx,eagle,mp9,uzi,mac,vector,pp,m1897,m1014,a681,dp,saiga,ak_47,fal,aek,ar,m4a1,ak_12,hk416,acr,scar,xm7,ia,bar,m1,win,lee,kar,m249],
[colt,m500,m1911,glock,m9,usp,mac,eagle,a681,m1897,uzi,ak_47]
]

global.levels_vidas = [11,8]

#endregion

#endregion

#region Zumbis

global.rodada = 1
global.zumbi = 0
global.zumbis = [obj_zumbi,obj_zumbi_swat,obj_zumbi_corredor,obj_zumbi_explosivo]

#endregion

#region Particulas

var vel = 1

global.parts_cores	= [make_color_rgb(80,80,80)	,make_color_rgb(160,65,13)	,make_color_rgb(255,10,10)	,make_color_rgb(255,10,10)	,make_color_rgb(255,10,10)	,make_color_rgb(163,205,200),c_green		,c_green		,make_colour_rgb(76,113,76)	,make_colour_rgb(101,97,0)	,make_color_rgb(160,65,13)	,make_color_rgb(204,204,204)	,make_color_rgb(0,64,0)	,make_color_rgb(0,64,0)	,make_color_rgb(75,113,117)	,make_color_rgb(75,113,117)	,c_white	]
global.parts_vel	= [vel/2					,vel/2						,vel/2						,vel						,vel						,vel						,vel/2			,vel/2			,vel/2						,vel/2						,vel						,vel							,vel					,vel					,vel/2						,vel/2						,vel/2		]
global.parts_distc	= [180						,180						,180						,90							,90							,90							,180			,180			,180						,180						,90							,90								,90						,90						,180						,180						,180		]
global.parts_danos	= [.5						,.5							,.5							,.5							,.5							,.5							,.5				,.5				,.5							,.5							,.5							,.5								,.5						,.5						,.5							,0							,.5			]
global.parts_tiro	= [obj_miniparede			,obj_miniporta				,obj_player					,obj_npcs					,obj_inimigo				,obj_vidro					,obj_zumbi		,obj_zumbi_swat	,obj_zumbi_corredor			,obj_zumbi_explosivo		,obj_mesa_mod				,obj_miniporta_elevador			,obj_minigrade			,obj_miniporta_grade	,obj_miniportao_ferro		,obj_bola					,obj_gol	]

#endregion

#region Câmera

global.shake = 0

global.shakex = 0
global.shakey = 0
global.shakeg = 0

#endregion

#endregion

#region Funções

function cria_arma(del){
	
	var obj = instance_create_layer(x,y,"Particulas",obj_arma_item)
	obj.i = armai
	obj.mods = arma.mods
	obj.modi = arma.modi
	obj.pext = []
	 
	for (var m=0;m<array_length(arma.mods);m++){
	
		var mod_i = arma.mods[m]
		var ptmd = array_length(obj.pext)
		
		var cod1 = mod_i>-1 and array_length(global.armas_mode[obj.i][m])>mod_i
		var cod2 = cod1		and is_array	(global.armas_mode[obj.i][m][mod_i])
		var cod3 = cod2		and array_length(global.armas_mode[obj.i][m][mod_i])>8
		
		if (cod1 and cod2 and cod3){
			
			var ptm1 = array_length(global.armas_mode[obj.i][m][mod_i])>18 ? global.armas_mode[obj.i][m][mod_i][18] : 0
			var ptm2 = array_length(global.armas_mode[obj.i][m][mod_i])>19 ? global.armas_mode[obj.i][m][mod_i][19] : 0
			var ptm3 = global.armas_modx[obj.i][m][0]										  
			var ptm4 = global.armas_modx[obj.i][m][1]										  
			var ptm5 = array_length(global.armas_mode[obj.i][m][mod_i])>21 ? global.armas_mode[obj.i][m][mod_i][21] : 0
		
			obj.pext[m]				= [ptm1,ptm2,ptm3,ptm4,ptm5]
			
		}
	}
	
	if (del){
		
		instance_destroy(arma)
		arma = -4
	
	}
}

function troca_room(){
	
	if (room = rm_menu) audio_stop_sound(snd_musica_menu)
						
	room_goto(global.destino)
	
}

function existe_variavel(nome,val = -100000,_id = id){
    
    if (variable_instance_exists(_id,nome)){
        
		if (val!=-100000){
		
			variable_instance_set(_id,nome,val)
    
		}else{
			
			return variable_instance_get(_id,nome)
			
		}
    }
}

function visao_inicio(){
	
	visao_col = ds_list_create()
	
}

function visao(tmd,vrv = "aaaaaaaaaaaa",_x = x,_y = y,dir2 = direction,alv = obj_player,cols = [obj_player,obj_miniparede,obj_miniporta],dir1 = 45,bol=1,segue=1,desenha=0,array = 0,dist = 1,todos = 0,prec = 0){

	existe_variavel(vrv,0) 
	
	var cols2 = achando_na_array(cols,alv)<0 ? adiciona_na_array(cols,alv) : cols
	
	if ((!is_undefined(alv) and instance_exists(alv) and point_distance(x,y,alv.x,alv.y)<tmd*1.2) or dist = 1){
		
		var dis = tmd
		var viu = 0
		var objs	= []
		var objs_i	= []
		
		if (dir1>0 and dir1<5) dir1 = clamp(dir1,2.5,infinity)
		
		for (var i=0;i<dir1*2;i+=1){
        
			if (i%5 = 0){
			
		        dis = tmd
        
				collision_line_list(_x,_y,_x+lengthdir_x(tmd,dir2+(-dir1+i)),_y+lengthdir_y(tmd,dir2+(-dir1+i)),cols2,prec,1,visao_col,1)

				var obj = ds_list_find_value(visao_col,0)
				
				if (!todos){
					
					#region Visao achando obj
					
					if (ds_list_size(visao_col)>0 and instance_exists(obj)){
					
						dis = point_distance(_x,_y,obj.x,obj.y)
		
						if (obj.object_index = alv or obj = alv){
						
							array_push(objs,obj)
							var vrvval = bol ? bol : obj
						
							existe_variavel(vrv,vrvval)
						
							if (segue) direction = point_direction(x,y,obj.x,obj.y)
							viu = 1
						
							if (!array) return viu
	
						}
					}
					
					#endregion
					
				}else{
					
					#region Regioes
					
					var pode = 1
					var nao = 0
					
					for (var c=0;c<ds_list_size(visao_col);c++){
						
						obj = ds_list_find_value(visao_col,c)
						
						var obj4 = obj.object_index = obj_regioes ? id : obj.object_index
						
						array_push(objs_i,obj4)
							
						var obj2 = c+1 < ds_list_size(visao_col) ? ds_list_find_value(visao_col,c+1) : obj
						
						var dis2 = distance_to_object(obj)
						var dis3 = distance_to_object(obj2)
						
						var cond = abs(dis2-dis3) >= 0
						
						if ((obj.object_index = alv or obj = alv) and cond and pode and !nao){
							
							array_push(objs,obj)
							var vrvval = bol ? bol : obj
						
							existe_variavel(vrv,vrvval)
						
							if (segue) direction = point_direction(x,y,obj.x,obj.y)
							viu = 1
						
						}else{
							
							if !nao dis = distance_to_object(obj)
							
							if (array_length(objs)>0 and distance_to_object(obj)<distance_to_object(objs[array_length(objs)-1])){
								
								array_delete(objs,array_length(objs)-1,1)
								
							}
							nao = 1
						}
					}
					
					#endregion
					
				}
	
				ds_list_clear(visao_col)
	
				if (global.debug or desenha){
					
					var cor = desenha !=0 ? desenha : c_white
					
					draw_set_alpha(image_alpha)
					draw_set_color(cor)
					
					draw_line(_x,_y,_x+lengthdir_x(dis,dir2+(-dir1+i)),_y+lengthdir_y(dis,dir2+(-dir1+i)))
					
					draw_set_color(-1)
					draw_set_alpha(1)
	
				}
			}
		}

		if (array) return objs
	
		return viu
	
	}
}

function muda_texto(_vs=1,_hs=1,_fnt=fnt_menu,_cor = make_color_rgb(238,31,15)){
	
	draw_set_halign(_hs)
	draw_set_valign(_hs)
	draw_set_font(_fnt)
	draw_set_color(_cor)
	
}

function muda_ix(_id){
	
	_id.chatox = -1
	_id.dir = 0
	
	if (_id.direction = clamp(_id.direction,90,270)){ 
		
		_id.chatox = 1
		_id.dir = 180
		
	}
}

function timers(a1,a2){
	
	a1--
	
	if (a1<=0){
		
		return a2
		
	}
}

function parando(){
	
	if (!place_meeting(x,y,obj_camera)) exit;
	
}

function invisivel(){
	
	if (place_meeting(x,y,obj_camera)) draw_self()
	
}
	
function debugando(text,numb,ids){
	
	//obj_camera.escala,instance_place(x,y,obj_colisao_camera).i,obj_camera.alvo.object_index,cpos[cap][roo][0]),cpos[cap][roo][1]
	//-1 = camera -2 = colisao -3 = escalada
	
	static index = 0
	
	var gw = display_get_gui_width()-20
	var tmd = array_length(text)

	var cn = gamepad_is_connected(0)

	if (usa_controle(controles.deb_a,1))    global.debug = !global.debug
	
	if (global.debug){
		
		draw_set_halign(fa_right)
			
		var men_tec =  keyboard_check_pressed(vk_down)	or	 gamepad_button_check_pressed(0,gp_padu)
		var mas_tec =  keyboard_check_pressed(vk_up)	or	 gamepad_button_check_pressed(0,gp_padd)
		var alt_tec = (keyboard_check_pressed(vk_alt)	or	 gamepad_button_check_pressed(0,gp_face1)) and !global.pause
	
		if (keyboard_check_pressed(men_tec)) index++//index--
		if (keyboard_check_pressed(mas_tec))    index--
		
		if (index=tmd) index = 0				  
		if (index<0) index=tmd-1
			
		for (var i=0;i<tmd;i++){
			
			#region Resolvendo questoes
			
			switch(numb[i]){
				
				case -1:
					
					var c = [0,0,0,0,0,0,0,obj_camera.escala,obj_camera.roo,obj_camera.alvo.object_index,obj_camera.x,obj_camera.y]
					
					numb[i] = c[i]
					
				break;
				
			}
			
			#endregion
			
			#region Sendo um menu
			
			if (i = index){
				
				draw_set_color(c_yellow)
				
				if (alt_tec){
					
					if (variable_instance_exists(ids[index],text[index])){
					
						variable_instance_set(ids[index],text[index],get_integer("Qual vai ser o valor da " + text[index] + " ?",0))
					
					}else if (variable_global_exists(text[index])){
						
						variable_global_set(text[index],get_integer("Qual vai ser o valor da " + text[index] + " ?",0))
					
					}
				}
			}
			
			#endregion
			
			draw_text(gw,25+15*i,text[i] + ": " + string(numb[i]))
			
			draw_set_color(-1)
			
		}
		
		draw_set_halign(fa_left)
	
		draw_set_halign(-1)
	
	}

	
}

function cria_minis(_x,_y,obj,qtd,spr,index){
	
    var bloc = instance_create_layer(_x,_y,"Level",obj)
    
    bloc.image_angle = image_angle
    
    bloc.image_xscale = image_xscale / qtd 
    bloc.image_yscale = 1//image_yscale / qtd 
    
    bloc.sprite_index = spr
	
    bloc.pai	= id
    bloc.i		= index
    bloc.cor	= global.parts_cores[index]
    bloc.velp	= global.parts_vel	[index]
    bloc.distc	= global.parts_distc[index]
    bloc.danos	= global.parts_danos[index]
    
	return bloc
	
}

#endregion
