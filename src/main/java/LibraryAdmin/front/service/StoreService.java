package LibraryAdmin.front.service;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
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
import org.springframework.web.multipart.MultipartFile;

import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.NoticeVO;
import LibaryAdmin.common.model.PurChaseVO;
import LibaryAdmin.front.depository.StoreInterface;

@Service("storeServiceFront")
public class StoreService {
	
	@Autowired
	StoreInterface storeInterface;
	
	String filePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator+"InquireIMG"+File.separator;
	
	
	public int totalCountByFrontNotice(BaseSearchVO vo){
		return storeInterface.totalCountByFrontNotice(vo);
	}
	
	public NoticeVO selectOnByFrontNotice(String value) {
		return storeInterface.selectOnByFrontNotice(value);
	}
	
	public int updateByCountNotice(String id) {
		return storeInterface.updateByCountNotice(id);
	}
	
	public List<NoticeVO> getNoticeFrontList(BaseSearchVO vo){
		return storeInterface.getNoticeFrontList(vo);
	}
	
	public List<BooksVO> getSuggestBooks(){
		return storeInterface.getSuggestBooks();
	}
	
	public List<NoticeVO> getNoticeTop10(){
		return storeInterface.getNoticeTop10();
	}
	
	public List<NoticeVO> getNoticeTop5(){
		return storeInterface.getNoticeTop5();
	}
	
	//구매내역
	public int totalCountByPurChase(PurChaseVO vo) {
		return storeInterface.totalCountByPurChase(vo);
	}
	
	public List<PurChaseVO> getPurChaseList(PurChaseVO vo){
		return storeInterface.getPurChaseList(vo);
	}
	
	public int updateReceipt(String id) {
		return storeInterface.updateReceipt(id);
	}
	
	//암호화
	private String encodeBase64(String data) {
		return Base64.getEncoder().encodeToString(data.getBytes());
	}
	
	//복호화
	private String decodeBase64(String encodedData) {
		byte[] decodedBytes = Base64.getDecoder().decode(encodedData);
		return new String(decodedBytes);
	}

	// 쿠키 조회수 증가 쿠키 로직
	public void countNoticeCookie(HttpServletRequest req, HttpServletResponse resp, String id) {
		Cookie cookies[] = req.getCookies();
		String[] ids = new String[0];
		if (cookies != null) {
			for (Cookie cookie : cookies) {
				if ("noticeCount".equals(cookie.getName())) {
					String decodeValue = decodeBase64(cookie.getValue());
					ids = decodeValue.split(",");
					break;
				}
			}
		}

		boolean checkId = Arrays.asList(ids).contains(id);
		if (!checkId) {
			updateByCountNotice(id);
			List<String> idsList = new ArrayList<>(Arrays.asList(ids));
			idsList.add(id);
			String encodeIds = encodeBase64(String.join(",", idsList));
			Cookie newCookie = new Cookie("noticeCount", encodeIds);
			newCookie.setPath("/");
			newCookie.setMaxAge(24 * 60 * 60);
			newCookie.setHttpOnly(true);
			resp.addCookie(newCookie);
		}
	}
	
	//1:1 문의하기
	public int getTotalCountByInquiry(InquiryVO vo) {
		return storeInterface.getTotalCountByInquiry(vo);
	}
	
	public List<InquiryVO> getInquiryList(InquiryVO vo){
		return storeInterface.getInquiryList(vo);
	}
	
	public InquiryVO getInquiryOne(String value) {
		return storeInterface.getInquiryOne(value);
	}
	
	
	@Transactional
	public int insertInquiry(InquiryVO vo, MultipartFile file) throws IOException {
	    if (!file.isEmpty()) {
	        File directory = new File(filePath); 
	       
	        if (!directory.exists()) {
	            directory.mkdirs();
	        }
	     
	        String newFileName = ChangeFileName(file);
        	vo.setIMGNAME(newFileName);
        	
	        File targetFile = new File(filePath + newFileName);
	        
	        if (targetFile.exists()) {
	            boolean deleted = targetFile.delete();
	            if (!deleted) {
	                throw new IOException("기존 파일 삭제 실패: " + targetFile.getAbsolutePath());
	            }
	        }      
	        byte[] fileBytes = file.getBytes();
	        try (FileOutputStream fos = new FileOutputStream(targetFile)) {
	            fos.write(fileBytes);
	        }
	    }
	    return storeInterface.insertInquiry(vo);
	}
	
	@Transactional
	public int updateInquiry(InquiryVO vo, MultipartFile file) throws IOException {
		  String preImgName = getInquiryImgName(String.valueOf(vo.getID()));  
		    if (StringUtils.isNotEmpty(preImgName) || !file.isEmpty()) {
		        File directory = new File(filePath);
		        
		        if (!directory.exists()) {
		            directory.mkdirs();
		        }

		        // 이전 파일 삭제
		        File preFile = new File(filePath + preImgName);
		        if ((preFile.exists() && !file.isEmpty() && preFile.isFile() && preImgName != null) || StringUtils.isBlank(vo.get이미지())) {// 이미지를 지울때      	
		            boolean deleted = preFile.delete();
		            if (!deleted) {
		                throw new IOException("이전 파일 삭제 실패: " + preFile.getAbsolutePath());
		            }
		        }
		        
		        if (!file.isEmpty()) {
		        	String newFileName = ChangeFileName(file);
		        	vo.setIMGNAME(newFileName);	
		            File targetFile = new File(filePath + newFileName);
		            byte[] fileBytes = file.getBytes();
		            try (FileOutputStream fos = new FileOutputStream(targetFile)) {
		                fos.write(fileBytes);
		            }
		      	
		        }
		    }
		
		return storeInterface.updateInquiry(vo);
	}
	
	public String getInquiryImgName(String value) {
		return storeInterface.getInquiryImgName(value);
	}
	
	
	@Transactional
	public int deleteInquiry(String value) throws Exception {
		try {
			deleteFileById(value);
		} catch (IOException e) {
			throw new Exception(e.getMessage());
		}			
		return storeInterface.deleteInquiry(value);
	}
	
	public void deleteFileById(String id) throws IOException { // 이미지 파일 삭제 메서드
	    String preImgName = getInquiryImgName(id);
	    if (StringUtils.isNotBlank(preImgName)) {
	        File preFile = new File(filePath + preImgName);
	        if (preFile.exists()) {
	            boolean deleted = preFile.delete();
	            if (!deleted) {
	                throw new IOException("이미지 파일 삭제 실패: " + preFile.getAbsolutePath());
	            }
	        }
	    }
	}
	
	public String ChangeFileName (MultipartFile file) { // 이미지파일 변형 메서드
		String originalFileName = file.getOriginalFilename();
		LocalDateTime currentTime = LocalDateTime.now();
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");
		String changeFileName = currentTime.format(formatter) + "_" + originalFileName;
		return changeFileName;

	}
	
}
