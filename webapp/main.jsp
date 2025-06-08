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
<!-- <div class="search_area"> -->
<!-- 	<form name="search" class="search_bar" method="get" action="#"> -->
<!-- 		<input type="text" name="q" class="search_input"> -->
<!-- 		<input type="submit" value="⌕" class="search_submit"> -->
<!-- 	</form> -->
<!-- </div> -->

<br><br>

<!-- 게시물 목록 -->
<div class="content_body">
<% 
	int num = 1;
	while(true){
		String post_title = DB.getPoster(num, "post_title");
		if(post_title != null){
			String post_userID = DB.getPoster(num, "post_userID");
		  	String post_content = DB.getPoster(num, "post_content");
		  	String post_date = DB.getPoster(num, "post_date");
		  	String post_views = DB.getPoster(num, "post_views");
		  	String post_username = DB.getData(post_userID, "user_name");
		  	if(post_username == null) { post_username = "탈퇴한 이용자"; }
%>
	<div class="content_bar">
		<p style="color:#a8b3bd;">#<%= num %></p>
		
		<a href="webPost.jsp?postID=<%= num %>" class="truncate-text"><%= post_title %></a>
		
		<a href="AccountInfo.jsp?userID=<%= post_userID %>" style="margin-left: auto;"><%= post_username %></a>
		
		<p style="color:#a8b3bd;">|</p>
		<p> 👁️ <%= post_views %> </p>
		<p style="color:#a8b3bd;">|</p>
		<p><%= post_date %></p>
	</div>
<% 
		}

		if(DB.getPoster(num+1, "post_title") == null){ break; }
		num++;
	}
%>
</div>
<br>

<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>
</body>
</html>
