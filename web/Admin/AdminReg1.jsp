<jsp:useBean id="adm" class="vgt.java.models.AdminModel"/>
<jsp:setProperty property="*" name="adm"/>

<h1>Admin Registration</h1>

<%
    
   /* //recive form data
    String Name,Address,contact,Email,pass,cof_pass;
    Name=request.getParameter("t1");
    Address=request.getParameter("t2");
    contact=request.getParameter("t3");
    Email=request.getParameter("t4");
    pass=request.getParameter("t5");
    cof_pass=request.getParameter("t6");
    String usertype="admin";
    
    
    AdminModel adm=new AdminModel();
    adm.setName(Name);
    adm.setAddress(Address);
    adm.setContact(contact);
    adm.setEmail(Email);
    adm.setPass(pass);*/
    
    
    
    int a=adm.SaveAdmin();
    
    String msg="";
    
    //create sql command
    if(a==1 )
    {
        msg="Data save and login created ";
    }
    else 
    {
        msg="Error:not data saved and no login created";
    }
    
%>

<h3><%= adm.getName() %></h3>
<h3><%= adm.getEmail() %></h3>
<h3><%= msg %></h3>

<h2><a href="AdminReg.jsp">Continue</a></h2>