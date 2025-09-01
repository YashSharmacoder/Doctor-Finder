<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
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

    String s1="select * from medicaldata where mEmail=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, ee);
    
    ResultSet r1=p1.executeQuery();
    
    if(r1.next())
    {
        String name,owner,lno,address,contact,email;
        name=r1.getString("s_name");
        owner=r1.getString("o_name");
        lno=r1.getString("mL_no");
        address=r1.getString("maddress");
        contact=r1.getString("mcontact");
        email=r1.getString("mEmail");
%>
<form class="h" method="post" action="EditMedical1.jsp" >
		<p>
                    Shop_Name<input value="<%=name%>" type="text" name="t1" id="txt1"/>
                    <span id="sp1"></span>
        	</p>
                <p>
                   Owner Name<input value="<%=owner%>" type="text" name="t2" id="txt1"/>
                    <span id="sp1"></span>
        	</p>
        	<p>
                    license Number<input value="<%=lno%>" type="text" name="t3" id="txt2"/>
                    <span id="sp2"></span>
        	</p>
     
		<p>
                    Address<input type="text" value="<%=address%>" name="t4" id="txt3"/>
                    <span id="sp3"></span>
        	</p>
    
		<p>
                    contact<input type="text" value="<%=contact%>" name="t5" id="txt4"/>
                    <span id="sp4"></span>
        	</p>
    		<p>
                    Email<input readonly name="t6" id="txt8" value="<%=ee%>"/>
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
    <a href="ShowMedical.jsp">Back</a>
</h2> 
                   