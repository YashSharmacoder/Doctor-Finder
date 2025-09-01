<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>
<h1>Profile</h1>
<%
    //check session
    String e1="";
    String ut="";
    session=request.getSession(false); //use only existing session
    if(session==null)
    {
        response.sendRedirect("../AuthorizationError.jsp");
    }
    else
    {
        try
        {
            e1=session.getAttribute("email").toString();
            ut=session.getAttribute("usertype").toString();
            if(ut.equalsIgnoreCase("Medical")==false)
            {
                response.sendRedirect("../AuthorizationError.jsp");
            }
        }
        catch(NullPointerException e)
        {
            response.sendRedirect("../AuthorizationError.jsp");
        }
    }
    
  Mylib obj=new Mylib();
        Connection cn=obj.createConnection();
        String s1="Select * from medicinedata where email_of_medical =?";
 PreparedStatement p1=cn.prepareStatement(s1);
 p1.setString(1, e1);
 ResultSet r1=p1.executeQuery();
    if(r1.next())
    {
        String med_name,com_name,price,lno;
            med_name=r1.getString("M_name");
            com_name=r1.getString("C_name");
            lno=r1.getString("lno");
            price=r1.getString("price");
            
        %>
        <h3>Medical: <%= med_name %></h3>
        <p>
            Company Name: <%= com_name %><br>
            License Number: <%= lno %><br>
            price: <%= price %><br>
            Email: <%= e1 %><br>
            
        </p>
        <p><a href="EditMedicine.jsp">Edit</a></p>
        <p><a href="MedicineHome.jsp">Back</a></p>
        <%           
    } 
    else
{
    %>
    <h3>
        Data does not Exist
    </h3>
     <%
}
%>
<%@include file="a2.jsp" %>