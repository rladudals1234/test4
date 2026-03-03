package com.java.utils;

import java.util.Map;

import org.springframework.ui.Model;
import org.springframework.web.servlet.ModelAndView;

public class CustomUtils {
	public static final String ADMIN_MAIN = "admin/main";		//메인화면 이동

    /**
     * 관리자 레이아웃에 콘텐츠 페이지를 담아 반환
     */
    public static String goPage(String contentPath, Model model) {
        model.addAttribute("contentPage", contentPath);
        return ADMIN_MAIN;
    }

	/**
     * 페이징 정보를 생성하여 Map에 담아 반환 (기본값 설정 포함)(공통함수나 extends BaseController같은 곳으로 빼기)
     */
    /*public static void setPagination(Map<String, Object> param, PaginationInfo paginationInfo) {
        // 1. page값이 없으면 기본 1로 세팅
        int page = param.get("page") == null ? 1 : Integer.parseInt(param.get("page").toString());
        // 2. perPage값이 없으면 기본 10으로 세팅
        int perPage = param.get("perPage") == null ? 10 : Integer.parseInt(param.get("perPage").toString());

        paginationInfo.setCurrentPageNo(page);
        paginationInfo.setRecordCountPerPage(perPage);
        paginationInfo.setPageSize(10); // 하단 페이지 번호 노출 개수

        // 3. MyBatis OFFSET 계산을 위한 인덱스 추가
        //param.put("firstIndex", paginationInfo.getFirstRecordIndex());
        //param.put("recordCountPerPage", paginationInfo.getRecordCountPerPage());
        param.put("page", paginationInfo.getFirstRecordIndex()+1);
		param.put("perPage", paginationInfo.getRecordCountPerPage());
    }*/
}
