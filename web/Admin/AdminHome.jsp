<%@page import="yash.doctorfinder.Mylib" %>
<%@page import="java.sql.*"%>
<%@page import="vgt.java.models.AdminModel" %>
<%@include file="a1.jsp" %>
<h1 id="a">Profile</h1>
<style>
 #a
 {
    margin-top: 200px;
 }
</style>
<%
    AdminModel ad=new AdminModel();
    ad.setEmail(e1);
    AdminModel adm=ad.getAdmin();
    if(adm!=null)
    {
        %>
        <h3><%= adm.getEmail() %></h3>
        <p>
            Name : <%= adm.getName() %><br/>
            Address : <%= adm.getAddress() %><br/>
            Contact : <%= adm.getContact() %><br/>
            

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
%>
<%@include file="a2.jsp" %>