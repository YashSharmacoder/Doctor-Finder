<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>

<h1>Delete Medical</h1>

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
        msg="Select Medical first";
    }
    else
    {
        Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

        String s1="delete from medicinedata where email=?";
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
        
        p1.setString(1, email);
        
        int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Medical data Deleted";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="ShowMedical.jsp">Continue</a></h2>