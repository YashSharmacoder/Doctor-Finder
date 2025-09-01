<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>

<h1>Profile</h1>
<%
     Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    String s1="Select * from hospitalreg where email=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, e1);
    
    ResultSet r1=p1.executeQuery();
    if(r1.next())
    {
        String name,lno,address,contact,emergency,gbeds,acbeds;
        name=r1.getString("hname");
        lno=r1.getString("License_no");
        address=r1.getString("address");
        contact=r1.getString("contact");
        emergency=r1.getString("emergency");
        gbeds=r1.getString("g_besd");
        acbeds=r1.getString("ac_beds");
        %>
        <form class="h" method="post" action="Profile2.jsp" >
		<p>
                    Name<input value="<%=name%>" type="text" name="t1" id="txt1"/>
                    <span id="sp1"></span>
        	</p>
        	<p>
                    license Number<input value="<%=lno%>" type="text" name="t2" id="txt2"/>
                    <span id="sp2"></span>
        	</p>
     
		<p>
                    Address<input type="text" value="<%=address%>" name="t3" id="txt3"/>
                    <span id="sp3"></span>
        	</p>
    
		<p>
                    contact<input type="text" value="<%=contact%>" name="t4" id="txt4"/>
                    <span id="sp4"></span>
        	</p>
        	<p>
                    Emergency
                    <%
                    if(emergency.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="radio" checked  id="txt5" name="t5" value="yes"/>yes 
                        <input type="radio" name="t5" value="no" id="txt5"/>No
                        <%
                    }
                    else
                    {
                        %>
                        <input type="radio"  id="txt5" name="t5" value="yes"/>yes 
                        <input type="radio" checked  name="t5" value="no" id="txt5"/>No
                        <%
                    }
                        %>
        	</p>
    
		<p>
                    Genral bed<input type="text" value="<%= gbeds %>" name="t6" id="txt6"/>
                    <span id="sp5"></span>	
        	</p>
    
		<p>
                    Ac beds<input type="text" name="t7" id="txt7" value="<%= acbeds %>"/>
                    <span id="sp6"></span>
		</p>
    		<p>
                    Email<input readonly name="t8" id="txt8" value="<%=e1%>"/>
                    <span id="sp7"></span>	
    		</p>
                <p>
                    <input type="submit" name="B1" id="btn1" value="Save Changes"/>
                </p>
                
        </form>
        <p><a href="HospitalHome.jsp">Cancel</a></p>
        <%
    }
    else
    {
        %>
        <h3>Data does not exist</h3>
        <%
    }
%>
<%@include file="a2.jsp" %>