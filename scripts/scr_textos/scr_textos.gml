function seta_texto(){

	var c = global.controles
	
	#region Textos Real

	#region Extras

#region Controles Text

var controles_texto = [

[

"Player",
"",
"Direita: "					,//+ c[controles.anda_d	][global.controle][0][0],		//anda_d	,
"Esquerda: "				,//+ c[controles.anda_e	][global.controle][0][0],		//anda_e	,
"Cima: "					,//+ c[controles.anda_c	][global.controle][0][0],		//anda_c	,
"Baixo: "					,//+ c[controles.anda_b	][global.controle][0][0],		//anda_b	,
"Correr: "					,//+ c[controles.anda_f	][global.controle][0][0],		//anda_f	,	
"Interação: "				,//+ c[controles.anda_f	][global.controle][0][0],		//anda_f	,	
"Chute na Porta: "					,//+ c[controles.anda_ch	][global.controle][0][0],		//anda_ch	,
"Pause: "					,//+ c[controles.anda_s	][global.controle][0][0],		//anda_s																		//anda_m	,
"",																					
"Armas",																			
"",																						  
"Atiro: "					,//+ c[controles.arma_a	][global.controle][0][0],		//arma_a	,	  
"Mira: "					,//+ c[controles.arma_m	][global.controle][0][0],		//arma_m	,		  
"Granada: "					,//+ c[controles.arma_g	][global.controle][0][0],		//arma_g	,		  
"Laser: "					,//+ c[controles.arma_l	][global.controle][0][0],		//arma_l	,
"Inclina Cima: "			,//+ c[controles.arma_c	][global.controle][0][0],		//arma_c	,
"Inclina Baixo: "			,//+ c[controles.arma_b	][global.controle][0][0],		//arma_b	,
"Engatilha: "				,//+ c[controles.arma_e	][global.controle][0][0],		//arma_e	,
"Recarrega: "				,//+ c[controles.arma_r	][global.controle][0][0],		//arma_r	,
"Equipa / Desequipa: "		,//+ c[controles.arma_t	][global.controle][0][0],		//arma_t	,
"Arma Anterior: "			,//+ c[controles.arma_at	][global.controle][0][0],		//arma_at	,
"Próxima Arma: "			,//+ c[controles.arma_pt	][global.controle][0][0],		//arma_pt	,
"Dropar Arma: "				,//+ c[controles.arma_pt	][global.controle][0][0],		//arma_drop	,
"",							//													
"Menu",						//													
"",							//													
"Cima: "					,//+ c[controles.menu_c	][global.controle][0][0],		//menu_c	,
"Baixo: "					,//+ c[controles.menu_b	][global.controle][0][0],		//menu_b	,
"Esquerda: "				,//+ c[controles.menu_e	][global.controle][0][0],		//menu_e	,
"Direita: "					,//+ c[controles.menu_d	][global.controle][0][0],		//menu_d	,
"Ação: "					,//+ c[controles.menu_a	][global.controle][0][0],		//menu_a	,
"Mouse: "					,//+ c[controles.menu_m	][global.controle][0][0],		//menu_m	,
"",							//														//		
"Modificação",				//														//		
"",							//														//		
"Ação: "					,//+ c[controles.mod_a		][global.controle][0][0],		//mod_a	,
"Ação de mouse: "			,//+ c[controles.mod_m		][global.controle][0][0],		//mod_m	,
"Direita: "					,//+ c[controles.mod_d		][global.controle][0][0],		//mod_d	,
"Esquerda: "				,//+ c[controles.mod_e		][global.controle][0][0],		//mod_e	,
"Arma Anterior: "			,//+ c[controles.mod_at	][global.controle][0][0],		//mod_at	,
"Próxima Arma : "			,//+ c[controles.mod_pt	][global.controle][0][0],		//mod_pt	,
"Cima: "					,//+ c[controles.mod_c		][global.controle][0][0],		//mod_c	,
"Baixo: "					,//+ c[controles.mod_b		][global.controle][0][0],		//mod_b	,
"Volta: "					,//+ c[controles.mod_s		][global.controle][0][0],		//mod_s	,
"Compra: "					,//+ c[controles.mod_cm	][global.controle][0][0],		//mod_cm	,
"",																					
"Voltar",																		

],
[
"Player",
"",
"Right: "					,//+ c[controles.anda_d	][global.controle][0][0],		//anda_d	,
"Left: "					,//+ c[controles.anda_e	][global.controle][0][0],		//anda_e	,
"Up: "						,//+ c[controles.anda_c	][global.controle][0][0],		//anda_c	,
"Down: "					,//+ c[controles.anda_b	][global.controle][0][0],		//anda_b	,
"Run: "				,//+ c[controles.anda_f	][global.controle][0][0],		//anda_f	,	
"Interaction: "				,//+ c[controles.anda_f	][global.controle][0][0],		//anda_f	,	
"Kick Door: "				,//+ c[controles.anda_ch	][global.controle][0][0],		//anda_ch	,
"Pause: "					,//+ c[controles.anda_s	][global.controle][0][0],		//anda_s																		//anda_m	,
"",																				
"Guns",																		
"",																					  
"Shoot: "					,//+ c[controles.arma_a	][global.controle][0][0],		//arma_a	,	  
"Aim: "						,//+ c[controles.arma_m	][global.controle][0][0],		//arma_m	,		  
"Granade: "					,//+ c[controles.arma_g	][global.controle][0][0],		//arma_g	,		  
"Laser: "					,//+ c[controles.arma_l	][global.controle][0][0],		//arma_l	,
"Lean Up: "					,//+ c[controles.arma_c	][global.controle][0][0],		//arma_c	,
"Lean Down: "				,//+ c[controles.arma_b	][global.controle][0][0],		//arma_b	,
"Cock :) : "				,//+ c[controles.arma_e	][global.controle][0][0],		//arma_e	,
"Reload: "					,//+ c[controles.arma_r	][global.controle][0][0],		//arma_r	,
"Equip / Unequip: "			,//+ c[controles.arma_t	][global.controle][0][0],		//arma_t	,
"Weapon Previous: "			,//+ c[controles.arma_at	][global.controle][0][0],		//arma_at	,
"Next Weapon: "				,//+ c[controles.arma_pt	][global.controle][0][0],		//arma_pt	,
"Drop Weapon: "				,//+ c[controles.arma_pt	][global.controle][0][0],		//arma_drop	,
"",							//													
"Main Menu",						//													
"",							//													
"Up: "						,//+ c[controles.menu_c	][global.controle][0][0],		//menu_c	,
"Down: "					,//+ c[controles.menu_b	][global.controle][0][0],		//menu_b	,
"Left: "					,//+ c[controles.menu_e	][global.controle][0][0],		//menu_e	,
"Right: "					,//+ c[controles.menu_d	][global.controle][0][0],		//menu_d	,
"Action: "					,//+ c[controles.menu_a	][global.controle][0][0],		//menu_a	,
"Mouse: "					,//+ c[controles.menu_m	][global.controle][0][0],		//menu_m	,
"",																					//		
"Modification",																		//		
"",																					//		
"Action: "					,//+ c[controles.mod_a		][global.controle][0][0],		//mod_a	,
"Action W Mouse: "			,//+ c[controles.mod_m		][global.controle][0][0],		//mod_m	,
"Right: "					,//+ c[controles.mod_d		][global.controle][0][0],		//mod_d	,
"Left: "					,//+ c[controles.mod_e		][global.controle][0][0],		//mod_e	,
"Weapon Previous: "			,//+ c[controles.mod_at	][global.controle][0][0],		//mod_at	,
"Next Weapon: "				,//+ c[controles.mod_pt	][global.controle][0][0],		//mod_pt	,
"Up: "						,//+ c[controles.mod_c		][global.controle][0][0],		//mod_c	,
"Down: "					,//+ c[controles.mod_b		][global.controle][0][0],		//mod_b	,
"Back: "					,//+ c[controles.mod_s		][global.controle][0][0],		//mod_s	,
"Buy: "						,//+ c[controles.mod_cm	][global.controle][0][0],		//mod_cm	,
"",																					
"Back",
]

]

#endregion

#endregion
	
	#region Menu

var menu = 

[

[

["Jogar","Armas","Configuração","Sair"],
["Sons","Efeitos","Idioma","Resolução","Gameplay","Controles","Voltar"],
["Volume dos efeitos: ","Volume da música: ","Voltar"],
["Tremida da tela: ","Voltar"],
["","Voltar"],
["Tela cheia: ","Resolução: ","Exibição: ","Voltar"],
["Zumbis","Humanos","Voltar"],
["Level 1","Level 2","Voltar"],
["1 Player","2 Players","Voltar"],
controles_texto[0],																					
																					
[""],
["Reload Automático: ","Corrida: ", "Voltar"],																				
																					
],																					
																				
[																				
																				
["Play","Guns","Settings","Exit"],
["Sounds","Effects","Language","Resolution","Gameplay","Controls","Back"],
["Effects Volume: ","Music Volume: ","Back"],
["Screen Shake: ","Back"],
["","Back"],
["Full Screen: ","Resolution: ","Display: ","Back"],
["Zombies","Humans","Back"],
["Level 1","Level 2","Back"],
["1 Player","2 Players","Back"],
controles_texto[1],					
[""],
["Auto Reload: ","Run: ", "Back"],

]

]

#endregion
	
	#region Positivo/Negativo

var pos = [

["Não","Sim"],
["No","Yes"],

]

#endregion
	
	#region Shake

var shake = [

["Normal","Diminuido","Zero"],
["Normal","Less","No"],

]

#endregion
	
	#region Resulucao

var resu = 

[

[

["Modo Janela","Tela Cheia"],
["16:9","4:3"],
[["640x360","1024x576","1280x720","1536x864","1792x1008","1920x1080"],["640x480","800x600","1024x768"]]

],

[

["Window Mode","Full Screen"],
["16:9","4:3"],
[["640x360","1024x576","1280x720","1536x864","1792x1008","1920x1080"],["640x480","800x600","1024x768"]]

]

]

#endregion
	
	#region Idiomas

var idio = ["Português","English"]

#endregion
	
	#region Pause

var pause = 

[

[

["Resumir","Resetar","Armas","Configurações","Sair pro menu","Sair do jogo"],
["Sons","Efeitos","Idioma","Resolução","Gameplay","Controles","Voltar"],
["Volume dos efeitos: ","Volume da música: ","Voltar"],
["Tremida da tela: ","Voltar"],
["","Voltar"],
["Tela cheia: ","Resolução: ","Exibição: ","Voltar"],
["Zumbis","Humanos","Voltar"],
["Level 1","Voltar"],
["1 Player","2 Players","Voltar"],
controles_texto[0],
[""],
["Reload Automático: ","Corrida: ", "Voltar"],

],

[

["Resume","Reset","Guns","Settings","Exit to menu","Exit game"],
["Sounds","Effects","Language","Resolution","Gameplay","Controls","Back"],
["Effects volume: ","Music volume: ","Back"],
["Screen Shake: ","Back"],
["","Back"],
["Full screen: ","Resolution: ","Display: ","Back"],
["Zombies","Humans","Voltar"],
["Level 1","Voltar"],
["1 Player","2 Players","Voltar"],
controles_texto[1],
[""],
["Auto Reload: ","Run: ", "Back"],

]

]

#endregion
	
	#region Corrida

var corrid = 
[

["Alternar"	,"Segurar"],
["Hold"		,"Toggle"]

]

#endregion
	
	#region Criador_de_zumbis

var rod = ["Rodada: ","Wave: "]

#endregion
	
	#region Acessorios
	
	#region Acessorio Cor
	
	//"Preto""Laranja""M16""Clássica","Neve","Semi Preto""Lima""\"Camuflado\"""Verde claro""Bege","Verde","Areia""Árido""Preto/Cinza","Madeira Nova","Madeira Velha""Branco""Cinza""Madeira""Cinza/Branco""Prata","Ouro"
	var a_pret		= ["Preto"			,"Black"		]
	var a_larj		= ["Laranja"		,"Orange"		]
	var a_m16		= ["M16"			,"M16"			]
	var a_clas		= ["Clássica"		,"Classic"		]
	var a_neve		= ["Neve"			,"Snow"			]
	var a_seprt		= ["Semi Preto"		,"Semi-Black"	]
	var a_lima		= ["Lima"			,"Lime"			]
	var a_camu		= ["\"Camuflado\""	,"\"Camo\""		]
	var a_vedc		= ["Verde Claro"	,"Light Green"	]
	var a_bege		= ["Bege"			,"Beige"		]
	var a_verd		= ["Verde"			,"Green"		]
	var a_arei		= ["Areia"			,"Sand"			]
	var a_arid		= ["Árido"			,"Tan"			]
	var a_prtcz		= ["Preto/Cinza"	,"Black/Gray"	]
	var a_madn		= ["Madeira Nova"	,"New Wood"		]
	var a_madv		= ["Madeira Velha"	,"Old Wood"		]
	var a_brac		= ["Branco"			,"White"		]
	var a_cinz		= ["Cinza"			,"Gray"			]
	var a_mad		= ["Madeira"		,"Wood"			]
	var a_cinzbr	= ["Cinza/Branco"	,"Gray/White"	]
	var a_prat		= ["Prata"			,"Silver"		]
	var a_ouro		= ["Ouro"			,"Gold"			]
	
	var ace_cor = [a_pret,a_larj,a_m16,a_clas,a_neve,a_seprt,a_lima,a_camu,a_vedc,a_bege,a_verd,a_arei,a_arid,a_prtcz,a_madn,a_madv,a_brac,a_cinz,a_mad,a_cinzbr,a_prat,a_ouro]
	
	#endregion
	
	#region Acessorios Troca COr
	
	var ace_troca = ["Trocar as cores","Change all colors"]
	
	#endregion
	
	#region Acessorios
	
	#region Geral

	var ag_grip		= ["Grip"				,"Grip"					]
	var ag_cores	= ["Cores"				,"Colors"				]
	var ag_miraf	= ["Mira fixa"			,"Fixed sight"			]
	var ag_miraa1	= ["Mira ajustável"		,"Adjustable sight"		]
	var ag_miraa2	= ["Miras ajustáveis"	,"Adjustable sights"	]
	var ag_nada		= ["Nada"				,"None"					]
	var ag_lant		= ["Lanterna"			,"Flashlight"			]
	var ag_laser	= ["Laser"				,"Laser"				]
	var ag_pente	= ["Pente"				,"Magazine"				]
	var ag_pica1	= ["Picatinny"			,"Picatinny"			]
	var ag_pica2	= ["Trilho Picatinny"	,"Picatinny rail"		]
	var ag_cor		= ["Cor"				,"Color"				]
	var ag_gran		= ["Lança Granadas"		,"Grenade launcher"		]
	var ag_gran_m7	= ["M7 Lança Granadas"	,"M7 Grenade launcher"	]
	var ag_madeir	= ["Madeira"			,"Wood"					]
	var ag_cano		= ["Cano"				,"Barrel"				]
	var ag_coron	= ["Coronha"			,"Stock"				]
	var ag_ajust	= ["Ajustável"			,"Adjustable"			]
	var ag_tatic	= ["Tática"				,"Tactical"				]
	
	var ag_geral	= [ag_grip,ag_cores	,ag_miraf,ag_miraa1,ag_miraa2,ag_nada,ag_lant,ag_laser,ag_pente,ag_pica1,ag_pica2,ag_cor		,ag_gran		,ag_gran_m7	,ag_madeir	,ag_cano		,ag_coron	,ag_ajust	,ag_tatic	,]
	
	#endregion
	
	#region Pentes
	
	var ap_7		= ["Pente 7x"		,"7x magazine"		]
	var ap_15		= ["Pente 15x"		,"15x magazine"		]
	var ap_17		= ["Pente 17x"		,"17x magazine"		]
	var ap_22		= ["Pente 22x"		,"22x magazine"		]
	var ap_11		= ["Pente 11x"		,"11x magazine"		]
	var ap_32		= ["Pente 32x"		,"32x magazine"		]
	var ap_40		= ["Pente 40x"		,"40x magazine"		]
	var ap_20		= ["Pente 20x"		,"20x magazine"		]
	var ap_30		= ["Pente 30x"		,"30x magazine"		]
	var ap_60		= ["Pente 60x"		,"60x magazine"		]
	var ap_200		= ["200x"			,"200x"				]
	var ap_100		= ["100x"			,"100x"				]
	var ap_um		= ["Um por um"		,"One by one"		]
	var ap_speed	= ["Speed loader"	,"Speed loader"		]
	var ap_mun		= ["Munição extra"	,"Extra ammo"		]
	
	var ap_pentes = [ap_7  ,ap_15 ,ap_17 ,ap_22 ,ap_11 ,ap_32 ,ap_40 ,ap_20 ,ap_30 ,ap_60 ,ap_200,ap_100,ap_um,ap_speed,ap_mun]
	
	#endregion
	
	#region Coronhas

	var acr_pesada	= ["Coronha Pesada"		,"Stock Heavy"		]
	var acr_estend	= ["Coronha Estendida"	,"Extended Stock"	]
	var acr_retrai	= ["Coronha Retraida"	,"Retracted Stock"	]
	var acr_tatica	= ["Coronha Tática"		,"Tactical Stock"	]
	var acr_madeira = ["Coronha Madeira"	,"Wooden Stock"		]
	var acr_dobra	= ["Coronha Dobravél"	,"Folding Stock"	]
	var acr_leve	= ["Coronha Leve"		,"Lightweight Stock"]
	var acr_ajust	= ["Coronha Ajustável"	,"Adjustable Stock"	]
	var acr_normal	= ["Coronha Normal"		,"Standard Stock"	]
	
	var acr_coronhas = [acr_pesada	,acr_estend	,acr_retrai	,acr_tatica	,acr_madeira ,acr_dobra	,acr_leve	,acr_ajust	,acr_normal	]
	
	#endregion
	
	#region Miras
	
	var am_pk			= ["PK-120"					,"PK-120"					]
	var am_red			= ["Red Dot"				,"Red Dot"					]
	var am_holo			= ["Holográfica"			,"Holographic"				] 
	var am_acog			= ["ACOG"					,"ACOG"						]
	var am_1P87			= ["1P87"					,"1P87"						]
	var am_l2a2			= ["L2A2 Suit"				,"L2A2 SUIT"				]
	var am_teles		= ["Mira Telescópica"		,"Telescopic Sight"			]
	var am_hkg			= ["HK G3ZF"				,"HK G3ZF"					]
	var am_alca			= ["Alça de pegada"			,"Carry Handle"				]
	var am_alcafn		= ["Alça"					,"Carry Handle"				]
	var am_mag3			= ["Magnifier 3x"			,"3x Magnifier"				]
	var am_mag4			= ["Magnifier 4x"			,"4x Magnifier"				]
	var am_mag5			= ["Magnifier 5x"			,"5x Magnifier"				]
	var am_teles6x		= ["Mira Telescópica 1-6x"	,"1-6x Telescopic Sight"	]
	var am_teles410x	= ["Mira Telescópica 4-10x"	,"4-10x Telescopic Sight"	]
	var am_teles10x		= ["Mira Telescópica 10x"	,"10x Telescopic Sight"		]
	var am_teles8x		= ["Mira Telescópica 8x"	,"8x Telescopic Sight"		]
	var am_teles9x		= ["Mira Telescópica 9x"	,"9x Telescopic Sight"		]
	var am_prisma		= ["Mira Prismática"		,"Prismatic Sight"			]
	
	var am_miras = [am_pk		,am_red		,am_holo		,am_acog		,am_1P87		,am_l2a2		,am_teles	,am_hkg		,am_alca		,am_alcafn	,am_mag3		,am_mag4		,am_mag5		,am_teles6x	,am_teles410x,am_teles10x	,am_teles8x	,am_teles9x	,am_prisma	]
	
	#endregion
	
	#region Foregrips

	var af_rk		= ["RK-2"			,"RK-2"				]
	var af_afg		= ["AFG"			,"AFG"				]
	var af_bipe		= ["Bipé"			,"Bipod"			]
	var af_tripe	= ["Tripé"			,"Tripod"			]
	var af_pente	= ["Pente extra"	,"Extra magazine"	]
	
	var af_fores = [af_rk,af_afg,af_bipe,af_tripe,af_pente]
	
	#endregion
	
	#region Conversao

	var acv_semi	= ["Semi"		,"Semi"			]
	var acv_auto	= ["Automática"	,"Automatic"	]
	var acv_raja	= ["Rajada"		,"Burst"		]
	
	var acv_conversao = [acv_semi,acv_auto,acv_raja]
	
	#endregion
	
	#region Gatilho

	var ag_pad		= ["Gatilho Padrão"	,"Standard trigger"	]
	var ag_suav		= ["Gatilho Suave"	,"Smooth trigger"	]
	
	var ag_gatilho = [ag_pad,ag_suav]
	
	#endregion
	
	#region Guarda Mão
	
	var agm_guarda = [["Guarda Mão","Handguard"]]
	
	#endregion
	
	#region Balas
	
	var abl_buck = ["Chumbo Grosso"			,"Buck Shot"	]
	var abl_slug = ["Balote"				,"Slug"			]
	var abl_bird = ["Chumbo Míudo"			,"Bird Shot"	]
	
	var ab_balas = [abl_buck,abl_slug,abl_bird]
	
	#endregion
	
	#region Boca
	
	var ab_sile		= ["Silenciador"		,"Suppressor"		]
	var ab_rosca	= ["Protetor de rosca"	,"Thread protector"	]
	var ab_freio	= ["Freio de boca"		,"Muzzle brake"		]
	var ab_dp1		= [".710"				,".710"				]
	var ab_dp2		= [".700"				,".700"				]
	var ab_dp3		= [".720"				,".720"				]
	
	var ab_bocas = [ab_sile	,ab_rosca,ab_freio,ab_dp1,ab_dp2,ab_dp3]
	
	#endregion
	
	var ace_mods = [ag_geral,ap_pentes,acr_coronhas,am_miras,af_fores,acv_conversao,ag_gatilho,agm_guarda,ab_balas,ab_bocas]
	
	#endregion
	
	#endregion
	
	#region Textos

	global.textos = 
	
	[
	
	menu,
	pos,
	shake,
	resu,
	idio,
	pause,
	corrid,
	[rod],
	[ace_cor,ace_troca,ace_mods],
	
	]

#endregion

}

seta_texto()