<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - Login</title>
	
	<link href="css/login.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<% 
	//이미 세션이 존재할 때
	String sessionID = (String)session.getAttribute("user_id");
	if(sessionID != null){ 
		response.sendRedirect("main.jsp");
		return;
	}
	
	//로그인에 실패했을 때
	String message = (String)session.getAttribute("message_login");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_login");
	}
%>

<script>
//아이디 비밀번호 입력 여부 확인
function isAvilable(){
	let ID = document.login.ID;
	let PW = document.login.PW;
	
	if(ID.value.length == 0){
		document.getElementById("login").innerHTML = "아이디를 입력해주세요.";
		ID.focus();
		return false;
	}
	else if(PW.value.length == 0){
		document.getElementById("login").innerHTML = "비밀번호를 입력해주세요.";
		PW.focus();
		return false;
	}
	else {
		return true;
	}
}
</script>



<!-- 로그인 입력란 -->
<div class="login_container">
	<a href="main.jsp" class="Title">HKNU cafe</a>
	
	<div></div>
	
	<form name="login" method="post" action="checkAccount.jsp" onsubmit="return isAvilable()">
		<div>
			<input type="text" name="ID" class="login_input" placeholder="아이디">
		</div>
		<div>
			<input type="password" name="PW" class="login_input" placeholder="비밀번호">
		</div>
		<p id="login" style="text-align:center; color:red;"></p>
		<div>
			<input type="submit" value="login" class="round_button login_button">
		</div>
	</form>
	
	<div></div><div></div>
	
	<a href="signUp.jsp" class="signup_link">회원가입</a>
</div>
</body>
</html>