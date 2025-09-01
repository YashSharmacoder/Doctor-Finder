<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>

<h1>Hospital</h1>
<p>
    <a href="HospitalReg2.jsp">Add new Hospital</a>
</p>
<%
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();    
    String s1="Select * from hospitaldata";
    PreparedStatement p1=cn.prepareStatement(s1);
    
    ResultSet r1=p1.executeQuery();
    
    while(r1.next())
    {
        String name,lno,address,contact,emergency,gbeds,acbeds,email;
        name=r1.getString("name");
        lno=r1.getString("lno");
        address=r1.getString("address");
        contact=r1.getString("contact");
        emergency=r1.getString("emergency");
        gbeds=r1.getString("gbeds");
        acbeds=r1.getString("acbeds");
        email=r1.getString("email");
        
        %>
        <h3><%=name%></h3>
        <p>
            name :<%=name%><br>
            license_no :<%=lno%><br>
            address :<%=address%><br>
            contact :<%=contact%><br>
            emergency :<%=emergency%><br>
            gbeds :<%=gbeds%><br>
            acbeds :<%=acbeds%><br>
            email :<%=email%><br>
            
        </p>
        <form method="post" action="EditlHospital1.jsp">
        <input name="H1" value="<%=email%>" type="hidden">
        <input type="submit" name="B1" value="Edit">
        </form>
        <%
    }
    
            
%>
