<%@include file="a1.jsp" %>
<body>
<h1 id="w">login from</h1>
<form onSubmit="return A()" class="h" method="post" action="HospitalReg1.jsp" >
		<p>
                    Name<input type="text" name="t1" id="txt1"/>
                    <span id="sp1"></span>
        	</p>
        	<p>
                    license_no<input type="text" name="t2" id="txt2"/>
                    <span id="sp2"></span>
        	</p>
     
		<p>
                    Address<input type="text" name="t3" id="txt3"/>
                    <span id="sp3"></span>
        	</p>
    
		<p>
                    contact<input type="text" name="t4" id="txt4"/>
                    <span id="sp4"></span>
        	</p>
        	<p>
                    Emergency<input type="radio"  id="txt5" name="t5" value="yes"/>yes 
                    <input type="radio" name="t5" value="no" id="txt5"/>No
        	</p>
    
		<p>
                    Genral bed<input type="text" name="t6" id="txt6"/>
                    <span id="sp5"></span>	
        	</p>
    
		<p>
                    Ac beds<input type="text" name="t7" id="txt7"/>
                    <span id="sp6"></span>
		</p>
    		<p>
                    Email<input type="text" name="t8" id="txt8"/>
                    <span id="sp7"></span>	
    		</p>
                <p>
                    password<input type="text" name="t9" id="txt9"/>				
                    <span id="sp8"></span>	
                </p>
    
		<p>
                    confirm password<input type="password" name="t10" id="txt10"/>
                    <span id="sp6"></span>
		</p>
    
                <p>
                    <input type="submit" name="B1" id="btn1" value="Register" />
                </p>
                
</form>
</body>
<%@include file="a2.jsp" %>