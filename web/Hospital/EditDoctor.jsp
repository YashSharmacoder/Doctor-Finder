<%@page import="yash.doctorfinder.Mylib"%>
<%@page import="java.sql.*" %>
<%@include file="a1.jsp" %>
<h1>Edit and save the doctor registration</h1>

<%
    String ee=request.getParameter("H1");
    if(ee==null)
    {
        %>
        <h3>Select Hospital first</h3>
        <%
    }
    else
    {
       Mylib obj=new Mylib();
    Connection cn=obj.createConnection();

    String s1="select * from doctordata where email=?";
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, ee);
    
    ResultSet r1=p1.executeQuery();
    
    if(r1.next())
    {
       String name,address,contact,email,quali,speci,m,t,w,thur,f,s,sunday,time;;
          name=r1.getString("dname");
          address=r1.getString("address");
          contact=r1.getString("contact");
          email=r1.getString("email");
          quali=r1.getString("Qualification");
          speci=r1.getString("Specialization");
          m=r1.getString("monday");
          t=r1.getString("tuesday");
          w=r1.getString("wednesday");
          thur=r1.getString("Thursday");
          f=r1.getString("Friday");
          s=r1.getString("Saturday");
          sunday=r1.getString("Sunday");
          time=r1.getString("timing");
          
          %>
<form method="post" action="EditDoctor1.jsp">
    <p>
        Name<input type="text" value="<%=name%>" name="t1" id="txt1"/>
            <span id="sp1"></span>
        </p>
        <p>
            Address<input type="text" value="<%=address%>" name="t2" id="txt2"/>
            <span id="sp2"></span>
        </p>
        <p>
            contact<input type="text" value="<%=contact%>" name="t3" id="txt3"/>
            <span id="sp3"></span>
        </p>
        <p>
            Email<input type="text" value="<%=email%>" name="t4" id="txt4"/>
            <span id="spp4"></span>
        </p>
        <p>
            Qualification<input type="text" value="<%=quali%>" name="t5" id="txt5"/>
            <span id="sp5"></span>
        </p>
        <p>
            Specialization<input type="text" name="t6" value="<%=speci%>" id="txt6"/>
            <span id="sp6"></span>
        </p>
        
        <p>
        work_days:
                      <%
                    if(m.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t8" id="y1" value="yes">Monday
                        <%
                    }
                    else
                    {
                        %>
                        <input type="checkbox"  name="t8" id="y1" value="yes">Monday
                        <%
                    }
                        %>
                        <%
                    if(t.equalsIgnoreCase("yes"))
                   
                    {
                        %>
                        <input type="checkbox" checked name="t9" id="y2" value="yes">Tuesday
                        <%
                    }
                    else
                    {
                        %>
                        <input type="checkbox"  name="t9" id="y2" value="yes">Tuesday
                        <%
                    }
                        %>
                        <%
                    if(w.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t10" id="y3" value="yes">Wednesday
                        <%
                    }
                     else
                    {
                        %>
                        <input type="checkbox" checked name="t10" id="y3" value="yes">Wednesday                        <%
                    }
                        %>
                        <%
                    if(thur.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t11" id="y4" value="yes">Thursday
                        <%
                    }
                    else
                    {
                        %>
                        <input type="checkbox" checked name="t11" id="y4" value="yes">Thursday
                        <%
                    }
                       
                    if(f.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t12" id="y5" value="yes">Friday
                        <%
                    }
                    else
                    {
                        %>
                        <input type="checkbox" checked name="t12" id="y5" value="yes">Friday
                        <%
                    }
                    if(s.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t13" id="y6" value="yes">Saturday
                        <%
                    }
                    else
                    {
                        %>
                        <input type="checkbox" checked name="t13" id="y6" value="yes">Saturday
                        <%
                    }
                    if(sunday.equalsIgnoreCase("yes"))
                    {
                        %>
                        <input type="checkbox" checked name="t14" id="y7" value="yes">Sunday
                        <%
                    } 
                    else
                    {
                        %>
                        <input type="checkbox" checked name="t14" id="y7" value="yes">Sunday
                        <%
                    }
                    %>
        </p>
            <span id="sp8"></span>
             <p>
            Time<input type="text" name="t15" value="<%=time%>" id="txt8"/>
            <span id="sp9"></span>
        </p>
        
        
        <p>
            <input type="submit" name="B1" id="btn1" value="Save Changes"/>
        </p>
    
    </form>
  <%
    }
        else
        {
            %>
            <h3>No data found</h3>
            <%
        }
    }
%>
<h2>
    <a href="ShowDoctor.jsp">Back</a>
</h2> 
<%@include file="a2.jsp" %>