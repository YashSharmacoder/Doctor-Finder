<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Update Medicine data</h1>

<%
    String name,owner,lno,price;
    name=request.getParameter("t1");
    owner=request.getParameter("t2");
    lno=request.getParameter("t3");
    price=request.getParameter("t4");
    
    
    String msg="";
    if(name==null)
    {
        msg="Select Shop data first";
    }
    else
    {
         Mylib obj=new Mylib();
        Connection cn=obj.createConnection();
        
        String s1="update medicinedata set C_name=?,lno=?,price=? where M_name=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        p1.setString(1, owner);
        p1.setString(2, lno);
        p1.setString(3, price);
        p1.setString(4, name);
        
        int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Medical data update";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="ShowMedicine.jsp">Continue</a></h2>
    <%@include file="a2.jsp" %>