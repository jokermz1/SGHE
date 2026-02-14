package dao;


import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.User;
import model.Patient;


public class UseryDao {
	
	 public static Connection getConnection(){
		 Connection conn=null;
		 try {
			Class.forName("com.mysql.jdbc.Driver");
			conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/sghe", "gildo", "2024");
		} catch (Exception e) {
			System.out.println(e);
		}
		return conn;
	 }
	 
	 public static List<User> getAllUsers() {
	        List<User> users = new ArrayList<User>();
	        try {
	        	Connection conn=getConnection();
	            PreparedStatement ps= (PreparedStatement) conn.prepareStatement("select * from users");
	            ResultSet rs = ps.executeQuery();
	            while (rs.next()) {
	                User user = new User();
	                user.setIdusers(rs.getInt("idusers"));
	                user.setUsercode(rs.getString("usercode"));
	                user.setUsername(rs.getString("username"));
	                user.setUserlastname(rs.getString("userlastname"));
	                user.setUsersex(rs.getString("usergenre"));
	                user.setUsertype(rs.getString("usertype"));
	                user.setUsercontact(rs.getString("usercontact"));
	                user.setUseraddress(rs.getString("useraddress"));
	                user.setPicture(rs.getBlob("picture"));
	                user.setUserjob(rs.getString("userjob"));
	                user.setUserunity(rs.getString("userunity"));
	                user.setUserpass(rs.getString("userpass"));
	                user.setUserrg(rs.getString("userrg"));
	                users.add(user);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }

	        return users;
	 } 
	 
	 public static User getUserById(int idusers) {
	        User user = null;
	        try {
	        	Connection conn=getConnection();
	        	PreparedStatement ps= (PreparedStatement) conn.prepareStatement("select * from users where idusers=?");
	            ps.setInt(1, idusers);
	            ResultSet rs = ps.executeQuery();

	            if(rs.next()) {
	            	user=new User();
	                user.setIdusers(rs.getInt("idusers"));
	                user.setUsercode(rs.getString("usercode"));
	                user.setUsername(rs.getString("username"));
	                user.setUserlastname(rs.getString("userlastname"));
	                user.setUsersex(rs.getString("usergenre"));
	                user.setUsertype(rs.getString("usertype"));
	                user.setUsercontact(rs.getString("usercontact"));
	                user.setUseraddress(rs.getString("useraddress"));
	                user.setPicture(rs.getBlob("picture"));
	                user.setUserjob(rs.getString("userjob"));
	                user.setUserunity(rs.getString("userunity"));
	                user.setUserpass(rs.getString("userpass"));
	                user.setUserrg(rs.getString("userrg"));
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return user;
	    }

	 public static int deleteUser(User user) {
		 int status=0;
	        try {
	        	Connection conn=getConnection();
	        	PreparedStatement ps= (PreparedStatement) conn.prepareStatement("delete from users where idusers=?");
	            // Parameters start with 1
	            ps.setInt(1, user.getIdusers());
	            status=ps.executeUpdate();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	       return status;
	    }
	 public static int addUser(User user) {
		 int status=0;
	        try {
	        	Connection conn=getConnection();
	            PreparedStatement ps = (PreparedStatement) conn
	                    .prepareStatement("insert into users(usercode,username,userlastname,usergenre,usertype,usercontact,useraddress,picture,userjob,userunity,userpass,userrg) values (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? );");
	            // Parameters start with 1
	            ps.setString(1, user.getUsercode());
	            ps.setString(2, user.getUsername());
	            ps.setString(3, user.getUserlastname());
	            ps.setString(4, user.getUsersex());
	            ps.setString(5, user.getUsertype());
	            ps.setString(6, user.getUsercontact());
	            ps.setString(7, user.getUseraddress());
	            ps.setBlob(8, user.getPicture());
	            ps.setString(9, user.getUserjob());
	            ps.setString(10, user.getUserunity());
	            ps.setString(11, user.getUserpass());
	            ps.setString(12,user.getUserrg());
	            status=ps.executeUpdate();

	        } catch (Exception e) {
	            e.printStackTrace();       
	        }
	     return status;
	}
	 public static int updateUser(User user) {
		 int status=0;
	        try {
	        	Connection conn=getConnection();
	            PreparedStatement ps = conn.prepareStatement("update users set usercode=?,username=?,userlastname=?,usergenre=?,usertype=?,usercontact=?,useraddress=?,picture=?,userjob=?,userunity=?,userpass=?,userrg=? where idusers=?;");
	            // Parameters start with 1
	            ps.setString(1, user.getUsercode());
	            ps.setString(2, user.getUsername());
	            ps.setString(3, user.getUserlastname());
	            ps.setString(4, user.getUsersex());
	            ps.setString(5, user.getUsertype());
	            ps.setString(6, user.getUsercontact());
	            ps.setString(7, user.getUseraddress());
	            ps.setBlob(8, user.getPicture());
	            ps.setString(9, user.getUserjob());
	            ps.setString(10, user.getUserunity());
	            ps.setString(11, user.getUserpass());
	            ps.setString(12,user.getUserrg());
	            ps.setInt(13, user.getIdusers());
	            status=ps.executeUpdate();

	        } catch (Exception e) {
	            e.printStackTrace();       
	        }
	     return status;
	 }
	 /*Envio de Atestados*/
	 public static int send(Patient p){
			int status=0;  
		    try{  
		        Connection con=getConnection();  
		        PreparedStatement ps=(PreparedStatement)con.prepareStatement("insert into atestado(name,desease,treatment,timeCourse,time,companionType,companionName,city,date,docName,number1,number2,docSpecialty,serviceUnit,street)VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?);");  
		        ps.setString(1,p.getName());  
		        ps.setString(2,p.getDesease());  
		        ps.setString(3,p.getTreatment());  
		        ps.setString(4,p.getTimeCourse());  
		        ps.setString(5,p.getTime());
		        ps.setString(6,p.getCompanionType());
		        ps.setString(7,p.getCompanionName());
		        ps.setString(8,p.getCity());
		        ps.setString(9,p.getDate());
		        ps.setString(10,p.getDocName());
		        ps.setString(11,p.getNumber1());
		        ps.setString(12,p.getNumber2());
		        ps.setString(13,p.getDocSpecialty());
		        ps.setString(14,p.getServiceUnit());
		        ps.setString(15,p.getStreet());

		        status=ps.executeUpdate();  
		    }catch(Exception e){System.out.println(e);}  
		    return status;  
		}
		
}
