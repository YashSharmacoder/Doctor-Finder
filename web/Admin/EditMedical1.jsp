<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>

<h1>Update Shop data</h1>

<%
    String name,owner,lno,address,contact,email;
    name=request.getParameter("t1");
    owner=request.getParameter("t2");
    lno=request.getParameter("t3");
    address=request.getParameter("t4");
    contact=request.getParameter("t5");
    email=request.getParameter("t6");
    
    
    String msg="";
    if(name==null)
    {
        msg="Select Shop data first";
    }
    else
    {
        Mylib obj=new Mylib();
    Connection cn=obj.createConnection();
        
        String s1="update medicaldata set s_name=?,o_name=?,ml_no=?,maddress=?,mcontact=? where mEmail=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        p1.setString(1, name);
        p1.setString(2, owner);
        p1.setString(3, lno);
        p1.setString(4, address);
        p1.setString(5, contact);
        p1.setString(6, email);
        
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
    <h2><a href="ShowMedical.jsp">Continue</a></h2>