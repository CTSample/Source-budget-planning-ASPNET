<%
function ConverteValor(Valor, byVal NumDecimais)
	dim SepContador, Contador, Separador(1)

	if IsNull(Valor) then
		ConverteValor = ""
	else
		Separador(0) = ","		' Separador de decimais
		Separador(1) = "."		' Separador de milhar
		if NumDecimais=0 then
			if Round(Valor,2)=Round(Valor,3) then
				NumDecimais=2
			else
				numDecimais=4
			end if
		end if
		ConverteValor = FormatNumber(Valor, NumDecimais, TristateTrue, TristateFalse, TristateFalse)	
		SepContador = 0
		for Contador = Len(ConverteValor) to 1 step -1
			if InStr("0123456789",Mid(ConverteValor, Contador, 1))=0 then
				ConverteValor = Left(ConverteValor,Contador-1)+Separador(SepContador)+Mid(ConverteValor,Contador+1)
				if SepContador=0 then
					SepContador=1
				end if
			end if
		next
	end if
	if Left(ConverteValor,1) = "," Then 
		ConverteValor = "0" & ConverteValor
	end if
end function
%>