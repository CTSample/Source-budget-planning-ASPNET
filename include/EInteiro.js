/*
funcao:		EInteiro
versao:		1.0
release: 	09/03/1999
entrada:	suposto inteiro a ser validado
saida:		TRUE: qdo NUMERO eh um inteiro valido
		FALSE: qdo NUMERO nao eh um inteiro valido.
*/


function EInteiro(numero)
{
	var inteiroValido = true;

	for (i=0; i < numero.length; i++)
	{
		if(isNaN(parseInt(numero.charAt(i))))
		{
			inteiroValido = false;
			break;
		}
	}
	
	return inteiroValido;
}
