<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Profile</h1>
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
        <form method="post" action="Profile2.jsp">
            <p>Name <input value="<%= name %>" type="text" name="T1" /></p>
            <p>Address <input value="<%= address %>" type="text" name="T2" /></p>
            <p>Contact <input value="<%= contact %>" type="text" name="T3" /></p>
            <p><button type="submit">Save Changes</button> </p>
        </form>
        <p><a href="AdminHome.jsp">Cancel</a></p>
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