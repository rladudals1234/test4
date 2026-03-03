<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="ko">
<meta http-equiv="content-type" content="text/html;charset=utf-8" />
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0"/>
    <meta http-equiv="X-UA-Compatible" content="ie=edge" />
    <title>관리자페이지</title>
    <!-- admin -->
    <!-- <link rel="icon" href="../favicon.ico">
    <link href="../css/style.css" rel="stylesheet">
    <script src="../js/jquery.min.js"></script> -->
    <link rel="icon" href="<c:url value='/favicon.ico'/>">
    <link href="<c:url value='/css/style.css'/>" rel="stylesheet">
    <script src="<c:url value='/js/jquery.min.js'/>"></script>
</head>
<body x-data="{ page: 'alerts', 'loaded': true, 'darkMode': false, 'stickyMenu': false, 'sidebarToggle': false, 'scrollTop': false, 'isTaskModalModal': false, 'isProfileInfoModal': false, 'isProfileAddressModal': false, 'isModalOpen': false, 'isDetailsModalOpen': false , isDeleteModalOpen: false }"
    x-init="darkMode = JSON.parse(localStorage.getItem('darkMode'));$watch('darkMode', value => localStorage.setItem('darkMode', JSON.stringify(value)))"
    :class="{'dark bg-gray-900': darkMode === true}">
    <!-- ===== Preloader Start ===== -->
    	<!-- 로딩바 -->
	    <div x-show="loaded" x-init="window.addEventListener('DOMContentLoaded', () => {setTimeout(() => loaded = false, 500)})" class="fixed left-0 top-0 z-999999 flex h-screen w-screen items-center justify-center bg-white dark:bg-black">
		  <div class="h-16 w-16 animate-spin rounded-full border-4 border-solid border-brand-500 border-t-transparent"></div>
		</div>
    <!-- ===== Preloader End ===== -->
	<!-- ===== Page Wrapper Start ===== -->
    <div class="flex h-screen overflow-hidden">
    	<!-- 메뉴 -->
		<%@ include file="./layout/sidebar.jsp" %>

      	<!-- ===== Content Area Start ===== -->
      	<div class="relative flex flex-1 flex-col overflow-x-hidden overflow-y-auto">
	        <!-- Small Device Overlay Start -->
	        <div :class="sidebarToggle ? 'block xl:hidden' : 'hidden'" class="fixed z-50 h-screen w-full bg-gray-900/50"></div>
			<!-- Small Device Overlay End -->
			<!-- 헤더 -->
			<%@ include file="./layout/header.jsp" %>
			<!-- ===== Main Content Start ===== -->
	        <main>
	          <div class="mx-auto max-w-(--breakpoint-2xl) p-4 pb-20 md:p-6 md:pb-6">
	          	<!-- breadcrumb -->
	            <%@ include file="./layout/breadcrumb.jsp" %>
	            <!-- 핵심: 컨트롤러에서 전달한 jsp 경로를 여기에 삽입 -->
                <jsp:include page="./${contentPage}.jsp" />
	          </div>
	        </main>
	        <!-- ===== Main Content End ===== -->
		</div>
		<!-- ===== Content Area End ===== -->
	</div>
	<!-- <script src="../js/bundle.js"></script> -->
	<script src="<c:url value='/js/bundle.js'/>"></script>
</body>
</html>