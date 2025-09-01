<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.*" %>
<%@page import="vgt.java.models.AdminModel" %>
<%@include file="a1.jsp" %>

<%
    ArrayList<AdminModel> lst=AdminModel.getAdmins();
    
    for(int i=0;i<lst.size();i++)
    {
        AdminModel adm=lst.get(i);
        %>
        <h3><%=adm.getName()%></h3>
        <p>
            Name:<%= adm.getName() %><br>
            Address:<%= adm.getAddress() %><br>
            Contact:<%= adm.getContact() %><br>
            Email:<%=adm.getEmail() %>
        </p>
        <%
    }
    %>
    <%@include file="a2.jsp" %>