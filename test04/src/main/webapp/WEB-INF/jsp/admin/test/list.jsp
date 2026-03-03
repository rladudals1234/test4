<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>사용자 목록 조회</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; padding-top: 50px; }
        .container-box { max-width: 900px; margin: auto; }
    </style>
	<link rel="stylesheet" href="<c:url value='/css/tui-time-picker.css'/>" />
	<link rel="stylesheet" href="<c:url value='/css/tui-date-picker.css'/>" />
	<link rel="stylesheet" href="<c:url value='/css/tui-grid.css'/>" />
	<link rel="stylesheet" href="<c:url value='/css/tui-pagination.css'/>" />
	<script src="<c:url value='/js/jquery.min.js'/>"></script>
	<script src="<c:url value='/js/tui-time-picker.js'/>"></script>
	<script src="<c:url value='/js/tui-date-picker.js'/>"></script>
	<script src="<c:url value='/js/tui-pagination.js'/>"></script>
	<script src="<c:url value='/js/tui-grid.js'/>"></script>
</head>
<body>
<script>
//Ajax로 데이터 가져오기
/*var gridData;
$.ajax({
    url: '/admin/user/ajaxList.do',
    type: 'get',
    dataType: 'json',
    success: function(data) {
    	gridData=data.list; // TOAST UI Grid에 데이터 적용
    },
    error: function(xhr, status, error) {
        console.error('데이터 로딩 실패', error);
    }
});*/
$(document).ready(function() {
	var gridData = {
		api: {
			readData: { url: '/admin/user/ajaxList.do', method: 'GET' },
			modifyData: { url: '/admin/user/ajaxModify.do', method: 'POST', contentType: 'application/json'},
		}
	};
	const grid = new tui.Grid({
		el: document.getElementById('grid'),
		data: gridData,
		scrollX: true,
		scrollY: true,
		//width: 850,
		//bodyHeight: 400,
		rowHeaders: ['checkbox','rowNum'],
		//rowHeaders: ['checkbox'],
		pageOptions: {
			page:1,
	        perPage: 10
		},
		columnOptions: {
			resizable: true
		},
		columns: [
			/*{
				header: '번호',
				name: 'num',
				width:50,
			},*/
	        { 
	        	header: '사용자 ID',
	        	name: 'userId',
	        	editor: 'text',
	        	sortable: true
	        },
	        { 
	        	header: '이름', 
	        	name: 'name',
	        	editor: 'text',
	        	sortable: true
	        },
	        { 
	        	header: '전화번호', 
	        	name: 'phone',
	        	editor: 'text',
	        	width:100,
	        	sortable: true
	        },
	        {
	        	header: '이메일',
	        	name: 'email',
	        	editor: 'text',
	        	//sortable: true
	        },
	        { 
	            header: '상태',
	            name: 'status',
	            editor: {
	                type: 'select',
	                options: {
	                    listItems: [
	                        { text: '활성', value: 'active' },
	                        { text: '비활성', value: 'inactive' },
	                        { text: '대기', value: 'pending' }
	                    ]
	                }
	            },
	            formatter: 'listItemText'
	        },
	        {
	        	header: '등록일',
	        	name: 'regDt',
				editor: {
					type: 'datePicker',
					options: {
						format: 'yyyy-MM-dd HH:mm',
						timepicker: true
						/*layoutType: 'tab',
		                inputType: 'spinbox'*/
					}
				},
	        	sortable: true
	        },
	        {
	        	name: 'origin',
	        	hidden: true
	        }
	    ]
	});
	
	// 행 추가
	$('#btnAdd').on('click', function() {
	    grid.appendRow({
	        userId: '',
	        name: '',
	        phone: '010-1111-1111',
	        email: '',
	        regDt: '',
	        origin: '0'
	    });
	});

	// 선택된 행 삭제 (체크박스 사용 안함)
	$('#btnDel').on('click', function() {
	    const rowKey = grid.getFocusedCell()?.rowKey;

	    if (rowKey == null) {
	        return;
	    }

	    grid.removeRow(rowKey);
	});
	
	// 체크된 행 삭제
	/*$('#btnDel').on('click', function() {
	    const checkedRows = grid.getCheckedRows();

	    checkedRows.forEach(row => {
	        grid.removeRow(row.rowKey);
	    });
	});*/
	
	//selectbox 페이지 최대 개수 변경
	$('#perPageSelect').on('change', function() {
	    const perPage = $(this).val();
	    grid.setPerPage(parseInt(perPage));

	    grid.readData(1, {
	        searchType: $('#searchType').val(),
	        search: $('#search').val()
	    }, true);
	});

	// 서버로 저장 (추가/수정/삭제 한번에 전송)
	$('#btnSave').on('click', function() {
	    grid.request('modifyData');
	    grid.reload();
	});
	
	// 체크된 행 서버로 삭제
	$('#btnDelete').on('click', function() {
	    const checkedRows = grid.getCheckedRows();

	    if (checkedRows.length === 0) {
	        alert('삭제할 행을 체크하세요.');
	        return;
	    }

	 	// Original이 true인 행만 삭제 대상
	    const deleteList = checkedRows
	        .filter(row => row.origin === '1')  // 서버 삭제 가능 여부
	        .map(row => ({ userId: row.userId }));

	    if (deleteList.length === 0) {
	        alert('서버에서 삭제 가능한 원본 데이터만 선택하세요.');
	        return;
	    }
	
	    if(confirm(deleteList.length +"건의 데이터를 삭제하시겠습니까?")){
		    $.ajax({
		        url: '/admin/user/ajaxDelete.do',
		        type: 'POST',
		        contentType: 'application/json',
		        data: JSON.stringify({
		            deletedRows: deleteList
		        }),
		        success: function(data) {
		        	if (data.success) {
	                    alert(data.resultCnt +'건의 데이터가 삭제되었습니다.');
	                    grid.readData(1);
	                } else {
	                	alert(data.message);
	                }
		        },
		        error: function(xhr, status, error) {
		            alert(error.message);
		        }
		    });
	    }
	});
});
</script>
<div class="container container-box">
    <div class="card shadow-sm">
        <div class="card-body p-4">
            <h2 class="text-center mb-4">사용자 관리 테이블</h2>

            <!-- 검색 영역 -->
            <form action="/admin/user/list.do" method="get" class="row g-2 justify-content-end mb-3">
				<div class="col-auto">
			        <!-- 검색 조건 선택 -->
			        <select class="form-select" id="searchType" name="searchType">
			            <option value="0" ${param.searchType == '0' ? 'selected' : ''}>사용자ID</option>
			            <option value="1" ${param.searchType == '1' ? 'selected' : ''}>이름</option>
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
                            <th>사용자 ID</th>
                            <th>이름</th>
                            <th>가입일</th>
                            <th>관리</th>
                        </tr>
                    </thead>
                    <tbody>
						<c:forEach var="item" items="${list}" varStatus="status">
                        <tr>
                            <td>${status.count}</td>
                            <td><strong>${item.userId}</strong></td>
                            <td><strong>${item.name}</strong></td>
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
                <small><a href="/admin/login.do" class="text-decoration-none">로그인 화면으로 돌아가기</a></small>
            </div>
        </div>
    </div>
</div>
<div class="container container-box">
    <div class="card shadow-sm">
        <div class="card-body p-4">
			<div class="table-responsive">
				<div class="d-flex justify-content-between mb-2">
				<div class="mb-2">
				    <button id="btnAdd" class="btn btn-success btn-sm">행 추가</button>
				    <button id="btnDel" class="btn btn-danger btn-sm">행 삭제</button>
				</div>
				<div class="mb-2">
					<select id="perPageSelect" class="form-select form-select-sm" style="width:80px;">
					    <option value="10" selected>10</option>
					    <option value="20">20</option>
					    <option value="50">50</option>
					    <option value="100">100</option>
					</select>
				</div>
				</div>
				<div id="grid"></div>
				<div class="d-flex justify-content-center mt-2 mb-2">
					<button id="btnSave" class="btn btn-primary btn-sm me-2">저장</button>
					<button id="btnDelete" class="btn btn-danger btn-sm">삭제</button>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>