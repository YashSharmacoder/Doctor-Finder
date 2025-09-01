<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>

<%
    String nm=request.getParameter("q");
    System.out.print("Shop name"+nm);
    if(nm==null) nm=" ";
     Mylib obj=new Mylib();
        Connection cn=obj.createConnection();    
    String s1="select * from medical_with_medicine where s_name like '%"+nm+"%'";
    
    PreparedStatement p1=cn.prepareStatement(s1);
    
     ResultSet r1=p1.executeQuery();
     
      while(r1.next())
      {
          String sname,oname,lno,address,contact,email,mname,cname,price,e,milno;
          sname=r1.getString("s_name");
          oname=r1.getString("o_name");
          lno=r1.getString("mL_no");
          address=r1.getString("mAddress");
          contact=r1.getString("mcontact");
          email=r1.getString("mEmail");
          mname=r1.getString("M_name");
          cname=r1.getString("C_name");
          milno=r1.getString("lno");
          price=r1.getString("price");
          e=r1.getString("email");
          %>
          <div class="row">
              <div class="col-4 float-lift">
          <h3><%=sname%></h3>
          <p>
              Shop Name: <%=sname%><br>
              Owner Name: <%=oname%><br>
              License_no :<%=lno%><br>
              Address: <%= address %><br>
              contact: <%=contact%><br>
              email: <%=email%><br>
              
          </p>
              </div>
              <div class="col-4 float-right">
          <h3><%=mname%></h3>
          <p>
              Medicine Name: <%=mname%><br>
              Company Name: <%=cname %><br>
              License_no of Medicine:<%=milno%><br>
              price: <%= price %><br>
              Email of Medical:<%=  e %><br>
              
              
          </p>
              </div>
          </div>
                
          <%
      }
              %>
           