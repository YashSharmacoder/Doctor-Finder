<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>
<div style="margin-top: 200px; margin-left: 200px">
<h1 >Doctor</h1>
<p>
    <a href="DoctorReg.jsp">Add new doctor data</a>
</p>
<%
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();


    String s1="select * from doctordata";
    PreparedStatement p1=cn.prepareStatement(s1);
     ResultSet r1=p1.executeQuery();
      while(r1.next())
      {
          String name,address,contact,email,quali,speci,m,t,w,thur,f,s,sunday,time;;
          name=r1.getString("dname");
          address=r1.getString("daddress");
          contact=r1.getString("dcontact");
          email=r1.getString("demail");
          quali=r1.getString("Qualification");
          speci=r1.getString("Specialization");
          m=r1.getString("monday");
          t=r1.getString("tuesday");
          w=r1.getString("wednesday");
          thur=r1.getString("Thursday");
          f=r1.getString("friday");
          s=r1.getString("Saturday");
          sunday=r1.getString("sunday");
          time=r1.getString("timing");
          
          
          
          %>
          <h3><%=name%></h3>
          <p>
              name:<%=name%><br>
              address:<%=address%><br>
              contact:<%=contact%><br>
              email:<%=email%><br>
              Qualification:<%=quali%><br>
              Specialization:<%=speci%><br>
              Days : 
              <% if(m.equals("yes") ) %>Monday
              <% if(t.equals("yes") ) %>Tuesday
              <% if(w.equals("yes") ) %>Wednesday
              <% if(thur.equals("yes") ) %>Thursday
              <% if(f.equals("yes") ) %>Friday
              <% if(s.equals("yes") ) %>Saturday
              <% if(sunday.equals("yes") ) %>Sunday
              
          <br>timing:<%=time%><br>
              
          </p>
                 <form method="post" action="EditDoctor.jsp"> 
                 <input name="H1" value="<%=email%>" type="hidden">
                 <input type="submit" name="B1" value="Edite">
          </form>
                 <form method="post" action="DeleteDoctor.jsp"> 
                 <input name="H1" value="<%=email%>" type="hidden">
                 <input type="submit" name="B1" value="Delete">
          </form>
          <%
      }
          
    
          %></div>
<%@include file="a2.jsp" %>

