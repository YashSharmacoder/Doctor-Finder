<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>
<h1 >Medical</h1>
<p>
    <a href="MedicineReg.jsp">Add new Shop Data</a>
</p>
<%
    Class.forName("com.mysql.jdbc.Driver");
    
    String dbpath="jdbc:mysql://localhost:3306/db_yash";
    String dbuser="root";
    String dbpass="";
    Connection cn=DriverManager.getConnection(dbpath,dbuser,dbpass);
    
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
          <form method="post" action="EditMedicine.jsp"> 
                 <input name="H1" value="<%=sname%>" type="hidden">
                 <input type="submit" name="B1" value="Edite">
          </form>
                 <form method="post" action="DeleteMedical.jsp"> 
                 <input name="H1" value="<%=sname%>" type="hidden">
                 <input type="submit" name="B1" value="Delete">
          </form>
          <%
      }
          
    
          %>
          <%@include file="a2.jsp" %>
