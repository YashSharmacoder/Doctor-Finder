<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>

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
        String s1="delete from hospitalreg where email=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        
        p1.setString(1, email);
        
        int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Hospital data Deleted";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="ShowHospital.jsp">Continue</a></h2>