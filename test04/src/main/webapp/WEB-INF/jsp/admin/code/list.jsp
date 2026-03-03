<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="<c:url value='/css/tui-time-picker.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/tui-date-picker.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/tui-grid.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/tui-pagination.css'/>" />
<script src="<c:url value='/js/tui-time-picker.js'/>"></script>
<script src="<c:url value='/js/tui-date-picker.js'/>"></script>
<script src="<c:url value='/js/tui-pagination.js'/>"></script>
<script src="<c:url value='/js/tui-grid.js'/>"></script>
<script src="<c:url value='/js/gridutils.js'/>"></script><!-- 공통기능은 클래스 형태로 축약 -->
<script>
$(document).ready(function() {
	var gridDataCodeGrp = {
		api: {
			readData: { url: '/admin/codegrp/ajaxList.do', method: 'GET' },
			modifyData: { url: '/admin/codegrp/ajaxModify.do', method: 'POST', contentType: 'application/json'},
		}
	};
	const codeGrpColumns = [
	    { header: '코드그룹아이디', name: 'codeGrpId', editor: 'text', sortable: true, validation: { required: true } },
	    { header: '코드그룹명', name: 'codeGrpNm', editor: 'text', sortable: true },
	    { header: '코드그룹설명', name: 'codeGrpDesc', editor: 'text'},
	    { header: '등록일', name: 'crDt', sortable: true }, // timestamp -> camelCase
	    { header: '등록자', name: 'crId' },
	    { header: '수정일', name: 'upDt', sortable: true },
	    { header: '수정자', name: 'upId' }
	];
	
	var gridDataCode = {
		api: {
			readData: { url: '/admin/code/ajaxList.do', method: 'GET' },
			modifyData: { url: '/admin/code/ajaxModify.do', method: 'POST', contentType: 'application/json'},
		}
	};
    const codeColumns = [
	    { header: '코드아이디', name: 'codeId', editor: 'text', sortable: true, validation: { required: true } },
	    { header: '코드그룹아이디', name: 'codeGrpId', editor: 'text', sortable: true },
	    { header: '코드명', name: 'codeNm', editor: 'text', sortable: true },
	    { header: '코드값', name: 'codeVal', editor: 'text' },
	    { header: '설명', name: 'codeDesc', editor: 'text', width: 200 },
	    { 
	        header: '사용여부', 
	        name: 'active', 
	        editor: {
	            type: 'select',
	            options: {
	                listItems: codeGet("actGrp")//[{ text: '활성', value: 'a001' }, { text: '비활성', value: 'a002' }]
	            }
	        },
	        formatter: 'listItemText'
	    },
	    { header: '등록일', name: 'crDt', sortable: true },
	    { header: '등록자', name: 'crId' },
	    { header: '수정일', name: 'upDt', sortable: true },
	    { header: '수정자', name: 'upId' }
	];
    
    codeGrpGridOption={
    		data: gridDataCodeGrp,
    		columns: codeGrpColumns,
    }
    
    codeGridOption={
    		data: gridDataCode,
    		columns: codeColumns,
    }

    // 2. 클래스 인스턴스 생성
    const codeGrpGrid = new GridManager('gridCodeGrp', codeGrpGridOption);
    const codeGrid = new GridManager('grid', codeGridOption);
    
    function searchDataCodeGrp(){
    	codeGrpGrid.grid.readData(1, {
	        searchType: $('#searchTypeCodeGrp').val(),
	        search: $('#searchCodeGrp').val()
	    }, true);
	}
  	
	//selectbox 페이지 최대 개수 변경
	$('#perPageSelectCodeGrp').on('change', function() {
	    const perPage = $(this).val();
	    codeGrpGrid.setPerPage(parseInt(perPage));
	    searchDataCodeGrp();
	});
	
	$('#btnSearchCodeGrp').on('click', function() {
		searchDataCodeGrp();
    });
	
	function searchDataCode(){
    	codeGrid.grid.readData(1, {
	        searchType: $('#searchType').val(),
	        search: $('#search').val()
	    }, true);
	}
    
  	//selectbox 페이지 최대 개수 변경
	$('#perPageSelect').on('change', function() {
	    const perPage = $(this).val();
	    codeGrid.grid.setPerPage(parseInt(perPage));
	    searchData();
	});
  	
	$('#btnSearch').on('click', function() {
		searchDataCode();
    });

    // 3. 버튼 이벤트 연결
    $('#btnAddCodeGrp').on('click', () => codeGrpGrid.appendRow({ origin: '0' }));
    $('#btnDelCodeGrp').on('click', () => codeGrpGrid.rowDel());
    $('#btnSaveCodeGrp').on('click', () => codeGrpGrid.save());
    $('#btnDeleteCodeGrp').on('click', () => codeGrpGrid.deleteCheckedRows('/admin/codegrp/ajaxDelete.do', 'codeGrpId'));
	
    $('#btnAdd').on('click', () => codeGrid.appendRow({ origin: '0' }));
    $('#btnDel').on('click', () => codeGrid.rowDel());
    $('#btnSave').on('click', () => codeGrid.save());
    $('#btnDelete').on('click', () => codeGrid.deleteCheckedRows('/admin/code/ajaxDelete.do', ['codeGrpId','codeId']));
});
</script>
<div class="rounded-2xl border border-gray-200 bg-white p-5 lg:p-6 dark:border-gray-800 dark:bg-white/[0.03]">
<!-- 1. 제목 및 검색 영역 (한 줄 배치) -->
<div class="mb-6 flex flex-wrap items-center justify-between gap-4">
    <h3 class="text-xl font-bold text-gray-800 dark:text-white/90">코드그룹관리</h3>
    
    <div class="flex items-center gap-2">
        <!-- 1. Select: 높이를 h-10으로 줄이고 화살표 정렬 개선 -->
        <div class="relative sm:w-36">
            <select id="searchTypeCodeGrp" name="searchTypeCodeGrp" 
                class="h-10 w-full appearance-none rounded-lg border border-gray-300 bg-transparent pl-4 pr-10 text-sm text-gray-800 outline-none transition focus:border-brand-300 focus:ring-4 focus:ring-brand-500/10 dark:border-gray-700 dark:bg-gray-900 dark:text-white/90">
                <option value="0" ${param.searchType == '0' ? 'selected' : ''}>코드그룹아이디</option>
                <option value="1" ${param.searchType == '1' ? 'selected' : ''}>코드그룹명</option>
            </select>
            <!-- 화살표 -->
            <span class="pointer-events-none absolute right-3 top-0 flex h-full items-center text-gray-500 dark:text-gray-400">
                <svg class="stroke-current" width="16" height="10" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
				    <path d="M4.79175 7.396L10.0001 12.6043L15.2084 7.396" stroke="" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
				</svg>
            </span>
        </div>
        <div class="relative">
            <span
              class="pointer-events-none absolute top-1/2 left-4 -translate-y-1/2"
            >
              <svg
                class="fill-gray-500 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M3.04175 9.37363C3.04175 5.87693 5.87711 3.04199 9.37508 3.04199C12.8731 3.04199 15.7084 5.87693 15.7084 9.37363C15.7084 12.8703 12.8731 15.7053 9.37508 15.7053C5.87711 15.7053 3.04175 12.8703 3.04175 9.37363ZM9.37508 1.54199C5.04902 1.54199 1.54175 5.04817 1.54175 9.37363C1.54175 13.6991 5.04902 17.2053 9.37508 17.2053C11.2674 17.2053 13.003 16.5344 14.357 15.4176L17.177 18.238C17.4699 18.5309 17.9448 18.5309 18.2377 18.238C18.5306 17.9451 18.5306 17.4703 18.2377 17.1774L15.418 14.3573C16.5365 13.0033 17.2084 11.2669 17.2084 9.37363C17.2084 5.04817 13.7011 1.54199 9.37508 1.54199Z"
                  fill=""
                />
              </svg>
            </span>
            <input type="text" name="searchCodeGrp" id="searchCodeGrp" placeholder="검색어를 입력하세요."
              class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-10 w-full rounded-lg border border-gray-200 bg-transparent py-2.5 pr-14 pl-12 text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden xl:w-[430px] dark:border-gray-800 dark:bg-gray-900 dark:bg-white/[0.03] dark:text-white/90 dark:placeholder:text-white/30"
            />

            <!-- 조회 버튼: Input 내부 우측 배치 -->
            <!-- <button id="btnSearchCodeGrp" 
		        class="absolute top-1/2 right-2 -translate-y-1/2 rounded-md border border-brand-500 bg-transparent px-3 py-2 text-xs font-semibold text-brand-500 transition-all duration-200 hover:bg-brand-500 hover:text-white active:scale-95">
		        조회
		    </button> -->
          </div>
          <button id="btnSearchCodeGrp"
            class="flex h-10 items-center justify-center rounded-lg border border-brand-500 bg-transparent px-5 text-sm font-semibold text-brand-500 transition-all duration-200 hover:bg-brand-500 hover:text-white active:scale-95 shadow-sm">
            조회
        </button>
    </div>
