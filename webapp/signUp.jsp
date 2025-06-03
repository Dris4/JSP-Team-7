<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>HKNU cafe - signUp</title>

	<link href="css/signUp.css" rel="stylesheet" type="text/css">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet">
</head>
<body>
<% 
	//계정을 생성하지 못했을때
	String message = (String)session.getAttribute("message_signup");
	if(message != null){
		out.println("<script>");
		out.println("alert('"+ message +"')");
		out.println("</script>");
		session.removeAttribute("message_signup");
	}
%>



<!-- 회원가입 양식 -->
<div class="login_container">
	<a href="main.jsp" class="Title">회원가입</a>
	
	<div></div>
	
	<form name="signUp" method="post" action="makeAccount.jsp" onsubmit="return isAvilable()">
		<div>
			<input type="text" name="ID" class="login_input" placeholder="아이디">
		</div>
		<div>
			<input type="password" name="PW" class="login_input" placeholder="비밀번호">
		</div>
		<div>
			<input type="password" name="PW_re" class="login_input" placeholder="비밀번호 확인">
		</div>
		<div>
			<input type="text" name="Name" class="login_input" placeholder="닉네임">
		</div>
		<div>
			<input type="text" name="Email" class="login_input" placeholder="이메일">
		</div>
		<div>
			<input type="submit" value="signUp" class="round_button signup_button">
		</div>	
	</form>

	<div></div>

	<a href="login.jsp" class="signup_link">로그인하기</a>
</div>



<script>
//회원가입 양식이 올바른지 확인
function isAvilable(){
	let ID = document.signUp.ID;
	let PW = document.signUp.PW;
	let PW_re = document.signUp.PW_re;
	let name = document.signUp.Name;
	let email = document.signUp.Email;
	
	//정규식
	let check_ID = /^[-a-zA-Z0-9_.]{3,20}$/;
	let check_PW = /^[a-zA-Z0-9!@#$%^&*()_=+\[{\]}\\\|;:\'\",<\.>/?~`-]{4,}$/;
	let check_name = /^[^\ ]{3,}$/;
	let check_email = /^[-a-zA-Z0-9._%+!]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
	
	
	//아이디
	if(ID.value.length == 0){
		alert("아이디를 입력하지 않았습니다.");
		ID.focus();
		return false;
	}
	else if(!check_ID.test(ID.value)){
		alert("적절한 아이디가 아닙니다.");
		ID.focus();
		return false;
	}
	//비밀번호
	else if(PW.value.length == 0){
		alert("비밀번호를 입력하지 않았습니다.");
		PW.focus();
		return false;
	}
	else if(!check_PW.test(PW.value)){
		alert("적절한 비밀번호가 아닙니다.");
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
	else if(!check_name.test(name.value)){
		alert("적절한 닉네임이 아닙니다.");
		name.focus();
		return false;
	}
	//이메일
	else if(email.value.length == 0){
		alert("이메일을 입력하지 않았습니다.");
		email.focus();
		return false;
	}
	else if(!check_email.test(email.value)){
		alert("이메일 양식이 아닙니다.");
		email.focus();
		return false;
	}
	//통과
	else {
		return true;
	}
}
</script>
</body>
</html>