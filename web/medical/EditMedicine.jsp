<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Edit and save</h1>

<%
    String ee=request.getParameter("H1");
    if(ee==null)
    {
        %>
        <h3>Select Medicine first</h3>
        <%
    }
    else
{
    Class.forName("com.mysql.jdbc.Driver");
    
    
    
    String dbpath="jdbc:mysql://localhost:3306/db_yash";
    String dbuser="root";
    String dbpass="";
    Connection cn=DriverManager.getConnection(dbpath,dbuser,dbpass);
    
    String s1="select * from medicinedata where M_name=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, ee);
    
    ResultSet r1=p1.executeQuery();
    
    if(r1.next())
    {
        String M_name,owner,lno,price;
        M_name=r1.getString("M_name");
        owner=r1.getString("C_name");
        lno=r1.getString("Lno");
        price=r1.getString("price");
%>
<form class="h" method="post" action="EditMedicine1.jsp" >
		<p>
                    Shop_Name<input value="<%=ee%>" type="text" name="t1" id="txt1"/>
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
                    price<input readonly name="t4" id="txt8" value="<%=price%>"/>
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
<%@include file="a2.jsp" %>