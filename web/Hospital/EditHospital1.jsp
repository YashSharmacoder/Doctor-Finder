<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Update Hospital</h1>

<%
    String name,lno,address,contact,emergency,gbeds,acbeds,email;
    name=request.getParameter("t1");
    lno=request.getParameter("t2");
    address=request.getParameter("t3");
    contact=request.getParameter("t4");
    emergency=request.getParameter("t5");
    gbeds=request.getParameter("t6");
    acbeds=request.getParameter("t7");
    email=request.getParameter("t8");
    
    
    String msg="";
    if(name==null)
    {
        msg="Select Hospital first";
    }
    else
    {
         Mylib obj=new Mylib();
        Connection cn=obj.createConnection();        
        String s1="update hospitalreg set hname=?,license_no=?,address=?,contact=?,emergency=?,g_besd=?,ac_beds=? where email=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        p1.setString(1, name);
        p1.setString(2, lno);
        p1.setString(3, address);
        p1.setString(4, contact);
        p1.setString(5, emergency);
        p1.setString(6, gbeds);
        p1.setString(7, acbeds);
        p1.setString(8, email);
        
        int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Hospital data update";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="ShowHospital.jsp">Continue</a></h2>
    <%@include file="a2.jsp" %>