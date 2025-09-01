<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<h1 style="margin-top: 200px;">Doctor</h1>
<p>
    <a href="DoctorReg.jsp">Add new doctor data</a>
</p>
<%
    String nm=request.getParameter("q");
    if(nm==null) nm=" ";
     Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    String s1="select * from doctor_with_hospital where dname like '%"+nm+"%'";
    
    PreparedStatement p1=cn.prepareStatement(s1);
    
     ResultSet r1=p1.executeQuery();
     
      while(r1.next())
      {
          String name,address,contact,email,quali,speci,m,t,w,thur,f,s,sunday,email_hosp,time,hname,haddress,hcontact,lno,emr,gbed,acbed,hemail;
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
          hname=r1.getString("hname");
          lno=r1.getString("license_no");
          haddress=r1.getString("haddress");
          hcontact=r1.getString("hcontact");
          emr=r1.getString("emergency");
          gbed=r1.getString("g_besd");
          acbed=r1.getString("ac_beds");
          hemail=r1.getString("hemail");
          email_hosp=r1.getString("email_hospital");
          %>
          <div class="row">
              <div class="col-4 float-lift" >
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
              </div>
          <div class="col-4 float-right">
          <h3><%=hname%></h3>
          <p>
              Hospital name:<%=hname%><br>
              licence_no:<%=hname%><br>
              Hospital address:<%=address%><br>
              Hospital contact:<%=contact%><br>
              Hospital email:<%=hemail%><br>
              Emergency<%=emr%><br>
              Genral bed:<%=gbed%><br>
              Ac bed:<%=acbed%><br>
              
          </p>
          </div>
          </div>

          <%
      }
              %>
           