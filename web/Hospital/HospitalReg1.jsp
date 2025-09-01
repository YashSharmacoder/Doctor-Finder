<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Hospital Registration</h1>

<%
    //recive form data
    String name,lno,address,contact,emergency,gbeds,acbeds,email,password,confirm_pass,us;
    name=request.getParameter("t1");
    lno=request.getParameter("t2");
    address=request.getParameter("t3");
    contact=request.getParameter("t4");
    emergency=request.getParameter("t5");
    gbeds=request.getParameter("t6");
    acbeds=request.getParameter("t7");
    email=request.getParameter("t8");
    password=request.getParameter("t9");
    confirm_pass=request.getParameter("t10");
    String usertype="Hospital";
    String msg="";
    
    //connect with JSP to mysql server
    //load mysql driver
    Class.forName("com.mysql.jdbc.Driver");
    
    //create database connection
        Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    //converted sql commond
    String s1="insert into hospitalreg values(?,?,?,?,?,?,?,?)";
    String s2="insert into logindata values(?,?,?)";
    
    //create statment 
    PreparedStatement p1=cn.prepareStatement(s1);
    PreparedStatement p2=cn.prepareStatement(s2);
    
    //set data form place ?
    p1.setString(1, name);
    p1.setString(2, lno);
    p1.setString(3, address);
    p1.setString(4, contact);
    p1.setString(5, emergency);
    p1.setString(6, gbeds);
    p1.setString(7, acbeds);
    p1.setString(8, email);
    
    p2.setString(1, email);
    p2.setString(2, password);
    p2.setString(3, usertype);
    
    //send data to table 
    //send data to tavble 
    int a=p1.executeUpdate();
    int b=p2.executeUpdate();
    
    //create resposne 
    if(a==1 && b==1)
    {
        msg="Data save and login created ";
    }
    else if(a==1)
    {
        msg="only data is saved ";
    }
    else if(b==1)
    {
        msg="only login is created";
    }
    else 
    {
        msg="Error:not data saved and no login created";
    }
    
%>

<h3><%=msg%></h3>
<h2><a href="HospitalReg.jsp">Continue</a></h2>
<%@include file="a2.jsp" %>
    
