<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//게시물 정보 가져오기
	request.setCharacterEncoding("UTF-8");

	String[] data = {
			request.getParameter("post_ID"),
			request.getParameter("title"),
			request.getParameter("content"),
	};
	
	//연결이 잘못되었을때
	if(data[0] == null){
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	
	//게시물 수정하기
	MySQL DB = new MySQL();
	int result = DB.updatePoster(data);
	
	//게시물 수정 여부 확인
	if(result == 1){
		response.sendRedirect("webPost.jsp?postID=" + data[0]);
		return;
	}
	else {
		session.setAttribute("message_editPost", "게시물을 수정하는데에 문제가 발생했습니다.");
		response.sendRedirect("editPost.jsp?postID=" + data[0]);
		return;
	}
%>