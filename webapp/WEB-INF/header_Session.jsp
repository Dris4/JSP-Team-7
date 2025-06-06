<!-- 세션이 있을 때 -->
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	//필요한 파라미터: Name, Picture, ID
	String ID = request.getParameter("ID");
	String Name = request.getParameter("Name");
	String Picture = request.getParameter("Picture");
%>

<div class="ProjectHeader_header">
	<div>
		<a href="main.jsp" class="ProjectHeader_Title">HKNU cafe</a>
	</div>

	<div>
	<div class="ProjectHeader_account_area">
		<div>
			<p class="ProjectHeader_profile_name"><%= Name %><p>
		</div>
		<div>
			<img src=<%= Picture %>
				 alt=<%= ID %>
				 class="ProjectHeader_profile_img"
				 onclick="toggle_menu()"
				 onerror="this.onerror=null; this.src='img/profile.png';">
		</div>
		
	</div>
    </div>
</div>

<ul id="Usermenu" class="ProjectHeader_user_menu">
    <li><a href="AccountInfo.jsp?userID=<%= ID %>">내 정보</a></li>
<!--     <li><a href="#">내 글</a></li> -->
    <li><a href="writePost.jsp">글 쓰기</a></li>
    <li><a href="logout.jsp">로그아웃</a></li>
</ul>

<script>
function toggle_menu() {
    let user_menu = document.getElementById('Usermenu');
    user_menu.classList.toggle('active');
}
</script>