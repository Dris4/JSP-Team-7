<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% 
	//로그인 세션 제거 후 메인으로
	session.removeAttribute("user_id");
	response.sendRedirect("main.jsp");
	return;
%>