<%
    //check session
    String e1="";
    String ut="";
    session=request.getSession(false); //use only existing session
    if(session==null)
    {
        response.sendRedirect("../AuthorizationError.jsp");
    }
    else
    {
        try
        {
            e1=session.getAttribute("email").toString();
            ut=session.getAttribute("usertype").toString();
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
<h1>Hospital's Block</h1>
<p><a href="Doctorreg.jsp">New Doctor</a></p>
<p><a href="ShowDoctors.jsp">Show Doctors</a></p>
<p><a href="../Logout.jsp">Logout</a> </p>