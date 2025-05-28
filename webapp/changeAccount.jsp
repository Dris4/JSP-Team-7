<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//계정 정보 가져오기
	request.setCharacterEncoding("UTF-8");

	String[] data = {
			request.getParameter("ID"),
			request.getParameter("PW"),
			request.getParameter("Email"),
			request.getParameter("Name"),
			request.getParameter("Intro"),
			request.getParameter("Picture")
	};
	
	//연결이 잘못되었을때
	if(data[0] == null){
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	
	//계정 정보 수정하기
	MySQL DB = new MySQL();
	int result = DB.updateData(data);
	
	//계정 정보 수정 여부 확인
	if(result == 1){
		response.sendRedirect("AccountInfo.jsp?userID=" + data[0]);
		return;
	}
	else {
		session.setAttribute("change_result", "계정을 수정하는데에 문제가 발생했습니다.");
		response.sendRedirect("editAccount.jsp");
		return;
	}
%>