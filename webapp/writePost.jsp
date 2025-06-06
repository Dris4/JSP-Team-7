<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - writePost</title>

	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link href="css/writePost.css" rel="stylesheet" type="text/css">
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
	
	//연결이 잘못됐을때
	if(ID == null){
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	
	//계시물을 생성하지 못했을때
	String message = (String)session.getAttribute("message_writePost");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_writePost");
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



<!-- 게시물 작성 폼 -->
<div class="post_body">

	<form name="writePost" method="post" action="makePost.jsp" onsubmit="return isAvilable()" style="width:100%;">
		<div class="post_title">
			<input type="text" name="title" class="input_title" placeholder="제목을 입력해주세요.">
		</div>
		
		<hr>
	
		<div class="post_content">
			<textarea rows="" cols="" name="content" class="input_content" placeholder="게시물을 작성해주세요."></textarea>
		</div>
		
		<div class="button_area">
			<input type="submit" value="저장" class="round_button save_button">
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