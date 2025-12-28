package LibraryAdmin.front.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.MemberVO;
import LibaryAdmin.common.model.PurChaseVO;
import LibaryAdmin.front.depository.BookInterface;

@Service
public class BookService {
	
	@Autowired
	BookInterface bookInterface;
	
	public int totalCountByFrontBooks(BaseSearchVO vo) {
		return bookInterface.totalCountByFrontBooks(vo);
	}
	
	public List<BooksVO> getFrontBookList(BaseSearchVO vo){
		return bookInterface.getFrontBookList(vo);
	}
	
	public BooksVO selectOneByBook(String id) {
		return bookInterface.selectOneByBook(id);
	}
	
	public List<String> getFrontGubunList(){
		return bookInterface.getFrontGubunList();
	}
	
	public List<String> getFrontGubun2List(BaseSearchVO vo){
		return bookInterface.getFrontGubun2List(vo);
	}
	
	public List<String> getFrontGubun3List(BaseSearchVO vo){
		return bookInterface.getFrontGubun3List(vo);
	}
	
	@Transactional
	public Map<String,Object> bookPurChase(String id, int size,MemberVO member,String payMethod,String tid) throws Exception {
		int insert = 0;
		int update = 0;
		Map<String,Object> map = new HashMap<>();
		int P_SIZE = size;
		PurChaseVO purChaseVO = new PurChaseVO();
		BooksVO book = selectOneByBook(id);
		if (book == null) {
		   throw new Exception("존재하지 않는 책입니다.");
		}
		
		purChaseVO.setBOOK_ID(id);
		purChaseVO.setP_IMGNAME(book.getIMGNAME());
		purChaseVO.setP_ISBN(book.getISBN());
		purChaseVO.setBOOK_TITLE(book.getTITLE());
		purChaseVO.setP_SIZE(P_SIZE);
		purChaseVO.set이름(member.getNAME());
		purChaseVO.setUSER_ID(member.getUSER_ID());
		purChaseVO.setADDRESS(member.getADDRESS());
		purChaseVO.set총가격(P_SIZE * book.getPRICE());
		purChaseVO.set전화번호(member.get전화번호());
		purChaseVO.set구매방식(payMethod);
		purChaseVO.setTID(tid);
		
		insert = insertPurChase(purChaseVO);
		if(insert <= 0) {
	        throw new Exception("구매내역에 등록중에 오류가 발생했습니다.");
		}
		map.put("id", id);
		map.put("size", size);
		update = updateBookSize(map);
		if(update <= 0) {
	        throw new Exception("책 재고 업데이트 중 오류가 발생했습니다.");
		}
	
		map.put("bsuccess", "해당 도서는 구매내역페이지에서 확인하실수있습니다.");	
		return map;
	}
	
	@Transactional
	public int insertPurChase(PurChaseVO vo) {
		return bookInterface.insertPurChase(vo);
	}
	
	@Transactional
	public int updateBookSize(Map<String,Object> map) {
		return bookInterface.updateBookSize(map);
	}
	
	public boolean boolPurChase(String id) {
		return bookInterface.boolPurChase(id);
	}
	
	public PurChaseVO selectOneByPurChase(String id) {
		return bookInterface.selectOneByPurChase(id);
	}
	
	@Transactional
	public int updatePurChaseRefund(String id) {
		return bookInterface.updatePurChaseRefund(id);
	}
	
	@Transactional
	public int updateRefundBook(String id) {
		return bookInterface.updateRefundBook(id);
	}
	
	/*
	@Transactional
	public Map<String,Object> bookPurChase(String id, String size,MemberVO member) throws Exception {
		int insert = 0;
		int update = 0;
		Map<String,Object> map = new HashMap<>();
		int P_SIZE = Integer.parseInt(size);
		PurChaseVO purChaseVO = new PurChaseVO();
		BooksVO book = selectOneByBook(id);
		if (book == null) {
		   throw new Exception("존재하지 않는 책입니다.");
		}
		if(P_SIZE > book.get수량()) {
			throw new Exception("구매수량이 물량보다 많습니다.");
		}
		purChaseVO.setBOOK_ID(id);
		purChaseVO.setP_IMGNAME(book.getIMGNAME());
		purChaseVO.setP_ISBN(book.getISBN());
		purChaseVO.setBOOK_TITLE(book.getTITLE());
		purChaseVO.setP_SIZE(P_SIZE);
		purChaseVO.set이름(member.getNAME());
		purChaseVO.setUSER_ID(member.getUSER_ID());
		purChaseVO.setADDRESS(member.getADDRESS());
		purChaseVO.set총가격(P_SIZE * book.getPRICE());
		purChaseVO.set전화번호(member.get전화번호());
		
		insert = insertPurChase(purChaseVO);
		if(insert <= 0) {
	        throw new Exception("구매내역에 등록중에 오류가 발생했습니다.");
		}
		map.put("id", id);
		map.put("size", size);
		update = updateBookSize(map);
		if(update <= 0) {
	        throw new Exception("책 재고 업데이트 중 오류가 발생했습니다.");
		}
	
		map.put("success", "구매 접수가 완료되었습니다.\n구매내역 페이지에서 확인하실수 있으시며"
				+ "\n하단의 계좌 정보를 확인하시고, 해당 계좌로 금액을 이체해 주세요.\n입금 확인 후 주문이 처리됩니다.");	
		return map;
	}*/
	

}
