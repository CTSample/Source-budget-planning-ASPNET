// Autor: David
// Data: 31/03/99
// Descriçao: Retorna o valor sem espacos
// Corrigido por Julio : 09/10/2012
// Correção : pValor.substr(pValor.length-1,pValor.length)

function Trim(pValor)
{
	// Faz trim do campo
	while ((pValor.length>0) && (pValor.substr(0,1)==' '))
		pValor = pValor.substr(1);
  
    
	while ((pValor.length>0) && (pValor.substr(pValor.length-1,pValor.length)==' '))
		pValor = pValor.substr(0,pValor.length-1);

	return pValor;
}


function Trim2 (str){     return str.replace (/^\s+|\s+$/g, '');}
