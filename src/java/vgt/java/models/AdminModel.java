package vgt.java.models;
import com.mysql.jdbc.Messages;
import java.sql.*;
import java.util.*;
import yash.doctorfinder.Mylib;


public class AdminModel 
{
  private String name,address,contact,email,pass,cof_pass; 
  
  public AdminModel()
  {
      
  }

    public AdminModel(String name, String address, String contact, String email, String pass, String cof_pass) {
        this.name = name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.pass = pass;
        this.cof_pass = cof_pass;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    public String getCof_pass() {
        return cof_pass;
    }

    public void setCof_pass(String cof_pass) {
        this.cof_pass = cof_pass;
    }

  
  
    public int SaveAdmin()
    {
        int a=0;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            
           //create sql command
        String s1="insert into admindata values(?,?,?,?)";
        String s2="insert into logindata values(?,?,?)";

        //cfreate statment 
        PreparedStatement p1=cn.prepareStatement(s1);
        PreparedStatement p2=cn.prepareStatement(s2);

        //set data in place of ?
        p1.setString(1, name);
        p1.setString(2, address);
        p1.setString(3, contact);
        p1.setString(4, email);

        p2.setString(1, email);
        p2.setString(2, pass);
        p2.setString(3, "admin");

        //send data to tables
            int x=p1.executeUpdate();
            int y=p2.executeUpdate();
            if(x==1 && y==1) a=1;        }
        catch(Exception e)
        {
            System.out.println(e);
            a=2;
        }
      return a;  
    }
    public AdminModel getAdmin()
    {
        AdminModel adm=null;
        try
        {
            
          Mylib obj=new Mylib();
          Connection cn=obj.createConnection();
          
           
           String s1="select * from admindata where email=?";
           PreparedStatement p1=cn.prepareStatement(s1);
           p1.setString(1, email);
           
           ResultSet r1=p1.executeQuery();
           if(r1.next())
           {
               adm=new AdminModel();
                String a,b,c,d;
                a=r1.getString("name");
                b=r1.getString("address");
                c=r1.getString("contact");
                d=r1.getString("email");
                
                adm.setName(a);
                adm.setAddress(b);
                adm.setContact(c);
                adm.setEmail(d);
           }
            
        }
        catch(Exception e)
        {
            System.out.println(e);
            adm=null;
        }
        return adm;
    }
    public static ArrayList<AdminModel> getAdmins()
    {
        ArrayList<AdminModel> lst=new ArrayList<AdminModel>();
        try
        {
            Connection cn=new Mylib().createConnection();
            
            String s1="select * from admindata";
            PreparedStatement p1=cn.prepareStatement(s1);
            
            ResultSet r1=p1.executeQuery();
            while(r1.next())
            {
                AdminModel adm=new AdminModel();
                
                String a,b,c,d;
                a=r1.getString("name");
                b=r1.getString("address");
                c=r1.getString("contact");
                d=r1.getString("email");
                
                adm.setName(a);
                adm.setAddress(b);
                adm.setContact(c);
                adm.setEmail(d);
                lst.add(adm);   
            } 
        }
        catch(Exception e)
        {
            System.out.println(e);
        }
            return lst;
    }
}
