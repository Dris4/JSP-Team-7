package mysql;

import java.lang.Exception;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.PreparedStatement;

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
		if(ID == null || column == null) { return null; }
		String query = "SELECT * FROM account_data WHERE user_ID = ?";
		try (Connection conn = getConnection(); 
			 PreparedStatement sm = conn.prepareStatement(query);){
			sm.setString(1, ID);
			
		try (ResultSet rs = sm.executeQuery();){
			rs.next();
			return rs.getString(column);
		}}
		
		catch(Exception e){
			System.out.println(e);
			return null;
		}
	}
	
	//MySQL에 계정정보를 추가할때
	public int addData(String[] data) {
		if(data.length != 6) { return 0; }
		String query = "INSERT INTO account_data VALUES(?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection();
			 PreparedStatement sm = conn.prepareStatement(query);){
			
			for(int i = 0; i<6; i++){ sm.setString(i+1, data[i]); }
			
			return sm.executeUpdate();
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보를 수정할때
	public int updateData(String[] data) {
		if(data.length != 6 ) { return 0; }
		String query = "UPDATE account_data SET "+  
				"user_PW = 		 ?,"+
				"user_email = 	 ?,"+
				"user_name = 	 ?,"+
				"user_intro = 	 ?,"+
				"user_picture =  ?" +
				"WHERE user_ID = ?";
		try (Connection conn = getConnection();
			 PreparedStatement sm = conn.prepareStatement(query);){
			
			for(int i = 1; i<6; i++){ sm.setString(i, data[i]); }
			sm.setString(6, data[0]);
			
			return sm.executeUpdate();
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보를 삭제할때
	public int deleteData(String ID) {
		if(ID == null) { return 0; }
		String query = "DELETE FROM account_data WHERE user_ID = ?";
		try (Connection conn = getConnection();
			 PreparedStatement sm = conn.prepareStatement(query);){
			sm.setString(1, ID);
			return sm.executeUpdate();
		}
		catch(Exception e){
			System.out.println(e);
			return 0;
		}
	}
	
	//MySQL에서 계정정보가 존재하는지 확인할때
	public boolean isExist(String ID) {
		if(ID == null) { return false; }
		String query = "SELECT COUNT(*) FROM account_data WHERE user_ID = ?";
		try (Connection conn = getConnection();
			 PreparedStatement sm = conn.prepareStatement(query);){
			sm.setString(1, ID);
			
		try(ResultSet rs =  sm.executeQuery();){
			rs.next();
			return (rs.getInt(1) != 0);
		}}
		
		catch(Exception e){
			System.out.println(e);
			return false;
		}
	}
}