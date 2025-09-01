<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%
    //check session
    String e1="";
    String ut="";
    session=request.getSession(false);
    
    if(session==null)
    {
        response.sendRedirect("../AuthorziationError.jsp");
    }
    else
    {
        try
        {
            e1=session.getAttribute("email").toString();
            ut=session.getAttribute("usertype").toString();
            if(ut.equalsIgnoreCase("hospital")==false)
            {
                response.sendRedirect("../AuthorziationError.jsp");
            }
        }
        catch(NullPointerException e)  
        {
            response.sendRedirect("../AuthorziationError.jsp");
        }
    }
%>

<%
    String oldpass=request.getParameter("T1");
    String newpass=request.getParameter("T2");
    
    if(oldpass==null ||newpass==null)
    {
        response.sendRedirect("Changepassword.jsp");
    }
    else
    {
        %>
        <h1>Change Password</h1>
        <%
        
        Mylib obj=new Mylib();
        Connection cn=obj.createConnection();
        String sql="update logindata set password=? where email=? and password=?";
        PreparedStatement p1=cn.prepareStatement(sql);
        p1.setString(1, newpass);
        p1.setString(2, e1);
        p1.setString(3, oldpass);
        int a=p1.executeUpdate();        
        
        
        if(a==1)
        {
            %>
            <h3>password Changed</h3>
            <%
        }
        else
        {
            %>
            <h3>Incorrect old Password</h3>
            <%
        }
        
    }
%>