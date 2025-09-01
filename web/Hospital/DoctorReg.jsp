<%@include file="a1.jsp" %>
<body>
    <h1 style="margin-top: 220px;">Doctor Registration</h1>
    <form method="post" action="DoctorReg1.jsp">
        <p>
            Name<input type="text" name="t1" id="txt1"/>
            <span id="sp1"></span>
        </p>
        <p>
            Address<input type="text" name="t2" id="txt2"/>
            <span id="sp2"></span>
        </p>
        <p>
            contact<input type="text" name="t3" id="txt3"/>
            <span id="sp3"></span>
        </p>
        <p>
            Email<input type="text" name="t4" id="txt4"/>
            <span id="spp4"></span>
        </p>
        <p>
            Qualification<input type="text" name="t5" id="txt5"/>
            <span id="sp5"></span>
        </p>
        <p>
            Specialization<input type="text" name="t6" id="txt6"/>
            <span id="sp6"></span>
        </p>
        
       
        work_days:<p><input type="checkbox" name="t8" id="y1" value="yes">Monday
            <input type="checkbox" name="t9" id="y2" value="yes">Tuesday
            <input type="checkbox" name="t10" id="y3" value="yes">Wednesday
            <input type="checkbox" name="t11" id="y4" value="yes">Thursday
            <input type="checkbox" name="t12" id="y5" value="yes">Friday
            <input type="checkbox" name="t13" id="y6" value="yes">Saturday
            <input type="checkbox" name="t14" id="y7" value="yes">Sunday
        </p>
            <span id="sp8"></span>
             <p>
                 Time<input type="time" name="t15" id="txt8"/>
            <span id="sp9"></span>
        </p>
        
        
        <p>
            <input type="submit" name="B1" id="btn1" value="Registration"/>
        </p>
    </form>
    
</body>
<%@include file="a2.jsp" %>