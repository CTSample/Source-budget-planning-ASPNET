function DuplicaCaracteres(texto, caract)
/*
funcao: DuplicaCaracteres
versao:		1.0
release: 	13/07/1998
entrada:
	texto: texto que contem os caracteres a serem duplicados
	caract: caractere a ser duplicado
saida:
	texto com os caracteres duplicados
-
procura pela existencia de caracateres (pas
*/
{
	texto = substituir(texto,caract + caract,caract);
	
	len = texto.length;
	pos=0;
	while (pos < len)
	{
		mychar = texto.charAt(pos);
		cDep = texto.charAt(pos+1);
		if ((mychar == caract) && (cDep != mychar))
		{			
			parte1 = texto.substring(0, pos+1);
			parte2 = texto.substring(pos + 1 , texto.length);
			texto = parte1 + caract + parte2;
			pos++;
		}
		pos++;
		len = texto.length;
	}
	
	return texto;
}
