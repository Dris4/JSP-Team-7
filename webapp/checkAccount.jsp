<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//이미 세션이 존재할 때
	String sessionID = (String)session.getAttribute("user_id");
	if(sessionID != null){ response.sendRedirect("main.jsp"); }

	//로그인 정보 가져오기
	request.setCharacterEncoding("UTF-8");
	
	String ID = request.getParameter("ID");
	String PW = request.getParameter("PW");

	//유저 비밀번호 가져오기
	MySQL DB = new MySQL();
	String user_PW = DB.getData(ID, "user_PW");
	
	
	
	//계정이 존재하지 않을 때
	if(user_PW == null){
		session.setAttribute("message_login", "계정이 존재하지 않습니다.");
		response.sendRedirect("login.jsp");
		return;
	}
	//비밀번호가 일치할 때
	else if(PW.equals(user_PW)){
		session.setAttribute("user_id", ID);
		response.sendRedirect("main.jsp");
		return;
	}
	//비밀번호가 일치하지 않을 때
	else{
		session.setAttribute("message_login", "비밀번호가 일치하지 않습니다.");
		response.sendRedirect("login.jsp");
		return;
	}
%>