function SoNum(e){
	//var codigo = (window.Event) ? e.which : e.keyCode;

	var codigo;
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}

	if (((codigo < 48) || (codigo > 57)) && (codigo != 44) && (codigo != 47)) return false;
}