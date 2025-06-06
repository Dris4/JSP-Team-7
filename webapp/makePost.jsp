<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//DB 연동하기
	MySQL DB = new MySQL();

	//게시물 작성 정보 가져오기
	request.setCharacterEncoding("UTF-8");
	int maxID = DB.maxPosterID();
	String[] data = {
			String.valueOf(maxID + 1),
			(String)session.getAttribute("user_id"),
			request.getParameter("title"),
			request.getParameter("content")
	};
	
	//연결이 잘못되었을때
	int result = 0;
	if(data[1] == null){
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	//게시물 생성하기
	else{
		result = DB.addPoster(data);
	}
	
	//게시물 생성 여부 확인
	if(result == 1){
		response.sendRedirect("webPost.jsp?postID=" + data[0]);
		return;
	} 
	else {
		session.setAttribute("message_writePost", "게시물을 생성하는데에 문제가 발생했습니다.");
		response.sendRedirect("writePost.jsp");
		return;
	}
%>