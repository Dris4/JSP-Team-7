<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe</title>
	
	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link href="css/main.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
</head>
<body>
<% 
	//세션 읽고 유저 닉네임과 프로필사진 가져오기
	String ID = (String)session.getAttribute("user_id");
	MySQL DB = new MySQL();
	String your_name = DB.getData(ID, "user_name");
    String your_picture = DB.getData(ID, "user_picture");
	
	//회원가입에 성공했을때, 계정을 삭제했을때, 잘못된 연결일때
	String message = (String)session.getAttribute("message_main");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_main");
	}
%>



<!-- 헤더 -->
<%
 	//세션이 있을 때
 	if(your_name != null) {
 %>
<jsp:include page="WEB-INF/header_Session.jsp">
     <jsp:param name="ID" value="<%= ID %>" />
     <jsp:param name="Name" value="<%= your_name %>" />
     <jsp:param name="Picture" value="<%= your_picture %>" />
</jsp:include>
<%
	//세션이 없을 때
	} else {
%>
<jsp:include page="WEB-INF/header_noSession.jsp" />
<%
	}
%>



<!-- 검색바 -->
<div class="search_area">
	<form name="search" class="search_bar" method="get" action="#">
		<input type="text" name="q" class="search_input">
		<input type="submit" value="⌕" class="search_submit">
	</form>
</div>



<!-- 게시물 목록(임시) -->
<div class="content_body">
<% 
	for(int i=0; i<30; i++){
%>
	<div class="content_bar">
		<p style="color:#a8b3bd;">#<%= i %></p>
		
		<a href="#" class="truncate-text">this is title</a>
		
		<a href="#" style="margin-left: auto;">name</a>
		
		<p style="color:#a8b3bd;">|</p>
		<p> 👁️ 00 </p>
		<p style="color:#a8b3bd;">|</p>
		<p> ❤️ 00 </p>
		<p style="color:#a8b3bd;">|</p>
		<p>0000.00.00</p>
	</div>
<% 
	}
%>

	<div class="blank_bar"></div>
	<div class="blank_bar"></div>
</div>

<br>



<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>
</body>
</html>