<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script>
/*$(function() {
    $.ajax({
        url: '/admin/menu/ajaxGetMenu.do',
        type: 'GET',
        dataType: 'json',
        success: function(data) {
            if(data.success) {
                const $container = $('#menu-container');
                $container.empty();
				// 부모 요소에 selectedMenu라는 상태 변수를 추가합니다.
                $container.attr('x-data', '{ selectedMenu: null }');
                //$container.attr('x-data', "{ selected: '', sidebarToggle: false }");
                const menus = data.menu;
                //console.log(menus);

                // 1. 상위 메뉴 필터링 (upperMenuId가 없거나 null)
                const topMenus = menus.filter(m => !m.upperMenuId);
                
                topMenus.forEach(topMenu => {
                    const subMenus = menus.filter(m => m.upperMenuId === topMenu.menuId);
                    const hasSub = subMenus.length > 0;
                    const currentPath = window.location.pathname;

                    // 1. 서브메뉴 리스트 생성 (백틱 대신 일반 문자열 결합 사용)
                    let subMenuListHtml = '';
                    let isChildActive = false;
                    if (hasSub) {
                        subMenuListHtml = subMenus.map(sub => {
                            const isActive = sub.url && currentPath.includes(sub.url);
                            if(isActive) isChildActive = true;
                            currentThisMenuNm = sub.menuNm;
                            return '<li>' +
                            '    <a href="' + (sub.url || '#') + '" ' +
                            '       class="menu-dropdown-item group" ' +
                            '       :class="' + (isActive ? '\'menu-dropdown-item-active\'' : '\'menu-dropdown-item-inactive\'') + '">' +
                            '        ' + sub.menuNm + 
                            '    </a>' +
                            '</li>';
                        }).join('');
                    }

                    // 상단 메뉴 활성화 여부 확인
                    const isTopActive = (topMenu.url && currentPath.includes(topMenu.url)) || isChildActive;

                    // 2. 메인 메뉴 생성 (JSP 에러 방지를 위해 + 결합 방식 사용)
                       
                       let menuLi = 
                    	    '<li>' +
                    	    '  <a href="' + (hasSub ? '#' : (topMenu.url || '#')) + '" ' +
                    	    '     @click.prevent="' + (hasSub ? 'selected = (selected === \'' + topMenu.menuNm + '\' ? \'\' : \'' + topMenu.menuNm + '\')' : 'window.location.href=\'' + (topMenu.url || '#') + '\'') + '" ' +
                    	    '     class="menu-item group" ' +
                    	    // [상위 메뉴 활성화 조건 : 현재 선택되었거나 자식 중 활성화된 게 있다면 active]
                    	    '     :class="(selected === \'' + topMenu.menuNm + '\') || ' + isChildActive + ' ? \'menu-item-active\' : \'menu-item-inactive\'">' +
                    	    
                    	    (topMenu.menuIcon || '<svg class="menu-item-icon-inactive" width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M5.5 3.25C4.25736 3.25 3.25 4.25736 3.25 5.5V8.99998C3.25 10.2426 4.25736 11.25 5.5 11.25H9C10.2426 11.25 11.25 10.2426 11.25 8.99998V5.5C11.25 4.25736 10.2426 3.25 9 3.25H5.5Z" fill="currentColor"/></svg>') +
                            '        </div>' +
                    	    '    <span class="menu-item-text" :class="sidebarToggle ? \'xl:hidden\' : \'\'">' +
                    	    '      ' + topMenu.menuNm +
                    	    '    </span>' +

                    	    // 서브메뉴가 있을 때만 화살표 표시
                    	    (hasSub ? 
                    	    '    <svg class="menu-item-arrow" ' +
                    	    '         :class="[(selected === \'' + topMenu.menuNm + '\') ? \'menu-item-arrow-active\' : \'menu-item-arrow-inactive\', sidebarToggle ? \'xl:hidden\' : \'\']" ' +
                    	    '         width="20" height="20" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">' +
                    	    '      <path d="M4.79175 7.39584L10.0001 12.6042L15.2084 7.39585" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>' +
                    	    '    </svg>' : '') +
                    	    '  </a>' +

                    	    // 서브메뉴 리스트 영역
                    	    (hasSub ? 
                    	    '  <div class="translate transform overflow-hidden" ' +
                    	    '       :class="(selected === \'' + topMenu.menuNm + '\') ? \'block\' : \'hidden\'">' +
                    	    '    <ul class="menu-dropdown mt-2 flex flex-col gap-1 pl-9" ' +
                    	    '        :class="sidebarToggle ? \'xl:hidden\' : \'flex\'">' +
                    	           subMenuListHtml +
                    	    '    </ul>' +
                    	    '  </div>' : '') +
                    	    '</li>';
                    
                    $container.append(menuLi);
                });
            }
        },
        error: function(e) { console.log("메뉴 로드 에러", e); }
    });
});*/
$(function() {
    $.ajax({
        url: '/admin/menu/ajaxGetMenu.do',
        type: 'GET',
        dataType: 'json',
        success: function(data) {
            if(data.success) {
                const $container = $('#menu-container').empty();
                const menus = data.menu;
                const currentPath = window.location.pathname;

                // 1. 현재 URL에 맞는 초기 선택값 찾기
                let initialSelected = '';
                const activeItem = menus.find(m => m.url && currentPath.includes(m.url));
                if (activeItem) {
                    initialSelected = activeItem.upperMenuId 
                        ? menus.find(p => p.menuId === activeItem.upperMenuId).menuNm 
                        : activeItem.menuNm;
                }

                // 2. 변수명을 selected로 통일 (sidebarToggle 에러 방지 포함)
                $container.attr('x-data', "{ selected: '" + initialSelected + "' }"); 

                const topMenus = menus.filter(m => !m.upperMenuId);
                
                topMenus.forEach(topMenu => {
                    const subMenus = menus.filter(m => m.upperMenuId === topMenu.menuId);
                    const hasSub = subMenus.length > 0;

                    let subMenuListHtml = '';
                    let isChildActive = false;
                    if (hasSub) {
                        subMenuListHtml = subMenus.map(sub => {
                            const isActive = sub.url && currentPath.includes(sub.url);
                            if(isActive) isChildActive = true;
                            return '<li>' +
                            '    <a href="' + (sub.url || '#') + '" ' +
                            '       class="menu-dropdown-item group" ' +
                            '       :class="' + isActive + ' ? \'menu-dropdown-item-active\' : \'menu-dropdown-item-inactive\'">' +
                            '        ' + sub.menuNm + 
                            '    </a>' +
                            '</li>';
                        }).join('');
                    }

                    // 3. 상위 메뉴 자체의 URL 일치 여부
                    const isTopUrlActive = topMenu.url && currentPath.includes(topMenu.url);
                    
                    // 4. 아이콘에 active 클래스 조건 부여
                    let iconHtml = (topMenu.menuIcon || '<svg width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M5.5 3.25C4.25736 3.25 3.25 4.25736 3.25 5.5V8.99998C3.25 10.2426 4.25736 11.25 5.5 11.25H9C10.2426 11.25 11.25 10.2426 11.25 8.99998V5.5C11.25 4.25736 10.2426 3.25 9 3.25H5.5Z" fill="currentColor"/></svg>');
                    iconHtml = iconHtml.replace('<svg', '<svg :class="(selected === \'' + topMenu.menuNm + '\') || ' + isTopUrlActive + ' || ' + isChildActive + ' ? \'menu-item-icon-active\' : \'menu-item-icon-inactive\'"');

                    let menuLi = 
                        '<li>' +
                        '  <a href="' + (hasSub ? '#' : (topMenu.url || '#')) + '" ' +
                        '     @click.prevent="' + (hasSub ? 'selected = (selected === \'' + topMenu.menuNm + '\' ? \'\' : \'' + topMenu.menuNm + '\')' : 'window.location.href=\'' + (topMenu.url || '#') + '\'') + '" ' +
                        '     class="menu-item group" ' +
                        '     :class="(selected === \'' + topMenu.menuNm + '\') || ' + isTopUrlActive + ' || ' + isChildActive + ' ? \'menu-item-active\' : \'menu-item-inactive\'">' +
                             iconHtml + 
                        '    <span class="menu-item-text" :class="sidebarToggle ? \'xl:hidden\' : \'\'">' +
                        '      ' + topMenu.menuNm +
                        '    </span>' +
                        (hasSub ? 
                        '    <svg class="menu-item-arrow" ' +
                        '         :class="[(selected === \'' + topMenu.menuNm + '\') ? \'menu-item-arrow-active\' : \'menu-item-arrow-inactive\', sidebarToggle ? \'xl:hidden\' : \'\']" ' +
                        '         width="20" height="20" viewBox="0 0 20 20" fill="none">' +
                        '      <path d="M4.79175 7.39584L10.0001 12.6042L15.2084 7.39585" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>' +
                        '    </svg>' : '') +
                        '  </a>' +
                        (hasSub ? 
                        '  <div class="translate transform overflow-hidden" ' +
                        '       :class="(selected === \'' + topMenu.menuNm + '\') ? \'block\' : \'hidden\'">' +
                        '    <ul class="menu-dropdown mt-2 flex flex-col gap-1 pl-9" ' +
                        '        :class="sidebarToggle ? \'xl:hidden\' : \'flex\'">' +
                               subMenuListHtml +
                        '    </ul>' +
                        '  </div>' : '') +
                        '</li>';
                    
                    $container.append(menuLi);
                });
            }
        },
        error: function(e) { console.log("메뉴 로드 에러", e); }
    });
});
</script>
<!-- ===== Sidebar Start ===== -->
<aside :class="sidebarToggle ? 'translate-x-0 xl:w-[90px]' : '-translate-x-full'" class="sidebar fixed top-0 left-0 z-9999 flex h-screen w-[290px] flex-col overflow-y-auto border-r border-gray-200 bg-white px-5 transition-all duration-300 xl:static xl:translate-x-0 dark:border-gray-800 dark:bg-black" @click.outside="sidebarToggle = false">
  <!-- SIDEBAR HEADER -->
  <div
    :class="sidebarToggle ? 'justify-center' : 'justify-between'"
    class="sidebar-header flex items-center gap-2 pt-8 pb-7"
  >
    <a href="/admin/tail/index.do">
      <span class="logo" :class="sidebarToggle ? 'hidden' : ''">
        <img class="dark:hidden" src="../../images/logo/logo.svg" alt="Logo" />
        <img
          class="hidden dark:block"
          src="../../images/logo/logo-dark.svg"
          alt="Logo"
        />
      </span>

      <img
        class="logo-icon"
        :class="sidebarToggle ? 'xl:block' : 'hidden'"
        src="../../images/logo/logo-icon.svg"
        alt="Logo"
      />
    </a>
  </div>
  <!-- SIDEBAR HEADER -->
  <div
    class="no-scrollbar flex flex-col overflow-y-auto duration-300 ease-linear"
  >
    <!-- Sidebar Menu -->
    <nav x-data="{selected: $persist('Dashboard')}">
      <!-- Menu Group -->
      <div>
        <h3 class="mb-4 text-xs leading-[20px] text-gray-400 uppercase">
          <span
            class="menu-group-title"
            :class="sidebarToggle ? 'xl:hidden' : ''"
          >
            MENU
          </span>

          <svg
            :class="sidebarToggle ? 'xl:block hidden' : 'hidden'"
            class="menu-group-icon mx-auto fill-current"
            width="24"
            height="24"
            viewBox="0 0 24 24"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              d="M5.99915 10.2451C6.96564 10.2451 7.74915 11.0286 7.74915 11.9951V12.0051C7.74915 12.9716 6.96564 13.7551 5.99915 13.7551C5.03265 13.7551 4.24915 12.9716 4.24915 12.0051V11.9951C4.24915 11.0286 5.03265 10.2451 5.99915 10.2451ZM17.9991 10.2451C18.9656 10.2451 19.7491 11.0286 19.7491 11.9951V12.0051C19.7491 12.9716 18.9656 13.7551 17.9991 13.7551C17.0326 13.7551 16.2491 12.9716 16.2491 12.0051V11.9951C16.2491 11.0286 17.0326 10.2451 17.9991 10.2451ZM13.7491 11.9951C13.7491 11.0286 12.9656 10.2451 11.9991 10.2451C11.0326 10.2451 10.2491 11.0286 10.2491 11.9951V12.0051C10.2491 12.9716 11.0326 13.7551 11.9991 13.7551C12.9656 13.7551 13.7491 12.9716 13.7491 12.0051V11.9951Z"
              fill="currentColor"
            />
          </svg>
        </h3>

        <ul id="menu-container" class="mb-6 flex flex-col gap-1">
          <!-- Menu Item Dashboard -->
          <li>
            <a
              href="#"
              @click.prevent="selected = (selected === 'Dashboard' ? '':'Dashboard')"
              class="menu-item group"
              :class=" (selected === 'Dashboard') || (page === 'ecommerce' || page === 'analytics' || page === 'marketing' || page === 'crm' || page === 'stocks' || page === 'saas' || page === 'logistics') ? 'menu-item-active' : 'menu-item-inactive'"
            >
              <svg
                :class="(selected === 'Dashboard') || (page === 'ecommerce' || page === 'analytics' || page === 'marketing' || page === 'crm' || page === 'stocks') ? 'menu-item-icon-active'  :'menu-item-icon-inactive'"
                width="24"
                height="24"
                viewBox="0 0 24 24"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M5.5 3.25C4.25736 3.25 3.25 4.25736 3.25 5.5V8.99998C3.25 10.2426 4.25736 11.25 5.5 11.25H9C10.2426 11.25 11.25 10.2426 11.25 8.99998V5.5C11.25 4.25736 10.2426 3.25 9 3.25H5.5ZM4.75 5.5C4.75 5.08579 5.08579 4.75 5.5 4.75H9C9.41421 4.75 9.75 5.08579 9.75 5.5V8.99998C9.75 9.41419 9.41421 9.74998 9 9.74998H5.5C5.08579 9.74998 4.75 9.41419 4.75 8.99998V5.5ZM5.5 12.75C4.25736 12.75 3.25 13.7574 3.25 15V18.5C3.25 19.7426 4.25736 20.75 5.5 20.75H9C10.2426 20.75 11.25 19.7427 11.25 18.5V15C11.25 13.7574 10.2426 12.75 9 12.75H5.5ZM4.75 15C4.75 14.5858 5.08579 14.25 5.5 14.25H9C9.41421 14.25 9.75 14.5858 9.75 15V18.5C9.75 18.9142 9.41421 19.25 9 19.25H5.5C5.08579 19.25 4.75 18.9142 4.75 18.5V15ZM12.75 5.5C12.75 4.25736 13.7574 3.25 15 3.25H18.5C19.7426 3.25 20.75 4.25736 20.75 5.5V8.99998C20.75 10.2426 19.7426 11.25 18.5 11.25H15C13.7574 11.25 12.75 10.2426 12.75 8.99998V5.5ZM15 4.75C14.5858 4.75 14.25 5.08579 14.25 5.5V8.99998C14.25 9.41419 14.5858 9.74998 15 9.74998H18.5C18.9142 9.74998 19.25 9.41419 19.25 8.99998V5.5C19.25 5.08579 18.9142 4.75 18.5 4.75H15ZM15 12.75C13.7574 12.75 12.75 13.7574 12.75 15V18.5C12.75 19.7426 13.7574 20.75 15 20.75H18.5C19.7426 20.75 20.75 19.7427 20.75 18.5V15C20.75 13.7574 19.7426 12.75 18.5 12.75H15ZM14.25 15C14.25 14.5858 14.5858 14.25 15 14.25H18.5C18.9142 14.25 19.25 14.5858 19.25 15V18.5C19.25 18.9142 18.9142 19.25 18.5 19.25H15C14.5858 19.25 14.25 18.9142 14.25 18.5V15Z"
                  fill="currentColor"
                />
              </svg>

              <span
                class="menu-item-text"
                :class="sidebarToggle ? 'xl:hidden' : ''"
              >
                Dashboard
              </span>

              <svg
                class="menu-item-arrow"
                :class="[(selected === 'Dashboard') ? 'menu-item-arrow-active' : 'menu-item-arrow-inactive', sidebarToggle ? 'xl:hidden' : '' ]"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  d="M4.79175 7.39584L10.0001 12.6042L15.2084 7.39585"
                  stroke="currentColor"
                  stroke-width="1.5"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                />
              </svg>
            </a>

            <!-- Dropdown Menu Start -->
            <div
              class="translate transform overflow-hidden"
              :class="(selected === 'Dashboard') ? 'block' :'hidden'"
            >
              <ul
                :class="sidebarToggle ? 'xl:hidden' : 'flex'"
                class="menu-dropdown mt-2 flex flex-col gap-1 pl-9"
              >
                <li>
                  <a
                    href="/admin/tail/index.do"
                    class="menu-dropdown-item group"
                    :class="page === 'ecommerce' ? 'menu-dropdown-item-active' : 'menu-dropdown-item-inactive'"
                  >
                    eCommerce
                  </a>
                </li>
                <li>
                  <a
                    href="/admin/tail/logistics.do"
                    class="menu-dropdown-item group"
                    :class="page === 'logistics' ? 'menu-dropdown-item-active' : 'menu-dropdown-item-inactive'"
                  >
                    Logistics
                    <span class="absolute right-3 flex items-center gap-1">
                      <span
                        class="menu-dropdown-badge"
                        :class="page === 'logistics' ? 'menu-dropdown-badge-active' : 'menu-dropdown-badge-inactive'"
                      >
                        New
                      </span>
                    </span>
                  </a>
                </li>
              </ul>
            </div>
            <!-- Dropdown Menu End -->
          </li>
          <!-- Menu Item Authentication -->
        </ul>
      </div>
    </nav>
    <!-- Sidebar Menu -->
  </div>
</aside>
<!-- ===== Sidebar End ===== -->