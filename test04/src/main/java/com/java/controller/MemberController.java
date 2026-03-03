package com.java.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.java.dto.Member;
import com.java.service.MemberService;

import jakarta.servlet.http.HttpSession;

//@RequiredArgsConstructor		//ioc센터에서 final매핑
@Controller
@RequestMapping("/member")
public class MemberController {
	@Autowired
	MemberService memberService;

	@Autowired
	HttpSession session;

	@PostMapping("/membership")
	public String membership(Member mdto,
			@RequestParam(name="phone1",required=false) String phone1,
			@RequestParam(name="phone2",required=false) String phone2,
			@RequestParam(name="phone3",required=false) String phone3,
			Model model) {
		mdto.setPhone(String.format("%s-%s-%s", phone1, phone2, phone3));
		System.out.println(mdto);
		//db저장 - service전달
		memberService.save(mdto);
		return "redirect:/";
	}
}
