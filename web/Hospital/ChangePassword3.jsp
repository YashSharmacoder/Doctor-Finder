<%
    String e1="";
    String ut="";
    session=request.getSession(false);
    
    if(session==null)
    {
        response.sendRedirect("../AuthorizationError.jsp");
    }
    else
    {
        try
        {
            e1=session.getAttribute("email").toString();
            ut=session.getAttribute("usertupe").toString();
            if(ut.equalsIgnoreCase("hospital")==false)
            {
                response.sendRedirect("../AuthorizationError.jsp");
            }
        }
        catch(NullPointerException e)
        {
            response.sendRedirect("../AuthorizationError.jsp");
        }
    }
%>

<h1>Change Password</h1>

<form method="post" action="Changepassword4.jsp">
    <p>old password<input type="password" name="T1" ></p>
    <p>New password<input type="password" name="T2" ></p>
    <p>confirm password<input type="password" name="T3" ></p>
    <p><input type="submit" name="B1" value="Change password"></p>
</form>