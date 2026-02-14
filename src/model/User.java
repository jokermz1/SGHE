package model;

import java.sql.Blob;

public class User {

    private int idusers;
    private String usercode,username,userlastname,usersex,usertype,
    				usercontact,useraddress,userjob,userunity,userpass,userrg;
    private Blob picture;
    
	public int getIdusers() {
		return idusers;
	}
	public void setIdusers(int idusers) {
		this.idusers = idusers;
	}
	public String getUsercode() {
		return usercode;
	}
	public void setUsercode(String usercode) {
		this.usercode = usercode;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getUserlastname() {
		return userlastname;
	}
	public void setUserlastname(String userlastname) {
		this.userlastname = userlastname;
	}
	public String getUsersex() {
		return usersex;
	}
	public void setUsersex(String usersex) {
		this.usersex = usersex;
	}
	public String getUsertype() {
		return usertype;
	}
	public void setUsertype(String usertype) {
		this.usertype = usertype;
	}
	public String getUsercontact() {
		return usercontact;
	}
	public void setUsercontact(String usercontact) {
		this.usercontact = usercontact;
	}
	public String getUseraddress() {
		return useraddress;
	}
	public void setUseraddress(String useraddress) {
		this.useraddress = useraddress;
	}
	public String getUserjob() {
		return userjob;
	}
	public void setUserjob(String userjob) {
		this.userjob = userjob;
	}
	public String getUserunity() {
		return userunity;
	}
	public void setUserunity(String userunity) {
		this.userunity = userunity;
	}
	public String getUserpass() {
		return userpass;
	}
	public void setUserpass(String userpass) {
		this.userpass = userpass;
	}
	public String getUserrg() {
		return userrg;
	}
	public void setUserrg(String userrg) {
		this.userrg = userrg; 
	}
	public Blob getPicture() {
		return picture;
	}
	public void setPicture(Blob picture) {
		this.picture = picture;
	}
	@Override
	public String toString() {
		return "User [idusers=" + idusers + ", usercode=" + usercode + ", username=" + username + ", userlastname="
				+ userlastname + ", usersex=" + usersex + ", usertype=" + usertype + ", usercontact=" + usercontact
				+ ", useraddress=" + useraddress + ", userjob=" + userjob + ", userunity=" + userunity + ", userpass="
				+ userpass + ", userrg=" + userrg + "]";
	}
	
	
}