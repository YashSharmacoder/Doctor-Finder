<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1 style="margin-top: 200px;">Hospital</h1>
<p>
    <a href="HospitalReg.jsp">Add new Hospital</a>
</p>

<%
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

    String s1="Select * from hospitalreg";
    PreparedStatement p1=cn.prepareStatement(s1);
    
    ResultSet r1=p1.executeQuery();
    
    while(r1.next())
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
     <h3><%=name%></h3>
     <p>
         
         lience number:<%=lno%><br>
         name:<%=name%><br>
         address:<%=address%><br>
         contact:<%=contact%><br>
         emergency:<%=emergency%><br>
         gbeds:<%=gbeds%><br>
         acbeds:<%=acbeds%><br>
         email:<%=email%><br>
     </p>
     <form method="post" action="EditHospital.jsp">
     <input type="hidden" name="H1" value="<%=email%>"/>
     <input type="submit" name="B1" value="Edite"/>
     </form>
     <form method="post" action="DeleteHospital.jsp">
     <input type="hidden" name="H1" value="<%=email%>"/>
     <input type="submit" name="B1" value="Delete"/>
     </form>
     <%
    }
%>
<%@include file="a2.jsp" %>