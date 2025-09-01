package vgt.java.models;
import java.sql.*;
import yash.doctorfinder.Mylib;
import java.util.ArrayList;

public class MedicalModel 
{
    String s_name,o_name,lno,address,contact,email,pass;
    public MedicalModel()
    {
        
    }

    public MedicalModel(String s_name, String o_name, String lno, String address, String contact, String email, String pass) {
        this.s_name = s_name;
        this.o_name = o_name;
        this.lno = lno;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.pass = pass;
    }

    public String getS_name() {
        return s_name;
    }

    public void setS_name(String s_name) {
        this.s_name = s_name;
    }

    public String getO_name() {
        return o_name;
    }

    public void setO_name(String o_name) {
        this.o_name = o_name;
    }

    public String getLno() {
        return lno;
    }

    public void setLno(String lno) {
        this.lno = lno;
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

        
    public int SaveMedical()
    {
        int a=0;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            
            String s1="insert into medicaldata values(?,?,?,?,?,?)";
            String s2="insert into logindata values(?,?,?)";
            
            PreparedStatement p1=cn.prepareStatement(s1);
            PreparedStatement p2=cn.prepareStatement(s2);
            
            p1.setString(1, s_name);
            p1.setString(2, o_name);
            p1.setString(3, lno);
            p1.setString(4, address);
            p1.setString(5, contact);
            p1.setString(6, email);
            
            p2.setString(1, email);
            p2.setString(2, pass);
            p2.setString(3, "Medical");
            
            int x=p1.executeUpdate();
            int y=p2.executeUpdate();
            if(x==1 && y==1) a=1;        
            
        }
        catch(Exception e)
        {
            System.out.println(e);
            a=2;
        }
        return a;
    }
    
    public MedicalModel getMedical()
    {
        MedicalModel med=null;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            
            String s1="select * from medicaldata where mEmail=?";
            PreparedStatement p1=cn.prepareStatement(s1);
            
            p1.setString(1, email);
            
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
              med=new MedicalModel();
                String a,b,c,d,e,f;
                a=med.getS_name();
                b=med.getO_name();
                c=med.getAddress();
                d=med.getContact();
                e=med.getLno();
                f=med.getEmail();
                
                med.setS_name(s_name);
                med.setO_name(o_name);
                med.setAddress(address);
                med.setContact(contact);
                med.setLno(lno);
                med.setEmail(email);
            }
        }
        catch(Exception e)
        {
            System.out.println(e);
            med=null;
            
        }
        return med;
    }
    public static ArrayList<MedicalModel>getMedicals()
    {
        ArrayList<MedicalModel> lst=new ArrayList<MedicalModel>();
        try
        {
            Connection cn=new Mylib().createConnection();
            System.out.println("Helllo4");
            String s1="select * from medicaldata";
            PreparedStatement p1=cn.prepareStatement(s1);
            System.out.println("Helllo3");
            ResultSet r1=p1.executeQuery();
            while(r1.next())
            {
                System.out.println("Helllo1");
                MedicalModel med=new MedicalModel();
                
                String a,b,c,d,e,f;
                a=r1.getString("s_name");
                b=r1.getString("o_name");
                c=r1.getString("address");
                d=r1.getString("contact");
                e=r1.getString("lno");
                f=r1.getString("email");
                
                med.setS_name(a);
                med.setO_name(b);
                med.setAddress(c);
                med.setContact(d);
                med.setLno(e);
                med.setEmail(f);
                lst.add(med);   
            } 
        }
        catch(Exception e)
        {
            System.out.println(e);
            System.out.println("hello");
        }
            return lst;

}
}
