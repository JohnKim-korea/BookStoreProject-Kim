package LibraryAdmin.front.service;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Base64;
import java.util.List;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.FreeBoardVO;
import LibaryAdmin.front.depository.FreeBoardInterface;


@Service
public class FreeBoardService {
	
	@Autowired
	FreeBoardInterface boardInterface;
	
	String filePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "freeBoardImage" + File.separator;
	
	public FreeBoardVO selectOnByBoard(String value) {
		return boardInterface.selectOnByBoard(value);
	}
	
	@Transactional
	public int insertByFreeBoard(FreeBoardVO vo) {
		return boardInterface.insertByFreeBoard(vo);
	}
	
	@Transactional
	public int updateByFreeBoard(FreeBoardVO vo) {
		return boardInterface.updateByFreeBoard(vo);
	}
	
	@Transactional
	public int updateByCountFreeBoard(String id) {
		return boardInterface.updateByCountFreeBoard(id);
	}
	
	public int totalCountByFreeBoard(BaseSearchVO vo){
		return boardInterface.totalCountByFreeBoard(vo);
	}
	
	public List<FreeBoardVO> getFreeBoardList(BaseSearchVO vo){
		return boardInterface.getFreeBoardList(vo);
	}
	
	public List<FreeBoardVO> selectTop10Board(){
		return boardInterface.selectTop10Board();
	}
	
	public List<FreeBoardVO> selectTop2Board(){
		List<FreeBoardVO> selectTop2Board = boardInterface.selectTop2Board();
		List<FreeBoardVO> newList = new ArrayList<>();
		for(FreeBoardVO vo: selectTop2Board) {
			vo.setCONTENT(vo.getCONTENT().replaceAll("<[^>]*>", ""));
			newList.add(vo);
		}
		return newList;
	}
	
	@Transactional
	public int deleteByFreeBoard(String id) throws IOException {
		deleteBoardFile(id);
		return boardInterface.deleteByFreeBoard(id);
	}
	
	public void deleteBoardFile(String id) throws IOException {
		FreeBoardVO freeBoardVO = selectOnByBoard(id);
	    if (StringUtils.isNotBlank(freeBoardVO.get멀티미디어())) {
	        String fileArray[] = freeBoardVO.get멀티미디어().split(",");
	        for (String fileName : fileArray) {
	            File preFile = new File(filePath, fileName.trim()); 
	            if (preFile.exists()) {
	                boolean deleted = preFile.delete();
	                if (!deleted) {
	                    throw new IOException("자유게시판 이미지 파일 삭제 실패: " + preFile.getAbsolutePath());
	                }
	            }
	        }	        
	    }	
	}
	
	  // Base64 암호화
    private String encodeBase64(String data) {
        return Base64.getEncoder().encodeToString(data.getBytes());
    }

    // Base64 복호화
    private String decodeBase64(String encodedData) {
        byte[] decodedBytes = Base64.getDecoder().decode(encodedData);
        return new String(decodedBytes);
    }

    // 쿠키 조회수 증가 쿠키 로직
    public void countBoardCookie(HttpServletRequest req, HttpServletResponse resp, String id) {
        Cookie cookies[] = req.getCookies();
        String[] ids = new String[0];
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("freeBoardCount".equals(cookie.getName())) {
                    String decodeValue = decodeBase64(cookie.getValue());
                    ids = decodeValue.split(",");
                    break;
                }
            }
        }

        boolean checkId = Arrays.asList(ids).contains(id);
        if (!checkId) {
             updateByCountFreeBoard(id);
             List<String> idsList = new ArrayList<>(Arrays.asList(ids));
             idsList.add(id);
             String encodeIds = encodeBase64(String.join(",", idsList));
             Cookie newCookie = new Cookie("freeBoardCount", encodeIds);
             newCookie.setPath("/");
            newCookie.setMaxAge(24 * 60 * 60);
            newCookie.setHttpOnly(true);
            resp.addCookie(newCookie);
        }
    }
	
	
	// 마이페이지
	public int totalCountByMyPageFreeBoard(FreeBoardVO vo){
		return boardInterface.totalCountByMyPageFreeBoard(vo);
	}
	
	public List<FreeBoardVO> getMyPageFreeBoardList(FreeBoardVO vo){
		return boardInterface.getMyPageFreeBoardList(vo);
	}

}
