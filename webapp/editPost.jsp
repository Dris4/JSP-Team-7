<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - editPost</title>

	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link href="css/editPost.css" rel="stylesheet" type="text/css">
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
	
	//게시물 아이디, 게시자 아이디, 게시물 제목, 게시물 내용 가져오기
	String post_ID_string = request.getParameter("postID");
	if(post_ID_string == null){ post_ID_string = "-1";}
	int post_ID = Integer.parseInt(post_ID_string);
	
	String post_userID = DB.getPoster(post_ID, "post_userID");
	if(post_userID == null){ post_userID = " ";}
	String post_title = DB.getPoster(post_ID, "post_title");
  	String post_content = DB.getPoster(post_ID, "post_content");
	
	//연결이 잘못되었을때
	if(ID == null || post_ID == -1 || !post_userID.equals(ID)){ 
		if(!"Admin".equals(ID)){
			session.setAttribute("message_main", "잘못된 연결입니다.");
			response.sendRedirect("main.jsp");
			return;
		}
	}
	
	//계시물을 수정하지 못했을때
	String message = (String)session.getAttribute("message_editPost");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_editPost");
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



<!-- 게시물 수정 폼 -->
<div class="post_body">

	<form name="writePost" method="post" action="changePost.jsp" onsubmit="return isAvilable()" style="width:100%;">
	
		<input type="hidden" name="post_ID" value="<%= post_ID %>">
		
		<div class="post_title">
			<input type="text" name="title" class="input_title" placeholder="제목을 입력해주세요." value="<%= post_title %>">
		</div>
		
		<hr>
	
		<div class="post_content">
			<textarea rows="" cols="" name="content" class="input_content" placeholder="게시물을 작성해주세요."><%= post_content %></textarea>
		</div>
		
		<div class="button_area">
			<input type="submit" value="수정" class="round_button save_button">
			<a href="main.jsp" class="round_button cancel_button">취소</a>
		</div>
	</form>

</div>

<script>
function isAvilable(){
	let title = document.writePost.title;
	let content = document.writePost.content;
	
	if(title.value.trim().length === 0){
		alert("제목을 입력하지 않았습니다.");
		title.focus();
		return false;
	}
	else if(content.value.length == 0){
		alert("내용을 입력하지 않았습니다.");
		content.focus();
		return false;
	}
	else{
		return true;
	}
}
</script>

<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>

</body>
</html>