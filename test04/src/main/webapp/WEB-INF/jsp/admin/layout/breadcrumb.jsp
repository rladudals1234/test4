<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!-- Breadcrumb Start -->
<!-- <div x-data="{ pageName: `Alerts`}">
<div class="flex flex-wrap items-center justify-between gap-3 pb-6">
  <h2 class="text-xl font-semibold text-gray-800 dark:text-white/90" x-text="pageName"></h2>
  <nav>
    <ol class="flex items-center gap-1.5">
      <li>
        <a
          class="inline-flex items-center gap-1.5 text-sm text-gray-500 dark:text-gray-400"
          href="/admin/tail/index.do"
        >
          Home
          <svg
            class="stroke-current"
            width="17"
            height="16"
            viewBox="0 0 17 16"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M6.0765 12.667L10.2432 8.50033L6.0765 4.33366"
              stroke=""
              stroke-width="1.2"
              stroke-linecap="round"
              stroke-linejoin="round"
            />
          </svg>
        </a>
      </li>
      <li
        class="text-sm text-gray-800 dark:text-white/90"
        x-text="pageName"
      ></li>
    </ol>
  </nav>
</div>
</div> -->
<!-- Breadcrumb End -->

<!-- Breadcrumb Start -->
<div>
  <div class="flex flex-wrap items-center justify-between gap-3 pb-6">
    <h2 id="breadcrumbTitle" class="text-xl font-semibold text-gray-800 dark:text-white/90"></h2>
    <nav>
      <ol class="flex items-center gap-1.5" id="breadcrumbId">
      </ol>
    </nav>
  </div>
</div>

<script>
$(function () {
    const currentPath = window.location.pathname;
    $.ajax({
        url: '/admin/menu/ajaxGetMenu.do',
        type: 'GET',
        dataType: 'json',
        success: function (data) {
            if (!data.success) return;
            const menus = data.menu;
            let currentMenu = null;
            let parentMenu = null;
            // 현재 메뉴 찾기
            for (let i = 0; i < menus.length; i++) {
                if (menus[i].url && currentPath.includes(menus[i].url)) {
                    currentMenu = menus[i];
                    break;
                }
            }
            if (!currentMenu) return;
            // 상위 메뉴 찾기 (있을 경우만)
            if (currentMenu.upperMenuId) {
                for (let i = 0; i < menus.length; i++) {
                    if (menus[i].menuId === currentMenu.upperMenuId) {
                        parentMenu = menus[i];
                        break;
                    }
                }
            }
            // breadcrumb 구성
            let breadcrumbHtml='';
            if(currentMenu.url !== '/') {	            
            	breadcrumbHtml += '<li><a class="inline-flex items-center gap-1.5 text-sm text-gray-500 dark:text-gray-400" href="/">Home<svg class="stroke-current" width="17" height="16" viewBox="0 0 17 16" fill="none" xmlns="http://www.w3.org/2000/svg">'
	            +'<path d="M6.0765 12.667L10.2432 8.50033L6.0765 4.33366" stroke="" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>';
            }else{
            	breadcrumbHtml += '<li><a class="inline-flex items-center gap-1.5 text-sm text-gray-500 dark:text-gray-400" href="/">Home</a></li>';
            }
            if (parentMenu) {
            	breadcrumbHtml += '<a class="inline-flex items-center gap-1.5 text-sm text-gray-500 dark:text-gray-400" href="'+ (parentMenu.url || '#') +'">'
                + parentMenu.menuNm +'<svg class="stroke-current" width="17" height="16" viewBox="0 0 17 16" fill="none" xmlns="http://www.w3.org/2000/svg">'
		            + '<path d="M6.0765 12.667L10.2432 8.50033L6.0765 4.33366" stroke="" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round"/></svg>'
		        + '</a>' + '<a class="inline-flex items-center gap-1.5 text-sm text-gray-500 dark:text-gray-400">' + currentMenu.menuNm + '</a>';
            } else {
            	breadcrumbHtml += currentMenu.menuNm;
            }
            // 화면에 출력
            $('#breadcrumbTitle').text(currentMenu.menuNm);
            $('#breadcrumbId').html(breadcrumbHtml);
        },
        error: function (e) {
            console.log("breadcrumb ajax 에러", e);
        }
    });

});
</script>
<!-- Breadcrumb End -->