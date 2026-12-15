function substituir(texto, procurar, novo)
/*
funcao: substituir
versao:		1.0
release: 	08/07/1998
entrada: 
	texto: texto a ser verificado
	procurar: texto a ser procurado
	novo: texto a ser substituido
saida:
	texto com as devidas aletracoes apos as substituicoes necessarias.
-
procura pela ex
*/

{
	
	len = procurar.length;
	pos = texto.indexOf(procurar);
	
	while (pos > -1)
	{
		parte1 = texto.substring(0, pos);
		parte2 = texto.substring(pos + len , texto.length);
		texto = parte1 + novo + parte2;
		pos = texto.indexOf(procurar);
	}
	
	return texto;
}