</div>
<hr class="mb-6 border-gray-100 dark:border-gray-800" />
<div class="mb-3 flex flex-wrap items-center justify-between gap-4 lg:mb-5">
<!-- 왼쪽 버튼 -->
<div class="flex items-center gap-2">
	<button id="btnAddCodeGrp" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-brand-500 shadow-theme-xs hover:bg-brand-600">
		행 추가
	</button>
	<button id="btnDelCodeGrp" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-red-500 shadow-theme-xs hover:bg-red-600">
		행 삭제
	</button>
</div>
<div class="flex items-center gap-3">
     <!-- 서버저장/서버삭제 버튼 -->
     <button id="btnSaveCodeGrp" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-brand-500 shadow-theme-xs hover:bg-brand-600">
     	저장
     </button>
     <button id="btnDeleteCodeGrp" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-red-500 shadow-theme-xs hover:bg-red-600">
     	삭제
     </button>
	
	<!-- 오른쪽: 셀렉트 박스 -->
	<div x-data="{ isOptionSelected: false }" class="relative z-20 bg-transparent w-19">
        <select id="perPageSelectCodeGrp" 
            class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-9 w-full appearance-none rounded-lg border border-gray-300 bg-transparent bg-none px-3 pr-8 text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden dark:border-gray-700 dark:bg-gray-900 dark:text-white/90 dark:placeholder:text-white/30"
            :class="isOptionSelected && 'text-gray-800 dark:text-white/90'" @change="isOptionSelected = true">
           <option value="10" selected>10</option>
           <option value="20">20</option>
           <option value="50">50</option>
           <option value="100">100</option>
        </select>
        <!-- 화살표: h-9 안에서 완벽한 수직 중앙 배치 -->
        <span class="pointer-events-none absolute right-2.5 top-0 flex h-full items-center text-gray-500 dark:text-gray-400">
           <svg class="stroke-current" width="16" height="16" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org">
             <path d="M4.79175 7.396L10.0001 12.6043L15.2084 7.396" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
           </svg>
        </span>
    </div>
