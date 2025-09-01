<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>
<%
    String M_name,C_name,lno,price;
    M_name=request.getParameter("t1");
    C_name=request.getParameter("t2");
    lno=request.getParameter("t3");
    price=request.getParameter("t4");
    String usertype="Medical";
    String msg="";

    //connect JSP with mysql server
    //load mysql driver
    Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    //create sql command
    String s1="insert into medicinedata values(?,?,?,?)";
    
    PreparedStatement p1=cn.prepareStatement(s1);
    

    p1.setString(1, M_name);
    p1.setString(2, C_name);
    p1.setString(3, lno);
    p1.setString(4, price);

   
    int a=p1.executeUpdate();
   

    if(a==1 )
    {
        msg="Data save";
    }
    else if(a==1)
    {
        msg="only data saved";
    }
    else
    {
        msg="Error:data not saved";
    }
    %>
<h3><%=msg%></h3>
<h2><a href="MedicineReg.jsp">Continue</a></h2>
<%@include file="a2.jsp" %>