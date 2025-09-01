<%@page import="vgt.java.models.MedicalModel"%>
<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%
    String s_name,o_name,lno,address,contact,email,pass;
    s_name=request.getParameter("t1");
    o_name=request.getParameter("t2");
    lno=request.getParameter("t3");
    address=request.getParameter("t4");
    contact=request.getParameter("t5");
    email=request.getParameter("t6");
    pass=request.getParameter("t7");
    String usertype="Medical";
    String msg="";
    
    MedicalModel med=new MedicalModel();
    
    med.setS_name(s_name);
    med.setO_name(o_name);
    med.setLno(lno);
    med.setAddress(address);
    med.setContact(contact);
    med.setEmail(email);
    med.setPass(pass);
    
    int a=med.SaveMedical();
    
    
    
    //create sql command
    if(a== 1 )
    {
        msg="Data save and login created ";
    }
    else 
    {
        msg="Error:not data saved and no login created";
    }
    
    %>
<h3><%=msg%></h3>
<h2><a href="MedicalReg.jsp">Continue</a></h2>