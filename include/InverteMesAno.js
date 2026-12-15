function InverteMesAno(texto, divisor)
/*
funcao: InverteMesAno
versao:		2.0
release: 	03/03/1990
entrada: 
	texto: data no formato "mm/aaaa"
saida:
	texto: caso seja possível inverter: data no formato "aaaa-mm" ou aaaamm, caso contrario "".
-
OBS: necessita as funcoes:
	-substituir
	-splitstr
	-ENumero
*/

{
	var dt_array, RetVal;
	
	texto = substituir(texto, "-", "/");

	if (texto.indexOf("/") == -1 )
		return "";

	
	dt_array = splitstr(texto,"/");

	if (dt_array.length != 2)
		return "";

	//Verifica se o mes estah no intervalo [1,12]
	if( ((dt_array[0]>=1 && dt_array[0]<=12)==false) || (dt_array[1].length != 4) )
		return "";
	
	if(divisor != "")
		RetVal = dt_array[1] + dt_array[0];
	else
		RetVal = dt_array[1] + divisor + dt_array[0];

	return RetVal;
}
