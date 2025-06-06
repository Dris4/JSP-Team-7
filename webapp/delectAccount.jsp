<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//세션 아이디 가져오기
	String ID = (String)session.getAttribute("user_id");

	//연결이 잘못되었을때
	if(ID == null){ 
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}

	//어드민 계정일 때
	if(ID.equals("Admin")){
		session.setAttribute("message_AccountInfo", "어드민 계정은 삭제할 수 없습니다.");
		response.sendRedirect("AccountInfo.jsp?userID=" + ID);
		return;
	}

	//계정 삭제하기
	MySQL DB = new MySQL();
	int result = DB.deleteData(ID);
	
	//계정 삭제 여부 확인
	if(result == 1) {
		session.removeAttribute("user_id");
		session.setAttribute("message_main", "계정이 성공적으로 삭제되었습니다.");
		response.sendRedirect("main.jsp");
		return;
	} 
	else {
		session.setAttribute("message_AccountInfo", "계정을 삭제하는데에 문제가 발생했습니다.");
		response.sendRedirect("AccountInfo.jsp?userID=" + ID);
		return;
	}
%>
