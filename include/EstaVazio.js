function EstaVazio(texto)
/*
funcao EstaVazio
versao:		2.0
release: 	23/07/1998
entrada: campo a ser validado
saida:
	TRUE: qdo campo esta em branco.
	FALSE:  qdo TEXTO contém caracteres válidos.

Verifica se um texto esta ou nao vazio
*/

{

	//Caracteres considerados em Branco
	var enter1 = "\n",
		enter2 = "\r",
		espaco = " ",
		tab = "\t";
	
	if (texto =="")
	{
		return true;
	}
	
	//A verifica se o caracter selecionada possui valor vahlido
   for (var indice = 0; indice < texto.length; indice++)
	{
 		if (texto.charAt(indice) != espaco && texto.charAt(indice) != tab &&
			texto.charAt(indice) != enter1 && texto.charAt(indice) != enter2 )
			return false;
	}
   return true;
}