</div>
</div>
<div id="gridCodeGrp"></div>
<hr class="mb-6 border-gray-100 dark:border-gray-800" />
<!-- 1. 제목 및 검색 영역 (한 줄 배치) -->
<div class="mb-6 flex flex-wrap items-center justify-between gap-4">
    <h3 class="text-xl font-bold text-gray-800 dark:text-white/90">코드관리</h3>
    
    <div class="flex items-center gap-2">
        <!-- 1. Select: 높이를 h-10으로 줄이고 화살표 정렬 개선(w-32 너비고정) -->
        <div class="relative sm:w-36">
            <select id="searchType" name="searchType" 
                class="h-10 w-full appearance-none rounded-lg border border-gray-300 bg-transparent pl-4 pr-10 text-sm text-gray-800 outline-none transition focus:border-brand-300 focus:ring-4 focus:ring-brand-500/10 dark:border-gray-700 dark:bg-gray-900 dark:text-white/90">
                <option value="0" ${param.searchType == '0' ? 'selected' : ''}>코드아이디</option>
                <option value="1" ${param.searchType == '1' ? 'selected' : ''}>코드명</option>
            </select>
            <!-- 화살표 -->
            <span class="pointer-events-none absolute right-3 top-0 flex h-full items-center text-gray-500 dark:text-gray-400">
                <svg class="stroke-current" width="16" height="10" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
				    <path d="M4.79175 7.396L10.0001 12.6043L15.2084 7.396" stroke="" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
				</svg>
            </span>
        </div>
        <div class="relative">
            <span
              class="pointer-events-none absolute top-1/2 left-4 -translate-y-1/2"
            >
              <svg
                class="fill-gray-500 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M3.04175 9.37363C3.04175 5.87693 5.87711 3.04199 9.37508 3.04199C12.8731 3.04199 15.7084 5.87693 15.7084 9.37363C15.7084 12.8703 12.8731 15.7053 9.37508 15.7053C5.87711 15.7053 3.04175 12.8703 3.04175 9.37363ZM9.37508 1.54199C5.04902 1.54199 1.54175 5.04817 1.54175 9.37363C1.54175 13.6991 5.04902 17.2053 9.37508 17.2053C11.2674 17.2053 13.003 16.5344 14.357 15.4176L17.177 18.238C17.4699 18.5309 17.9448 18.5309 18.2377 18.238C18.5306 17.9451 18.5306 17.4703 18.2377 17.1774L15.418 14.3573C16.5365 13.0033 17.2084 11.2669 17.2084 9.37363C17.2084 5.04817 13.7011 1.54199 9.37508 1.54199Z"
                  fill=""
                />
              </svg>
            </span>
            <input type="text" name="search" id="search" placeholder="검색어를 입력하세요."
              class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-10 w-full rounded-lg border border-gray-200 bg-transparent py-2.5 pr-14 pl-12 text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden xl:w-[430px] dark:border-gray-800 dark:bg-gray-900 dark:bg-white/[0.03] dark:text-white/90 dark:placeholder:text-white/30"
            />

            <!-- 조회 버튼: Input 내부 우측 배치 -->
            <!-- <button id="btnSearch" 
		        class="absolute top-1/2 right-2 -translate-y-1/2 rounded-md border border-brand-500 bg-transparent px-3 py-2 text-xs font-semibold text-brand-500 transition-all duration-200 hover:bg-brand-500 hover:text-white active:scale-95">
		        조회
		    </button> -->
          </div>
          <button id="btnSearch"
            class="flex h-10 items-center justify-center rounded-lg border border-brand-500 bg-transparent px-5 text-sm font-semibold text-brand-500 transition-all duration-200 hover:bg-brand-500 hover:text-white active:scale-95 shadow-sm">
            조회
        </button>
    </div>
