draw_self()
vendo_tudo()

desenha_barra(vida,vida_max,100,20,c_black,c_green,x,y-50)

if (global.debug){
	
	var dir = direction + coid
	var dist = 96
			
	var ix = !adi ? -1 : 1
	var ang = ix > 0 ? dir : dir+180
	
	draw_text(x,y-40		,[mxp2,myp2,mxp3,myp3])
	draw_text(x,y-60		,[mxp,myp,mouse_x,mouse_y])
	draw_sprite(spr_a_681,0,mxp2,myp2)
	
	draw_circle(x,y,dist,1)
	
	//draw_text(x,y-60	,cy3	)
	//draw_text(x,y-80	,arma.x	)
	//draw_text(x,y-100	,arma.y	)
	
}
