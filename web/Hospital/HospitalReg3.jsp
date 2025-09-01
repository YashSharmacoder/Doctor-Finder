<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>

<h1>Hospital Restration</h1>
<%
    String name,lno,address,contact,emergency,gbeds,acbeds,email,password,confirm_pass;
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
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

    //convert sql commoand
    String s1="insert into hospitaldata values(?,?,?,?,?,?,?,?)";
    String s2="insert into logindata values(?,?,?)";
    
    PreparedStatement p1=cn.prepareStatement(s1);
    PreparedStatement p2=cn.prepareStatement(s2);
    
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
    int a=p1.executeUpdate();
    int b=p2.executeUpdate();
    
    //cretating response
    
    if(a==1 && b==1)
    {
        msg="data save login create ";
    }
    else if(a==1)
    {
      msg="only data save";  
    }
    else if(b==1)
    {
        msg="only login create";
    }
    else
    {
        msg="Error:no data saved and no login create";
    }
%>
<h3><%=msg%></h3>
<h2><a href="HospitalReg2.jsp"></a>Continue</h2>