<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<div style="margin-top: 500px;">
    <h1 style="margin-top: 200px;">Profile</h1>
<%
    
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

    String s1="Select * from admindata where email=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, e1);
    
    ResultSet r1=p1.executeQuery();
    if(r1.next())
    {
        String name,address,contact;
        name=r1.getString("name");
        address=r1.getString("address");
        contact=r1.getString("contact");
        %>
        <h3><%= name %></h3>
        <p>
            Address : <%= address %><br/>
            Contact : <%= contact %><br/>
            Email : <%= e1 %>
        </p>
        <p><a href="Profile1.jsp">Edit</a></p>
        <p><a href="AdminHome.jsp">Back</a></p>
        <%
    }
    else
    {
        %>
        <h3>Data does not exist</h3>
        <%
    }
%></div>
<%@include file="a2.jsp" %>