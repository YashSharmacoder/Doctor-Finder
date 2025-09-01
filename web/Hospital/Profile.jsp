<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>

<h1>Profile</h1>
<%
     Mylib obj=new Mylib();
        Connection cn=obj.createConnection();     
        String s1="select *  from hospitalreg where hemail=?";
     
     PreparedStatement p1=cn.prepareStatement(s1);
     p1.setString(1, e1);
     
     ResultSet r1=p1.executeQuery();
     if(r1.next())
     {
         String name,lno,address,contact,emergency,gbeds,acbeds,email;
        name=r1.getString("hname");
        lno=r1.getString("License_no");
        address=r1.getString("haddress");
        contact=r1.getString("hcontact");
        emergency=r1.getString("emergency");
        gbeds=r1.getString("g_besd");
        acbeds=r1.getString("ac_beds");
        %>
        <h3><%= name %></h3>
        <p>
            Name:<%=name%><br>
            lience number:<%=lno%><br>
            Address:<%=address%><br>
            Contact:<%=contact%><br>
            Emergency:<%=emergency%><br>
            gernal beds:<%=gbeds%><br>
            ac beds:<%=acbeds%><br>
            Email:<%= e1%>
        </p>
        <p><a href="Profile1.jsp">Edit</a></p>
        <p><a href="HospitalHome.jsp">Back</a></p>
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
     