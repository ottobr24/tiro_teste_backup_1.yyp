#region Textos

enum texto {
	
	#region Menu
	
	menu		,
	posit		,
	shake		,
	resol		,
	idiom		,
	pause		,
	corrd		,
	cria_zumbi	,
	acesso		,
	
	#endregion
	
}

enum cria_zumbi{
	
	rod,
	
}

#region Acessorios

enum acessorios{
	
	ace_cor,
	ace_troca,
	ace_mods,
	
}

enum acesso_cor {
	
	a_pret	,	
	a_larj	,
	a_m16	,
	a_clas	,
	a_neve	,
	a_seprt	,
	a_lima	,
	a_camu	,
	a_vedc	,
	a_bege	,
	a_verd	,
	a_arei	,
	a_arid	,
	a_prtcz	,
	a_madn	,
	a_madv	,
	a_brac	,
	a_cinz	,
	a_mad	,
	a_cinzbr,
	a_prat	,
	a_ouro	,
	
}

enum acesso_mod {
	
	a_geral,
	a_pentes,
	a_coronhas,
	a_miras,
	a_fores,
	a_conversao,
	a_gatilho,
	a_guarda,
	a_balas,
	a_bocas,

}

#region Mods

enum acesso_geral{
	
	ag_grip		,	
	ag_cores	,
	ag_miraf	,
	ag_miraa1	,
	ag_miraa2	,
	ag_nada		,
	ag_lant		,
	ag_laser	,
	ag_pente	,
	ag_pica1	,
	ag_pica2	,
	ag_cor		,
	ag_gran		,
	ag_gran_m7	,
	ag_madeir	,
	ag_cano		,
	ag_coron	,
	ag_ajust	,
	ag_tatic	,
	
}

enum acesso_pentes{
	
	ap_7	,
	ap_15	,
	ap_17	,
	ap_22	,
	ap_11	,
	ap_32	,
	ap_40	,
	ap_20	,
	ap_30	,
	ap_60	,
	ap_200	,
	ap_100	,
	ap_um	,
	ap_speed,
	ap_mun	,
	
}

enum acesso_coronha{
	
	acr_pesada	,
	acr_estend	,
	acr_retrai	,
	acr_tatica	,
	acr_madeira ,
	acr_dobra	,
	acr_leve	,
	acr_ajust	,
	acr_normal	,
	
}

enum acesso_miras{
	
	am_pk		,
	am_red		,
	am_holo		,
	am_acog		,
	am_1P87		,
	am_l2a2		,
	am_teles	,
	am_hkg		,
	am_alca		,
	am_alcafn	,
	am_mag3		,
	am_mag4		,
	am_mag5		,
	am_teles6x	,
	am_teles410x,
	am_teles10x	,
	am_teles8x	,
	am_teles9x	,
	am_prisma	,
	
}

enum acesso_fore{
	
	af_rk	,
	af_afg	,
	af_bipe	,
	af_tripe,
	af_pente,
	
}

enum acesso_convers{
	
	acv_semi,
	acv_auto,
	acv_raja,
	
}

enum acesso_gatilho{
	
	ag_pad ,
	ag_suav,
	
}

enum acesso_guarda{
	
	agm_guarda,
	
}

enum acesso_balas{
	
	abl_buck,
	abl_slug,
	abl_bird,
	
}

enum acesso_boca{
	
	ab_sile	,
	ab_rosca,
	ab_freio,
	ab_dp1	,
	ab_dp2	,
	ab_dp3	,
	
}

#endregion

#endregion

#endregion

enum objetos{
	
	parede		,
	porta		,
	player		,
	inimigo		,
	npc			,
	vidro		,
	zumbi		,
	zumbi_swat	,
	zumbi_corre	,
	zumbi_exp	,
	mesa_mod	,
	elevador	,
	grade		,
	porta_grade	,
	portao		,
	bola		,
	gol			,
	
}

enum armas{
	
	rt				,
	colt			,
	rhino			,
	m500			,
	m1911			,
	glock			,
	m9				,
	usp				,
	fnx				,
	desert_eagle	,
	mp9				,
	uzi				,
	mac				,
	vector			,
	pp				,
	m1897			,
	m1014			,
	a681			,
	dp				,
	saiga			,
	ak_47			,
	fal				,
	g3				,
	aek				,
	ar				,
	m4a1			,
	ak_12			,
	hk416			,
	acr				,
	scar			,
	xm7				,
	ia				,
	bar				,
	m1				,
	win				,
	lee				,
	kar				,
	m249			,									
	
}
	
enum controles{
	
	anda_d		,
	anda_e		,
	anda_c		,
	anda_b		,
	anda_co		,
	anda_f		,
	anda_ch		,
	anda_s		,
		  
		  
		  
	arma_a		,
	arma_m		,
	arma_g		,
	arma_l		,
	arma_c		,
	arma_b		,
	arma_e		,
	arma_r		,
	arma_t		,
	arma_at		,
	arma_pt		,
	arma_drop	,
	
	
	
	menu_c		,
	menu_b		,
	menu_e		,
	menu_d		,
	menu_a		,
	menu_m		,
				
				
				
	mod_a		,
	mod_m		,
	mod_d		,
	mod_e		,
	mod_at		,
	mod_pt		,
	mod_c		,
	mod_b		,
	mod_s		,
	mod_cm		,
				
	deb_a		,
	
}
	