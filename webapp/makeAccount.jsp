<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//회원가입 정보 가져오기
	request.setCharacterEncoding("UTF-8");

	String[] data = {
			request.getParameter("ID"),
			request.getParameter("PW"),
			request.getParameter("Email"),
			request.getParameter("Name"),
			"안녕하세요.",
			""
	};
	
	//DB 연동하기
	MySQL DB = new MySQL();
	int result = 0;
	
	
	//중복된 아이디인지 확인
	if(DB.isExist(data[0])){
		session.setAttribute("message_signup", "이미 존재하는 아이디입니다.");
		response.sendRedirect("signUp.jsp");
		return;
	}
	//연결이 잘못되었을때
	else if(data[0] == null){
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	//계정 생성하기
	else{
		result = DB.addData(data);
	}
	
	//계정 생성 여부 확인
	if(result == 1){
		session.setAttribute("message_main", "계정이 성공적으로 생성되었습니다!");
		response.sendRedirect("main.jsp");
		return;
	} 
	else {
		session.setAttribute("message_signup", "계정을 생성하는데에 문제가 발생했습니다.");
		response.sendRedirect("signUp.jsp");
		return;
	}
%>