<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>로그인</title>
    <!-- Bootstrap 5 CDN -->
    <link href="../css/bootstrap.min.css" rel="stylesheet">
    <!-- <link href="../css/style.css" rel="stylesheet"> -->
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; height: 100vh; }
        .login-form { width: 100%; max-width: 400px; padding: 15px; margin: auto; }
    </style>
    <script src="<c:url value='/js/jquery.min.js'/>"></script>
    <%-- <script src="<c:url value='/js/bundle.js'/>"></script> --%>
</head>
<body>
<script>
function loginProcess(e) {
    e.preventDefault(); // 기본 submit 막기

    $.ajax({
        url: "/admin/loginProcess.do",
        type: "POST",
        data: $("#frm").serialize(),
        success: function(data) {
        	console.log("서버 응답 데이터:", data);
        	if (data.success) {
                //alert("로그인 진행됩니다.");
                location.href = "/";
            }else{
            	alert(data.message);		//실패에러 메시지
            }
        },
        error: function(xhr, status, error) {
            alert(error.message);
        }
    });
};
</script>
<div class="login-form">
    <div class="card shadow-sm">
        <div class="card-body p-5">
            <h2 class="text-center mb-4">로그인</h2>
            <form action="/loginProcess.do" method="post" id="frm" name="frm">
                <div class="mb-3">
                    <label for="userId" class="form-label">아이디</label>
                    <input type="text" class="form-control" id="userId" name="userId" placeholder="ID를 입력하세요" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">비밀번호</label>
                    <input type="password" class="form-control" id="pw" name="pw" placeholder="Password를 입력하세요" required onkeypress="if(event.keyCode==13) {loginProcess(event); return false;}">
                </div>
                <div class="mb-3 form-check">
                    <input type="checkbox" class="form-check-input" id="rememberMe">
                    <label class="form-check-label" for="rememberMe">아이디 기억하기</label>
                </div>
                <!-- <button type="submit" class="btn btn-primary w-100">로그인</button> -->
                <button type="button" class="btn btn-primary w-100" onclick="loginProcess(event)">로그인</button>
            </form>

            <div class="mt-3 text-center">
                <small>계정이 없으신가요? <a href="/admin/user/join.do">회원가입</a></small>
            </div>
        </div>
    </div>
</div>
</body>
</html>