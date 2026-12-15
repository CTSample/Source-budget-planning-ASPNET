function splitstr(str, strdiv)
/*
funcao: splitstr
versao:		1.0
release: 	10/07/1998
entrada: 
	str: string a ser fividida
	strdiv: caractere(s) que divide(m) o parametro str
saida:
	Array com cada parte do str dividido
-
Funcao usada para substituir o metodo .split() do objeto strin
*/
{

	var vetret, vetpos, ocorr, i, i2, ini, fim;
	ocorr = 0;
	
	for (i=0; i < str.length; i++)
	{
		if ( str.charAt(i) == strdiv)
		{
			ocorr++;
		}
	}

	vetret = new Array(ocorr);
	vetpos = new Array(ocorr);
	i2=0;
	
	for (i=0; i < str.length; i++)
	{
		if ( str.charAt(i) == strdiv)
		{
			vetpos[i2]=i;
			i2++;
		}
	}

	i2=0; ini=0; fim=0;
	
	for (i=0; i<ocorr+1; i++)
	{
		if(i == vetpos.length)
			fim = str.length;
		else
			fim = vetpos[i];
			
		vetret[i]=str.substring(ini, fim);
		ini = vetpos[i]+1;
	}

	return vetret;
}
