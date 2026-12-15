<% Function DataAtual() %>
	<script LANGUAGE="JavaScript">
		var dateObj = new Date();
		dia = dateObj.getDate();
		if (dia < 9)dia = "0" + dia;

		arrmes = new Array("01","02","03","04","05","06","07","08","09","10","11","12");
		mes = arrmes[dateObj.getMonth()];

		ano = dateObj.getYear();
		ano += 1900;
		if (ano > 3000) ano-= 1900;
		
		campo = dia + "/" + mes + "/" + ano;
		document.write(campo);
	</script>
<% End Function %>