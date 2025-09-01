<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Edit and save</h1>

<%
    String ee=request.getParameter("H1");
    if(ee==null)
    {
        %>
        <h3>Select Hospital first</h3>
        <%
    }
    else
{
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

    String s1="select * from hospitalreg where email=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, ee);
    
    ResultSet r1=p1.executeQuery();
    
    if(r1.next())
    {
        String name,lno,address,contact,emergency,gbeds,acbeds,email;
        name=r1.getString("hname");
        lno=r1.getString("License_no");
        address=r1.getString("address");
        contact=r1.getString("contact");
        emergency=r1.getString("emergency");
        gbeds=r1.getString("g_besd");
        acbeds=r1.getString("ac_beds");
        email=r1.getString("email");

    
        
    

%>
<form class="h" method="post" action="EditHospital1.jsp" >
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
                    Email<input readonly name="t8" id="txt8" value="<%=ee%>"/>
                    <span id="sp7"></span>	
    		</p>
                <p>
                    <input type="submit" name="B1" id="btn1" value="Save Changes"/>
                </p>
                
        </form>
                    
           <%

        }
        else
        {
            %>
             <h3>No data found</h3>
            <%
        }
    }
%>
<h2>
    <a href="ShowHospital.jsp">Back</a>
</h2> 
<%@include file="a2.jsp" %>                    