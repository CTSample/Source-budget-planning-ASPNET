function ENumero(numero)
/*
funcao: ENumero
versao:		1.2
release: 	23/07/1998
entrada: 
	numero: suposto numero a ser validado
saida:
	TRUE: qdo NUMERO eh um numero valido
	FALSE: qdo NUMERO nao eh valido.
-
procura pela existencia de caracateres invalidos,
que podem causar err
*/

{
	//return !isNaN(parseInt(numero));
	var CaractereInvalido = false;

	for (i=0; i < numero.length; i++)
	{
		var Caractere = numero.charAt(i);
		if(Caractere != "." && Caractere != "," && Caractere != "-")
		{
			if (isNaN(parseInt(Caractere)))
			{
				var CaractereInvalido = true;				
			}
		}
	}
	
	return !CaractereInvalido;
}
