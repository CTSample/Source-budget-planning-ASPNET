<%
	function MesExtenso(ByVal NumMes)
		if Len(Trim(NumMes))>2 then
			MesExtenso = "/" & Left(NumMes,4)
			NumMes = CInt(Right(NumMes,2))

			'Este trecho de código estava...

			select case NumMes
				case 1	MesExtenso = "janeiro" & MesExtenso
				case 2	MesExtenso = "fevereiro" & MesExtenso
				case 3	MesExtenso = "março" & MesExtenso
				case 4	MesExtenso = "abril" & MesExtenso
				case 5	MesExtenso = "maio" & MesExtenso
				case 6	MesExtenso = "junho" & MesExtenso
				case 7	MesExtenso = "julho" & MesExtenso
				case 8	MesExtenso = "agosto" & MesExtenso
				case 9	MesExtenso = "setembro" & MesExtenso
				case 10	MesExtenso = "outubro" & MesExtenso
				case 11	MesExtenso = "novembro" & MesExtenso
				case 12	MesExtenso = "dezembro" & MesExtenso
			end select

		else
			MesExtenso = ""
		end if

		'... AQUI
		'Modificado por William em 29/11/1999 devido a problemas apresentados pelas páginas
		'que utilizavam esta função - não nenhuma funcionalidade fora do contexto que eu
		'estava corrigindo (página pre_examservico_alt.asp)
		
	end function
%>
