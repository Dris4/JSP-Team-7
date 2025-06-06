# JSP-Team-7
한경대학교 웹프로그래밍 7조:<br>
이건우(2022810047), 정성수(2022810065)

# 웹 프로그램 흐름도

## 목차
1. 계정 관련 기능<br>
   1.1. 전체<br>
   1.2. 로그인<br>
   1.3. 로그아웃<br>
   1.4. 회원가입<br>
   1.5. 계정수정<br>
   1.6. 회원탈퇴<br>
2. 게시물 관련 기능<br>
   2.1. 전체<br>
   2.2. 게시물 조회<br>
   2.3. 게시물 작성<br>
   2.4. 게시물 수정<br>
   2.5. 게시물 삭제<br>


## 1. 계정 관련 기능

### 1.1. 전체
<img src="https://github.com/user-attachments/assets/12c1e034-951a-4f2c-8c08-4591094f04b5" width="700" height="400"/>


### 1.2. 로그인
![로그인 과정 흐름도](https://github.com/user-attachments/assets/fdf8a430-35e5-4bc5-aebd-9b7de5d66af6)

1. main.jsp에서 login 버튼 클릭하여 login.jsp로 이동
2. login.jsp에서 로그인 폼 작성 후 login 버튼 클릭하여 checkAccount.jsp로 제출
3. checkAccount.jsp에서 로그인 정보 확인 후 로그인 성공여부 결정
    * 아이디가 존재하고 비밀번호가 일치하면 로그인 세션 생성 후 main.jsp로 리다이렉트
    * 아이디가 존재하지 않거나 비밀번호가 불일치하면 login.jsp로 리다이렉트


### 1.3. 로그아웃
![로그아웃 흐름도](https://github.com/user-attachments/assets/0f0ec3f8-d8cb-4d10-9980-707c255e4ca4)

1. main.jsp에서 헤더 내의 프로필 사진을 클릭 후 로그아웃 버튼을 눌러 logout.jsp로 이동
2. logout.jsp에서 로그인 세션을 만료시킨 후 main.jsp로 리다이렉트


### 1.4. 회원가입
![회원가입 흐름도](https://github.com/user-attachments/assets/09dd0fab-e418-4990-ac08-c2ad670c7b06)

1. main.jsp에서 signUp 버튼 클릭하여 signUp.jsp로 이동
2. signUp.jsp에서 회원가입 폼 작성 후 signUp 버튼을 클릭하여 makeAccount.jsp로 제출
3. makeAccount.jsp에서 회원가입 정보 확인 후 회원가입 성공여부 결정
   * 회원가입 폼에서 입력한 아이디와 일치하는 아이디가 존재하지 않으면 DB에 저장 후 main.jsp로 리다이렉트
   * 회원가입 폼에서 입력한 아이디와 일치하는 아이디가 이미 존재하면 makeAccount.jsp로 리다이렉트


### 1.5. 계정수정
![계정수정 흐름도](https://github.com/user-attachments/assets/2b56117a-40e5-49e0-8085-52d31955b8b1)


1. main.jsp에서 헤더 내의 프로필 사진을 클릭 후 내 정보 버튼을 눌러 AccountInfo.jsp로 이동
2. AccountInfo.jsp에서 수정하기 버튼을 눌러 editAccount.jsp로 이동
3. editAccount.jsp에서 계정정보 수정 폼 작성 후 저장 버튼을 눌러 changeAccount.jsp로 제출
4. changeAccount.jsp에서 계정정보 수정 이후 AccountInfo.jsp로 리다이렉트
   * 만약 수정에 실패하면 editAccount.jsp로 리다이렉트


### 1.6. 회원탈퇴
![회원탈퇴 흐름도](https://github.com/user-attachments/assets/2494bbe1-3b2b-4186-a719-e19d13f12e2b)

1. AccountInfo.jsp에서 삭제하기 버튼을 눌러 deleteAccount.jsp로 이동
2. deleteAccount.jsp에서 계정 정보를 삭제하고 로그인 세션을 만료시킨 후 main.jsp로 리다이렉트



## 2. 게시물 관련 기능

### 2.1. 전체
<img src="https://github.com/user-attachments/assets/d25dd0f3-fd80-4424-998a-f875efabcf27" width="700" height="400"/>


### 2.2 게시물 조회
![조회 흐름도](https://github.com/user-attachments/assets/48e36eea-5196-4272-a529-a3bea50c82c5)

1. main.jsp에서 게시물의 제목 클릭하여 webPost.jsp로 이동
2. webPost.jsp에서 get 파라미터인 postID를 받아 DB에서 게시물 내용 가져오기


### 2.3 게시물 작성
![작성 흐름도](https://github.com/user-attachments/assets/642a5dd4-abab-45a2-a800-32aab5b37fa9)

1. 헤더 내의 프로필 사진을 클릭 후 글 쓰기 버튼을 눌러 writePost.jsp로 이동
2. writePost.jsp에서 게시물 폼 작성하고 저장 버튼을 눌러 makePost.jsp로 이동
3. makePost.jsp에서 게시물 정보 확인 후 게시물 작성 성공여부 결정
   * 오류가 발생하지 않으면 DB에 게시물 정보 저장 후 webPost.jsp에 해당 게시물의 get 파라미터 postID를 전송하며 리다이렉드
   * 오류가 발생하면 writePost.jsp로 리다이렉트


### 2.4 게시물 수정
![수정 흐름도](https://github.com/user-attachments/assets/0b1e9fdc-c6a9-4f84-a7d2-4a9070e5c6bd)

1. writePost.jsp에서 수정 버튼 클릭하여 editPost.jsp로 이동
2. editPost.jsp에서 게시물 정보 수정하고 수정 버튼을 눌러 changePost.jsp로 이동
3. changePost.jsp에서 게시물 수정 정보 확인 후 수정 성공여부 결정
   * 오류가 발생하지 않으면 DB 내의 게시물 정보 수정 후 webPost.jsp에 해당 게시물의 get 파라미터 postID를 전송하며 리다이렉드
   * 오류가 발생하면 editPost.jsp로 리다이렉트


### 2.5 게시물 삭제
![삭제 흐름도](https://github.com/user-attachments/assets/bf1adaca-be31-4846-93ef-78885463bfa2)

1. writePost.jsp에서 삭제 버튼 클릭하여 deletePost.jsp로 이동
2. deletePost.jsp에서 게시물 정보를 삭제하고 main.jsp로 리다이렉트
