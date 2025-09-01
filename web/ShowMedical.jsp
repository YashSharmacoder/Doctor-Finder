<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="c1.jsp" %>
<div style="margin-top: 200px;">
<h1 >Medical</h1>
<p>
    <a href="MedicineReg.jsp">Add new Shop Data</a>
</p>
<%
     Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    String s1="select * from medicaldata";
    PreparedStatement p1=cn.prepareStatement(s1);
     ResultSet r1=p1.executeQuery();
      while(r1.next())
      {
          String sname,oname,lno,address,contact,email;
          sname=r1.getString("s_name");
          oname=r1.getString("o_name");
          lno=r1.getString("ml_no");
          address=r1.getString("maddress");
          contact=r1.getString("mcontact");
          email=r1.getString("memail");
          %>
          <h3><%=sname%></h3>
          <p>
              Shop Name: <%=sname%><br>
              Owner Name: <%=oname%><br>
              License_no:<%=lno%><br>
              address: <%=address%><br>
              contact: <%=contact%><br>
              email: <%=email%><br>
              
          </p>
                
          <%
      }
          
    
          %>
</div>
          <%@include file="c2.jsp" %>