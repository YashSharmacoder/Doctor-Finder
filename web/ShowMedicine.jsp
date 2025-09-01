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
    String s1="select * from medicinedata";
    PreparedStatement p1=cn.prepareStatement(s1);
     ResultSet r1=p1.executeQuery();
      while(r1.next())
      {
          String sname,oname,lno,price;
          sname=r1.getString("M_name");
          oname=r1.getString("C_name");
          lno=r1.getString("lno");
          price=r1.getString("price");
          %>
          <h3><%=sname%></h3>
          <p>
              Shop Name: <%=sname%><br>
              Owner Name: <%=oname%><br>
              License_no:<%=lno%><br>
              Price: <%=price%><br>
              
          </p>
          
          <%
      }
          
    
          %>
</div>
          <%@include file="c2.jsp" %>
