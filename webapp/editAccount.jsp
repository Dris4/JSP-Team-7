<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="mysql.MySQL" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - editAccount</title>
	
	<link href="css/editAccount.css" rel="stylesheet" type="text/css">
	<link href="css/header.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<%	
	//세션 정보 가져오기
	String ID = (String)session.getAttribute("user_id");

	//연결이 잘못되었을때
	if(ID == null){ 
		session.setAttribute("message_main", "잘못된 연결입니다.");
		response.sendRedirect("main.jsp");
		return;
	}
	
	//유저 ID로 계정정보 불러오기
	MySQL DB = new MySQL();
	String PW = DB.getData(ID, "user_PW");
	String Email = DB.getData(ID, "user_email");
	String Name = DB.getData(ID, "user_name");
	String Intro = DB.getData(ID, "user_intro");
	String Picture = DB.getData(ID, "user_picture");
	
	//계정을 수정하는데 실패했을때
	String message = (String)session.getAttribute("change_result");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("change_result");
	}
%>



<!-- 계정정보 입력양식 적절성 확인 -->
<script>
function isAvilable(){
	let PW = document.signUp.PW;
	let PW_re = document.signUp.PW_re;
	let name = document.signUp.Name;
	let email = document.signUp.Email;
	
	//비밀번호
	if(PW.value.length == 0){
		alert("비밀번호를 입력하지 않았습니다.");
		PW.focus();
		return false;
	}
	//비밀번호 확인
	else if(PW_re.value.length == 0){
		alert("비밀번호를 재확인 해주세요.");
		PW_re.focus();
		return false;
	}
	else if(PW.value != PW_re.value){
		alert("비밀번호가 일치하지 않습니다.");
		PW_re.focus();
		return false;
	}
	//닉네임
	else if(name.value.length == 0){
		alert("닉네임을 입력하지 않았습니다.");
		name.focus();
		return false;
	}
	//이메일
	else if(email.value.length == 0){
		alert("이메일을 입력하지 않았습니다.");
		email.focus();
		return false;
	}
	//통과
	else return true;
}
</script>



<!-- 헤더 -->
<%
 	//세션이 있을 때
 	if(Name != null) {
%>
<jsp:include page="WEB-INF/header_Session.jsp">
     <jsp:param name="ID" value="<%= ID %>" />
     <jsp:param name="Name" value="<%= Name %>" />
     <jsp:param name="Picture" value="<%= Picture %>" />
</jsp:include>
<%
	//세션이 없을 때
	} else {
%>
<jsp:include page="WEB-INF/header_noSession.jsp" />
<%
	}
%>



<!-- 계정정보 수정 -->
<div class="editAccount_container">
	<div class="edit_area">
	
		<p class="Title">수정하기</p>
	
		<form name="signUp" method="post" action="changeAccount.jsp" onsubmit="return isAvilable()">
		
			<div>
				<p> 아이디: <b><%= ID %></b> </p> 
				<input type="hidden" name="ID" value="<%= ID %>">
			</div>
			<div>
				<p> 비밀번호: </p> 
				<input type="password" name="PW" value="<%= PW %>" class="login_input" placeholder="비밀번호를 입력해주세요."><br>
				<input type="password" name="PW_re" class="login_input" placeholder="비밀번호를 다시한번 입력해주세요.">
			</div>
			<div>
				<p> 닉네임: </p> 
				<input type="text" name="Name" value="<%= Name %>" class="login_input" placeholder="닉네임을 설정해주세요.">
			</div>
			<div>
				<p> 이메일: </p> 
				<input type="text" name="Email" value="<%= Email %>" class="login_input" placeholder="이메일을 입력해주세요.">
			</div>
			<div>
				<p> 사진: </p> 
				<input type="text" name="Picture" value="<%= Picture %>" class="login_input picture_input">
			</div>
			<div>
				<p> 자기소개: </p> 
				<textarea rows="" cols="" name="Intro" class="intro_input" placeholder="소개문을 작성해주세요."><%= Intro %></textarea>
			</div>
			
			<div class="button_area">
				<input type="submit" value="저장" class="round_button save_button">
				<a href="AccountInfo.jsp?userID=<%= ID %>" class="round_button cancel_button">취소</a>
			</div>
	
		</form>
	</div>
</div>

<!-- 풋터 -->
<jsp:include page="WEB-INF/footer.jsp"/>
</body>
</html>