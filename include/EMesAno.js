function EMesAno(data)
{
	if (data.length != 7)
		return false;
		
	if(data.charAt(2) != '/')
		return false;
	
	if(parseInt(data.substring(0,3)) > 12 ^ isNaN(parseInt(data.substring(0,3))))
		return false;

	
	if(parseInt(data.substring(3,8)) < 1900 ^ isNaN(parseInt(data.substring(3,8))))
		return false;

	else
		return true;

}