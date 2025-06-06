<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mysql.MySQL" %>
<%
	//세션 아이디 가져오기
	String ID = (String)session.getAttribute("user_id");

	//게시물 아이디, 게시자 아이디 가져오기
	String post_ID_string = request.getParameter("postID");
	if(post_ID_string == null){ post_ID_string = "-1";}
	int post_ID = Integer.parseInt(post_ID_string);
	
	MySQL DB = new MySQL();
	String post_userID = DB.getPoster(post_ID, "post_userID");
	if(post_userID == null){ post_userID = " ";}

	//연결이 잘못되었을때
	if(ID == null || post_ID == -1 || !post_userID.equals(ID)){ 
		if(!"Admin".equals(ID)){
			session.setAttribute("message_main", "잘못된 연결입니다.");
			response.sendRedirect("main.jsp");
			return;
		}
	}
	
	
	
	//게시물 삭제하기
	int result = DB.deletePoster(post_ID);
	
	//계정 삭제 여부 확인
	if(result == 1) {
		session.setAttribute("message_main", "게시물이 성공적으로 삭제되었습니다.");
		response.sendRedirect("main.jsp");
		return;
	} 
	else {
		session.setAttribute("message_webPost", "게시물을 삭제하는데에 문제가 발생했습니다.");
		response.sendRedirect("webPost.jsp?postID=" + post_ID);
		return;
	}
%>