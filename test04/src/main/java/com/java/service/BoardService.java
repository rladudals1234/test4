package com.java.service;

import java.util.List;

import com.java.dto.Board;

public interface BoardService {
	public Board findById(Board mdto);
	
	public Board save(Board mdto);

	public List<Board> findAll();

	public void deleteById(Board mdto);

	public Board update(Board mdto);

	public Board findById(Long bno);

	public Board reply(Board bdto);
	
	public Board findByPre(Long bno);
	
	public Board findByNext(Long bno);
}
