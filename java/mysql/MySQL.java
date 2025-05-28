package mysql;

import java.lang.Exception;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.sql.ResultSet;

public class MySQL{
	//MySQL에 연결하는 메소드
	private Connection getConnection() {
		String driverName="com.mysql.jdbc.Driver";
		String url = "jdbc:mysql://localhost:43306/hknu_project";
		String username = "root";
		String password = "0000";
		
		try {
			Class.forName(driverName);
			return DriverManager.getConnection(url, username, password);
		}
		catch(Exception e){
			System.out.println(e);
			return null;
		}
	}

	
		
	//MySQL에서 계정정보를 가져올때
	public String getData(String ID, String column) {
		Connection conn = getConnection();
		if(conn == null || ID == null || column == null) { return null; }
		ResultSet rs = null;
		try {
			Statement sm = conn.createStatement();
			String query = "SELECT * FROM account_data WHERE user_ID =" + "\"" + ID + "\"";
			rs = sm.executeQuery(query);
			
			rs.next();
			return rs.getString(column);
		}
		catch(Exception e){
			System.out.println(e);
			return null;
		}
	}
	
	//MySQL에 계정정보를 추가할때
	public int addData(String[] data) {
		Connection conn = getConnection();
		if(conn == null || data.length != 6 ) { return 0; }
		
		String picture = "\"" + data[5] + "\" ";
		if(data[5] == null) { picture = "NULL "; }
			
		try {
			Statement sm = conn.createStatement();
			String query = "INSERT INTO account_data VALUES("+  
					"\"" + data[0] + "\"," + //user_ID
					"\"" + data[1] + "\"," + //user_PW
					"\"" + data[2] + "\"," + //user_email
					"\"" + data[3] + "\"," + //user_name
					"\"" + data[4] + "\"," + //user_intro
					picture  + //user_picture
					")";
			return sm.executeUpdate(query);
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보를 수정할때
	public int updateData(String[] data) {
		Connection conn = getConnection();
		if(conn == null || data.length != 6 ) { return 0; }
		
		String picture = "user_picture =  \""+ data[5] + "\" ";
		if(data[5] == null) { picture = "user_picture = NULL "; }
		
		try {
			Statement sm = conn.createStatement();
			String query = "UPDATE account_data SET "+  
					"user_PW =       \""+ data[1] + "\", " +
					"user_email =    \""+ data[2] + "\", " +
					"user_name =     \""+ data[3] + "\", " +
					"user_intro =    \""+ data[4] + "\", " +
					picture +
					"WHERE user_ID = \""+ data[0] + "\"";
			return sm.executeUpdate(query);
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보를 삭제할때
	public int deleteData(String ID) {
		Connection conn = getConnection();
		if(conn == null || ID == null) { return 0; }
		try {
			Statement sm = conn.createStatement();
			String query = "DELETE FROM account_data WHERE user_ID =" + "\"" + ID + "\"";
			return sm.executeUpdate(query);
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보가 존재하는지 확인할때
	public boolean isExist(String ID) {
		Connection conn = getConnection();
		if(conn == null || ID == null) { return false; }
		try {
			Statement sm = conn.createStatement();
			String query = "SELECT COUNT(*) FROM account_data WHERE user_ID =" + "\"" + ID + "\"";
			ResultSet rs =  sm.executeQuery(query);
			
			rs.next();
			int result = rs.getInt(1);
			return (result != 0);
		}
		catch(Exception e){
			System.out.println(e);
			return false;
		}
	}
}