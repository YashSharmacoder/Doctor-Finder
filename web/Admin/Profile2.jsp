<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Update profile</h1>
<%
    String name,address,contact;
    name=request.getParameter("T1");
    address=request.getParameter("T2");
    contact=request.getParameter("T3");
   
    String msg="";
    
    if(name==null)
    {
        msg="Select profile first";
    }
    else
    {
        Mylib obj=new Mylib();
    Connection cn=obj.createConnection();
        
        String s1="update admindata set name=?,address=?,contact=? where email=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        p1.setString(1, name);
        p1.setString(2, address);
        p1.setString(3, contact); 
        p1.setString(4, e1);
    
        int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Admin data update";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="AdminHome.jsp">Continue</a></h2>
    <%@include file="a2.jsp" %>

