<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*"%>
<%@include file="a1.jsp" %>
<h1>Update Doctor</h1>
<%
    String name,address,contact,email,qula,speli,m,t,w,thur,f,s,sunday,time;
    name=request.getParameter("t1");
    address=request.getParameter("t2");
    contact=request.getParameter("t3");
    email=request.getParameter("t4");
    qula=request.getParameter("t5");
    speli=request.getParameter("t6");
    m=request.getParameter("t8");
    t=request.getParameter("t9");
    w=request.getParameter("t10");
    thur=request.getParameter("t11");
    f=request.getParameter("t12");
    s=request.getParameter("t13");
    sunday=request.getParameter("t14");
    time=request.getParameter("t15");
    String msg="";
    if(m==null) m="no"; else m="yes";
    if(t==null) t="no"; else t="yes";
    if(w==null) w="no"; else w="yes";
    if(thur==null) thur="no"; else thur="yes";
    if(f==null) f="no"; else f="yes";
    if(s==null) s="no"; else s="yes";
    if(sunday==null) sunday="no"; else sunday="yes";
    
    if(name==null)
    {
        msg="Select doctor first";
    }
    else
    {
          Mylib obj=new Mylib();
          Connection cn=obj.createConnection();
        
        String s1="update doctordata  set dname=?, address=?, contact=?, Qualification=?, Specialization=?, monday=?, tuesday=?, wednesday=?, Thursday=?, Friday=?, Saturday=?, Sunday=?, timing=? where email=?"; 
        
        PreparedStatement p1=cn.prepareStatement(s1);
        
         
          p1.setString(1, name);
          p1.setString(2, address);
          p1.setString(3, contact);
          p1.setString(4, qula);
          p1.setString(5, speli);
          p1.setString(6, m);
          p1.setString(7, t);
          p1.setString(8, w);
          p1.setString(9, thur);
          p1.setString(10, f);
          p1.setString(11, s);
          p1.setString(12, sunday);
          p1.setString(13, time);
          p1.setString(14, email);
          
          
          
            int a=p1.executeUpdate();
        
        if(a==1)
        {
            msg="Doctor data update";
        }
        else
        {
            msg="Error:not update";
        }
      
    }
    %>
    <h3><%= msg%></h3>
    <h2><a href="ShowDoctor.jsp">Continue</a></h2>
    <%@include file="a2.jsp" %>