</div>
<hr class="mb-6 border-gray-100 dark:border-gray-800" />
<div class="mb-3 flex flex-wrap items-center justify-between gap-4 lg:mb-5">
<!-- 왼쪽 버튼 -->
<div class="flex items-center gap-2">
	<button id="btnAdd" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-brand-500 shadow-theme-xs hover:bg-brand-600">
		행 추가
	</button>
	<button id="btnDel" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-red-500 shadow-theme-xs hover:bg-red-600">
		행 삭제
	</button>
</div>
<div class="flex items-center gap-3">
     <!-- 서버저장/서버삭제 버튼 -->
     <button id="btnSave" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-brand-500 shadow-theme-xs hover:bg-brand-600">
     	저장
     </button>
     <button id="btnDelete" class="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-white transition rounded-lg bg-red-500 shadow-theme-xs hover:bg-red-600">
     	삭제
     </button>
	
	<!-- 오른쪽: 셀렉트 박스 -->
	<div x-data="{ isOptionSelected: false }" class="relative z-20 bg-transparent w-19">
        <select id="perPageSelect" 
            class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-9 w-full appearance-none rounded-lg border border-gray-300 bg-transparent bg-none px-3 pr-8 text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden dark:border-gray-700 dark:bg-gray-900 dark:text-white/90 dark:placeholder:text-white/30"
            :class="isOptionSelected && 'text-gray-800 dark:text-white/90'" @change="isOptionSelected = true">
           <option value="10" selected>10</option>
           <option value="20">20</option>
           <option value="50">50</option>
           <option value="100">100</option>
        </select>
        <!-- 화살표: h-9 안에서 완벽한 수직 중앙 배치 -->
        <span class="pointer-events-none absolute right-2.5 top-0 flex h-full items-center text-gray-500 dark:text-gray-400">
           <svg class="stroke-current" width="16" height="16" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org">
             <path d="M4.79175 7.396L10.0001 12.6043L15.2084 7.396" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
           </svg>
        </span>
    </div>
</div>
</div>
<div id="grid"></div>
</div>