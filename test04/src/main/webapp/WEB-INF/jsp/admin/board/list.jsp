<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>게시판 목록 조회</title>
    <!-- Bootstrap 5 CDN -->
    <!-- <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"> -->
    <style>
        body { background-color: #f8f9fa; padding-top: 50px; }
        .container-box { max-width: 900px; margin: auto; }
    </style>
</head>
<body>

<div class="container container-box">
    <div class="card shadow-sm">
        <div class="card-body p-4">
            <h2 class="text-center mb-4">게시판 테이블</h2><button onclick="location.href='/admin/logout.do'">로그아웃</button>

            <!-- 검색 영역 -->
            <form action="/" method="get" class="row g-2 justify-content-end mb-3">
				<div class="col-auto">
			        <!-- 검색 조건 선택 -->
			        <select class="form-select" id="searchType" name="searchType">
			            <option value="0" ${param.searchType == '0' ? 'selected' : ''}>제목</option>
			            <option value="1" ${param.searchType == '1' ? 'selected' : ''}>내용</option>
			        </select>
			    </div>
                <div class="col-auto">
                    <input type="text" class="form-control" name="search" id="search" value="${param.search}" placeholder="검색어를 입력하세요.">
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary">검색</button>
                </div>
            </form>

            <!-- 테이블 영역 -->
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center">
                    <thead class="table-light">
                        <tr>
                            <th>번호</th>
                            <th>제목</th>
                            <th>내용</th>
                            <th>등록일</th>
                            <th>관리</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- 실제 데이터는 서버 사이드(JSTL 등)에서 반복문으로 처리 -->
						<c:forEach var="item" items="${list}" varStatus="status">
                        <tr>
                            <td>${status.count}</td>
                            <td><strong>${item.title}</strong></td>
                            <td><strong>${item.content}</strong></td>
                            <td>${item.regDt}</td>
                            <td><button class="btn btn-sm btn-outline-secondary">상세</button></td>
                        </tr>
						</c:forEach>
                    </tbody>
                </table>
            </div>
            
            <!-- 페이징 영역 -->
			<nav aria-label="Page navigation" class="mt-4">
			    <ul class="pagination justify-content-center">
			        
			        <!-- [맨처음] 버튼 -->
			        <li class="page-item ${paginationInfo.currentPageNo <= 1 ? 'disabled' : ''}">
			            <a class="page-link" href="?page=1&searchType=${param.searchType}&search=${param.search}&perPage=${paginationInfo.recordCountPerPage}" aria-label="First">
			                <span aria-hidden="true">&laquo;&laquo;</span>
			            </a>
			        </li>
			
			        <!-- [이전] 버튼 -->
			        <li class="page-item ${paginationInfo.currentPageNo <= 1 ? 'disabled' : ''}">
			            <a class="page-link" href="?page=${paginationInfo.currentPageNo - 1}&searchType=${param.searchType}&search=${param.search}&perPage=${paginationInfo.recordCountPerPage}" aria-label="Previous">
			                <span aria-hidden="true">&laquo;</span>
			            </a>
			        </li>
			
			        <!-- 페이지 번호 반복 -->
			        <c:forEach var="i" begin="${paginationInfo.firstPageNoOnPageList}" end="${paginationInfo.lastPageNoOnPageList}">
			            <li class="page-item ${paginationInfo.currentPageNo == i ? 'active' : ''}">
			                <a class="page-link" href="?page=${i}&searchType=${param.searchType}&search=${param.search}&perPage=${paginationInfo.recordCountPerPage}">${i}</a>
			            </li>
			        </c:forEach>
			
			        <!-- [다음] 버튼 -->
			        <li class="page-item ${paginationInfo.currentPageNo >= paginationInfo.totalPageCount ? 'disabled' : ''}">
			            <a class="page-link" href="?page=${paginationInfo.currentPageNo + 1}&searchType=${param.searchType}&search=${param.search}&perPage=${paginationInfo.recordCountPerPage}" aria-label="Next">
			                <span aria-hidden="true">&raquo;</span>
			            </a>
			        </li>
			
			        <!-- [맨마지막] 버튼 -->
			        <li class="page-item ${paginationInfo.currentPageNo >= paginationInfo.totalPageCount ? 'disabled' : ''}">
			            <a class="page-link" href="?page=${paginationInfo.totalPageCount}&searchType=${param.searchType}&search=${param.search}&perPage=${paginationInfo.recordCountPerPage}" aria-label="Last">
			                <span aria-hidden="true">&raquo;&raquo;</span>
			            </a>
			        </li>
			        
			    </ul>
			</nav>

            <div class="mt-3 text-center">
                <small><a href="/login.do" class="text-decoration-none">로그인 화면으로 돌아가기</a></small>
            </div>
        </div>
    </div>
</div>

</body>
</html>