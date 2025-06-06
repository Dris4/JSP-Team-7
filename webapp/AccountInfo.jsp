<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - AccountInfo</title>
	
	<link href="css/AccountInfo.css" rel="stylesheet" type="text/css">
	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<%
	//유저 ID get으로 받기
	request.setCharacterEncoding("UTF-8");
	String ID = request.getParameter("userID");

	//유저 ID로 계정정보 불러오기
	MySQL DB = new MySQL();
	String Name = DB.getData(ID, "user_name");
	String Email = DB.getData(ID, "user_email");
	String Intro = DB.getData(ID, "user_intro");
	String Picture = DB.getData(ID, "user_picture");
	
	//세션 읽고 로그인 닉네임과 프로필사진 가져오기
	String sessionID = (String)session.getAttribute("user_id");
	String your_name = DB.getData(sessionID, "user_name");
    String your_picture = DB.getData(sessionID, "user_picture");
	
	//계정 삭제에 실패했을 때
	String message = (String)session.getAttribute("message_AccountInfo");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_AccountInfo");
	}
%>



<!-- 헤더 -->
<%
 	//세션이 있을 때
 	if(your_name != null) {
%>
<jsp:include page="WEB-INF/header_Session.jsp">
     <jsp:param name="ID" value="<%= sessionID %>" />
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



<!-- 유저정보 -->
<%
	//계정을 불러오는데 성공했을 시
	if(Email != null || Name != null || Intro != null){
%>

<div class="profile_container">
	<div class="profile_area">
		<img src=<%= Picture %>
		 	 alt=<%= ID %>
		 	 class="profile_img"
			 onerror="this.onerror=null; this.src='img/profile.png';">
			 
		<div class="profile_area_border"></div>
	</div>	 
	
	<div class="info_area">
		<p class="nickname"><%= Name %></p>
		<p class="email"><%= Email %></p>
		
		<div class="account_intro"><pre><%= Intro %></pre></div>
		
		<% 
		//유저 ID가 세션과 일치할 때
		if(sessionID == null){ sessionID = " "; }
		if(sessionID.equals(ID)){
		%>	
		<div class="button_area">
			<a href="editAccount.jsp" class="round_button edit_button">수정하기</a>
			<button class="round_button delete_button" onclick="askConfirmed()">삭제하기</button>
		</div>
		<%	
		}
		%>
	
	</div>
</div>
<script>
//계정 삭제 의사 재확인
function askConfirmed() {
    const cf = confirm("정말로 계정을 삭제하시겠습니까?");
    if (cf) { window.location.href = "deleteAccount.jsp"; } 
}
</script>



<%
	//계정을 불러오는데 실패했을 시
	} else {
%>

<div class="profile_container">
	<div class="noAccount">
		<p><b>계정정보를 불러오지 못했습니다.</b></p>
		<a href="main.jsp" class="turnback_link">메인으로</a>
	</div>
</div>

<%
	}
%>
<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>
</body>
</html>
