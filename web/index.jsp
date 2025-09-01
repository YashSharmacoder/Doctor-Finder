<%@include file="c1.jsp" %>

<script type="text/javascript">
function find_doctor(str)
{
	var xmlhttp;
	if (str.length==0)
  	{ 
  		document.getElementById("s1").innerHTML="";
  		return;
  	}
	if (window.XMLHttpRequest)
  	{// code for IE7+, Firefox, Chrome, Opera, Safari
  		xmlhttp=new XMLHttpRequest();
  	}
	else
  	{// code for IE6, IE5
  		xmlhttp=new ActiveXObject("Microsoft.XMLHTTP");
  	}
	
	xmlhttp.onreadystatechange=function()
  	{
  		if (xmlhttp.readyState==4 && xmlhttp.status==200)
    		{
    				document.getElementById("s1").innerHTML=xmlhttp.responseText;
    		}
  	}
	xmlhttp.open("GET","search.jsp?q="+str,true);
        
	xmlhttp.send();
}
</script>

<script type="text/javascript">
function find_speciality(str)
{
	var xmlhttp;
	if (str.length==0)
  	{ 
  		document.getElementById("s2").innerHTML="";
  		return;
  	}
	if (window.XMLHttpRequest)
  	{// code for IE7+, Firefox, Chrome, Opera, Safari
  		xmlhttp=new XMLHttpRequest();
  	}
	else
  	{// code for IE6, IE5
  		xmlhttp=new ActiveXObject("Microsoft.XMLHTTP");
  	}
	
	xmlhttp.onreadystatechange=function()
  	{
  		if (xmlhttp.readyState==4 && xmlhttp.status==200)
    		{
    				document.getElementById("s2").innerHTML=xmlhttp.responseText;
    		}
  	}
	xmlhttp.open("GET","search1.jsp?q="+str,true);
        
	xmlhttp.send();
}
</script>

<script type="text/javascript">
function find_address(str)
{
	var xmlhttp;
	if (str.length==0)
  	{ 
  		document.getElementById("s3").innerHTML="";
  		return;
  	}
	if (window.XMLHttpRequest)
  	{// code for IE7+, Firefox, Chrome, Opera, Safari
  		xmlhttp=new XMLHttpRequest();
  	}
	else
  	{// code for IE6, IE5
  		xmlhttp=new ActiveXObject("Microsoft.XMLHTTP");
  	}
	
	xmlhttp.onreadystatechange=function()
  	{
  		if (xmlhttp.readyState==4 && xmlhttp.status==200)
    		{
    				document.getElementById("s3").innerHTML=xmlhttp.responseText;
    		}
  	}
	xmlhttp.open("GET","search_Doctor.jsp?q="+str,true);
        
	xmlhttp.send();
}
</script>


<script type="text/javascript">
function find_Medical(str)
{
	var xmlhttp;
	if (str.length==0)
  	{ 
  		document.getElementById("s4").innerHTML="";
  		return;
  	}
	if (window.XMLHttpRequest)
  	{// code for IE7+, Firefox, Chrome, Opera, Safari
  		xmlhttp=new XMLHttpRequest();
  	}
	else
  	{// code for IE6, IE5
  		xmlhttp=new ActiveXObject("Microsoft.XMLHTTP");
  	}
	
	xmlhttp.onreadystatechange=function()
  	{
  		if (xmlhttp.readyState==4 && xmlhttp.status==200)
    		{
    				document.getElementById("s4").innerHTML=xmlhttp.responseText;
    		}
  	}
	xmlhttp.open("GET","SearchMedical.jsp?q="+str,true);
        
	xmlhttp.send();
}
</script>


<div class="index" style="margin-left: 250px; margin-top: 200px;">
<h3 >
<br>Find your doctor</h3>
    <p >Doctor Name: <br><input type="text" onkeyup="find_doctor(this.value)" /></p>
    <p> <span id="s1"></span></p>
    <hr>

    <p >Speciality:<br> <input type="text" onkeyup="find_speciality(this.value)" /></p>
    <p> <span id="s2"></span></p>
    <hr>
    <p>Doctor_Address:<br><input type="text" onkeyup="find_address(this.value)"/></p>
    <p>
        <span id="s3"></span>
    </p>
    <hr>
    <p>Medical Name:<br><input type="text" onkeyup="find_Medical(this.value)"/></p>
    <p>
        <span id="s4"></span>
    </p>
    <hr>

</div>

<%@include file="c2.jsp" %>