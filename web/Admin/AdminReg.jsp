<%@include file="a1.jsp" %>
<style>
#w
{
        width:500px;
        
	text-align:center;
	color:#369;
        margin-left: 20px;
	background-color:#CC0;
	font-size:40px;
	border-radius:10px 10px 0px 0px;
	font-family:Arial, Helvetica, sans-serif;
	border:2px solid #000;
        margin-top:200px;
        height: 50px;
	
}
#w:hover
{
	background-color:#082744;
}

.h
{
        margin-left: 20px;
	color:#00C;
	margin-top:-14px;
	width:500px;
        height: auto;
	border:2px solid#000;
	background-color:#C93;
        margin-top:-5px; 
	border-radius:10px 10px 0px 0px;
	font-size:30px;
        margin-right: 500px;
	font-family:Verdana, Geneva, sans-serif;
}
#btn1
{
	margin-left:20px;
	font-size:30px;
	border-radius:5px 2px 5px 2px;
}
#txt1,#txt2,#txt3,#txt4,#txt5,#txt6
{
	font-family:Arial, Helvetica, sans-serif;
	text-align:center;
	font-size:36px;
	margin-left:8px;
	border-radius:2px 6px 2px 6px;
}
#btn1:hover
{
	background-color:#09C;
}
</style>

<body>
<h1 id="w">login from</h1>
<form onSubmit="return A()" class="h" method="post" action="AdminReg1.jsp" >
    
	<p>
    	name<input type="text" name="name" id="txt1"/>
       	<span id="sp1"></span>
    </p>
     
	<p>
    	address<input type="text" name="address" id="txt2"/>
        <span id="sp2"></span>
    </p>
    
	<p>
    	contact<input type="text" name="contact" id="txt3"/>
    	<span id="sp3"></span>
    </p>
    
	<p>
    	email<input type="text" name="email" id="txt4"/>
		<span id="sp4"></span>	
    </p>
    
	<p>
		password<input type="password" name="pass" id="txt5"/>
		<span id="sp5"></span>
	</p>
    
	<p>
		confirm password<input type="password" name="cof_pass" id="txt6"/>
		<span id="sp6"></span>
	</p>
    
    <p><button type="submit" id="btn1">Register</button></p>

</form>

<script>
function A()
{
	var t1,t2,t3,t4,t5,t6;
	var s1,s2,s3,s4,s5,s6;
	
	t1=document.getElementById("txt1");
	t2=document.getElementById("txt2");
	t3=document.getElementById("txt3");
	t4=document.getElementById("txt4");
	t5=document.getElementById("txt5");
	t6=document.getElementById("txt6");
	
	s1=document.getElementById("sp1");
	s2=document.getElementById("sp2");
	s3=document.getElementById("sp3");
	s4=document.getElementById("sp4");
	s5=document.getElementById("sp5");
	s6=document.getElementById("sp6");
	
	var a,b,c,d,e,f;
	a=t1.value;
	b=t2.value;
	c=t3.value;
	d=t4.value;
	e=t5.value;
	f=t6.value;
	
	s1.innerHTML="";
	s2.innerHTML="";
	s3.innerHTML="";
	s4.innerHTML="";
	s5.innerHTML="";
	s6.innerHTML="";
	
	if(a==null || a=="")
	{
		s1.innerHTML="enter name";
		t1.focus();
		return false;
	}
	else if(yash(a)==false)
	{
		s1.innerHTML="enter only alphabets"
		t1.select();
		return false;
	}
	else if(b==null  || b=="")
	{
		s2.innerHTML="enter address"
		t1.focus();
		return false;
	}
	else if(c==null ||c=="")
	{
		s3.innerHTML="enter contact";
		t3.focus();
		return false;
	}
	else if(tanvi(c,6000000000,9999999999)==false)
	{
		s3.innerHTML="Enter valid contact";
		t3.select();
		return false;
	}
	else if(d==null || d=="")
	{
		s4.innerHTML="enter email";
		t4.focus();
		return false;
	}
	else if(e==null || e=="")
		{
			s5.innerHTML="Enter password";
			t5.focus();
			return false;
		}
		else if(f==null || f=="")
		{
			s6.innerHTML="Re Enter password";
			t6.focus();
			return false;
		}
		else if(gocher(e,f)==false)
		{
			s5.innerHTML="Password does not match";
			t5.value="";
			t6.value="";
			t5.focus();
			return false;
		}
	}

	function yash(s)
	{
		var t=true;
		for(var i=0;i<=s.length;i++)
		{
		 var ch=s.charAt(i);
		 if(ch>='a' && ch<='z' ||ch>='A' && ch<='Z' || ch=='')
		{
				t=true;
		}
		else
		{
			t=false;
			break;
		}
	}
	return t;
	}
	
	function tanvi(str)
	{
		var f=true;
		for(var i=0;i<str.length; i++)
		{
			var ch=str.charAt(i); //fetch character from string
			if(ch>='0'&&ch<='9')
			{
				f=true;
			}
			else
			{
				f=false;
				break;
			}
		}
		return f;
	}
	
	function gocher(p1,p2)
	{
		if(p1==p2)
		{
			return true;
		}
		else
		{
			return false;
		}
	}
</script>
<%@include file="a2.jsp" %> %>