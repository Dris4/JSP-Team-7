<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>this is title - HKNU cafe</title>

	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link href="css/webPost.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<%
	//세션 읽고 유저 닉네임과 프로필사진 가져오기(헤더)
	String ID = (String)session.getAttribute("user_id");
	MySQL DB = new MySQL();
	String your_name = DB.getData(ID, "user_name");
  	String your_picture = DB.getData(ID, "user_picture");
  	
 	//게시물을 삭제하는데 실패했을때
  	String message = (String)session.getAttribute("message_webPost");
  	if(message != null){
  		out.println("<script>");
  		out.println("alert('"+ message +"')");
  		out.println("</script>");
  		session.removeAttribute("message_webPost");
  	}
  	
  	//게시물 정보 가져오기
  	String post_ID_string = request.getParameter("postID");
  	if(post_ID_string == null){ post_ID_string = "-1";}
  	int post_ID = Integer.parseInt(post_ID_string);
  	
  	String post_userID = DB.getPoster(post_ID, "post_userID");
  	String post_title = DB.getPoster(post_ID, "post_title");
  	String post_content = DB.getPoster(post_ID, "post_content");
  	String post_date = DB.getPoster(post_ID, "post_date");
  	String post_views = DB.getPoster(post_ID, "post_views");
  	String post_username = DB.getData(post_userID, "user_name");
  	if(post_username == null) { post_username = "탈퇴한 이용자"; }
  	
  	//조회수 증가시키기
  	DB.plusviews(post_ID);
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



<!-- 게시물 -->
<div class="post_body">
<% 
	//게시물이 존재할 때
	if(post_title != null){
%>
	<p class="post_title"><%= post_title %></p>
	
	<div class="post_button">
		<a href="AccountInfo.jsp?userID=<%= post_userID %>"><%= post_username %></a>
		<p>|</p>
		<p><%= post_date %></p>
		<p>|</p>
		<p>조회수: <%= post_views %></p>
		<p> </p>
<% 
		//게시자 아이디와 세션 아이디가 일치할 때
		if(post_userID.equals(ID) || "Admin".equals(ID)){
%>
		<a href="editPost.jsp?postID=<%= post_ID %>">수정</a>
		<a href="deletePost.jsp?postID=<%= post_ID %>" onclick="return confirm('정말로 게시물을 삭제하시겠습니까?');">삭제</a>
<% 
		}
%>
	</div>
	
	<hr>
	
	<div class="post_content">
		<pre><%= post_content %></pre>
	</div>
<%
	//게시물이 존재하지 않을 때
	} else {
%>
	<div class="post_content">
		<p style="text-align:center; font-size:70px; color:#00a79e;">게시물이 존재하지 않습니다.</p>
	</div>
<% 
	}
%>
</div>



<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>
</body>
</html>