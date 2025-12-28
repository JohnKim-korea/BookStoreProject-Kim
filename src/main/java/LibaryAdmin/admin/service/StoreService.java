package LibaryAdmin.admin.service;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import LibaryAdmin.admin.depository.AdminLogMapper;
import LibaryAdmin.admin.depository.StoreMapper;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.PurChaseVO;

@Service
public class StoreService {
	
	@Autowired
	StoreMapper storeMapper;
	
	@Autowired
	AdminLogMapper adminUserLogMapper;
	
	String filePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator+"BooksImg"+File.separator;
	
	String inquirePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator+"InquireIMG"+File.separator;
	
	public int totalCountByBooks(BaseSearchVO vo) {
		return storeMapper.totalCountByBooks(vo);
	}
	
	public List<BooksVO> getBooksList(BaseSearchVO vo){
		return storeMapper.getBooksList(vo);
	}
	
	
	@Transactional
	public int deleteByReadyBooks(String[] ids,AdminUserVO adminVO) throws Exception{
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		try {
			for (String id : ids) {
				if(boolPurChase(id)) {
					success = false;
					throw new Exception("구매접수가 아직 처리가 되지않았습니다.");
				} // 책 구매내역 테이블에 아직 있을때
				deleteFileById(id);					
	            cnt += deleteByBooks(id);
	        }
		}catch(Exception ex) {
			success = false; 
			throw new Exception(ex.getMessage());
		}finally {
			logVO.set권한(adminVO.get권한());
			logVO.set이름(adminVO.getName());
			logVO.set위치("도서관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminUserLogMapper.InsertByAdminLog(logVO);
		}
		return cnt;
	}
	
	public boolean boolPurChase(String id) {
		return storeMapper.boolPurChase(id);
	}
	
	public boolean boolPurChaseTwoMore(String id) {
		return storeMapper.boolPurChaseTwoMore(id);
	}
	
	public void deleteFileById(String id) throws IOException { // 이미지 파일 삭제 메서드
	    String preImgName = getImgName(id);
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
	
	@Transactional
	public int deleteByBooks(String id)throws Exception {
		return storeMapper.deleteByBooks(id);
	}
	
	@Transactional
	public int insertByBooks(BooksVO vo, MultipartFile file) throws IOException {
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
	    return storeMapper.insertByBooks(vo);
	}

	@Transactional
	public int updateByBooks(BooksVO vo, MultipartFile file) throws IOException {
				 
		if (boolPurChase(Integer.toString(vo.getBOOK_ID()))) {
		    BooksVO preBookVO = selectOneByBook(Integer.toString(vo.getBOOK_ID()));
		    // 파일 업로드 시도 체크 (기존 이미지가 없으면 허용)
		    if (!file.isEmpty() && StringUtils.isNotBlank(preBookVO.get이미지())) {
		        throw new IOException("구매내역에 물품이 포함되어있으며 새로운 이미지를 업로드할 수 없습니다.");
		    }
		    
		    // 기존 이미지 삭제 시도 체크
		    if (StringUtils.isBlank(vo.get이미지()) && StringUtils.isNotBlank(preBookVO.get이미지())) {
		        throw new IOException("구매내역에 물품이 포함되어있으며 기존 이미지를 삭제할 수 없습니다.");
		    }
		    
		    // 제목 수정 체크
		    if (!vo.getTITLE().equals(preBookVO.getTITLE())) {
		        throw new IOException("구매내역에 물품이 포함되어있으며 제목 수정이 불가능합니다.");
		    }
		    
		    // 시리얼 넘버 수정 체크
		    if (!vo.getISBN().equals(preBookVO.getISBN())) {
		        throw new IOException("구매내역에 물품이 포함되어있으며 시리얼 넘버 수정이 불가능합니다.");
		    }
		}

	   
	    String preImgName = getImgName(String.valueOf(vo.getBOOK_ID()));
	    
	    if (StringUtils.isNotEmpty(preImgName) || !file.isEmpty()) {
	        File directory = new File(filePath);
	        
	        if (!directory.exists()) {
	            directory.mkdirs();
	        }

	        // 이전 파일 삭제
	        File preFile = new File(filePath + preImgName);
	        if ((preFile.exists() && !file.isEmpty() && preFile.isFile() && preImgName != null) || StringUtils.isBlank(vo.get이미지())) {	 //StringUtils.isBlank(vo.get이미지()) 이미지를 지울때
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
	            
	        	if (boolPurChase(Integer.toString(vo.getBOOK_ID()))) {
	        		updatePurChaseImgName(vo); // 기존에 이미지가 없으면 허용함
	        	}
	        }
	    }
	    return storeMapper.updateByBooks(vo);
	}
	
	public BooksVO selectOneByBook(String value) {
		return storeMapper.selectOneByBook(value);
	}
	
	@Transactional
	public int updatePurChaseImgName(BooksVO vo) {
		return storeMapper.updatePurChaseImgName(vo);
	}
	
	public List<String> getGubunList(){
		return storeMapper.getGubunList();
	}
	
	public List<String> getGubun2List(String value){
		return storeMapper.getGubun2List(value);
	}
	
	public List<String> getGubun3List(Map<String,String> map){
		return storeMapper.getGubun3List(map);
	}
	
	public String getImgName(String value) {
		return storeMapper.getImgName(value);
	}
	
	//구매내역 
	public int totalCountByPurChase(BaseSearchVO vo) {
		return storeMapper.totalCountByPurChase(vo);
	}
	
	public List<PurChaseVO> getPurChaseList(BaseSearchVO vo){
		return storeMapper.getPurChaseList(vo);
	}
	
	public PurChaseVO selectOnePurChase(String value) {
		return storeMapper.selectOnePurChase(value);
	}
	
	
	@Transactional
	public int deleteByReadyPurChase(String[] ids,AdminUserVO adminVO) throws Exception{
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		try {
			for (String id : ids) {							
	            cnt += deletePurChase(id);
	        }
		}catch(Exception ex) {
			success = false; 
			throw new Exception(ex.getMessage());
		}finally {
			logVO.set권한(adminVO.get권한());
			logVO.set이름(adminVO.getName());
			logVO.set위치("구매내역 관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminUserLogMapper.InsertByAdminLog(logVO);
		}
		return cnt;
	}
	
	public int deletePurChase(String value) {
		return storeMapper.deletePurChase(value);
	}
	
	@Transactional
	public int updatePurChase(PurChaseVO vo) {
//		if(StringUtils.isNotBlank(vo.getPROBLEM()) && !"P".equals(vo.getRECEIPT()) ) { // 원인을 적어놓고 접수여부가 P가 아닐때 강제로 P로 변환
//			vo.setRECEIPT("P");
//		}
		return storeMapper.updatePurChase(vo);
	}
	
	public List<Map<String,Object>>finishPurChaseList(){
		return storeMapper.finishPurChaseList();
	}
	
	@Transactional
	public int deleteFinishPurChase() {
		return storeMapper.deleteFinishPurChase();
	}
	
	//구매내역 선택다운로드
	public Map<String,Object> selectExcelDownloadPurChase(String id){
		return storeMapper.selectExcelDownloadPurChase(id);
	}
	
	public List<Map<String,Object>> ReadyToSelectOneExcelDownload(String[] ids)throws Exception{
		List<Map<String,Object>> list = new ArrayList<>();
		try {
			for(String id : ids) {
				list.add(selectExcelDownloadPurChase(id));
			}
		} catch (Exception ex) {
			throw new Exception(ex.getMessage());
		}
		return list;
	}
	
	
	// 1:1 문의하기
	public int getTotalAdminCountByInquiry(BaseSearchVO vo) {
		return storeMapper.getTotalAdminCountByInquiry(vo);
	}
	
	public List<InquiryVO> getInquiryAdminList(BaseSearchVO vo){
		return storeMapper.getInquiryAdminList(vo);
	}
	
	
	public InquiryVO getAdminInquiryOne(String value) {
		return storeMapper.getAdminInquiryOne(value);
	}
	
	@Transactional
	public int updateInquiryAnswer(InquiryVO vo) {
		return storeMapper.updateInquiryAnswer(vo);
	}
	
	@Transactional
	public int deleteAdminInquiry(String value) {
		return storeMapper.deleteAdminInquiry(value);
	}
	
	public String getInquireImgName(String id) {
		return storeMapper.getInquireImgName(id);
	}
	
	public void deleteFileByInquiry(String id) throws IOException { // 이미지 파일 삭제 메서드
	    String ImgName = getInquireImgName(id);
	    if (StringUtils.isNotBlank(ImgName)) {
	        File imgFile = new File(inquirePath + ImgName);
	        if (imgFile.exists()) {
	            boolean deleted = imgFile.delete();
	            if (!deleted) {
	                throw new IOException("이미지 파일 삭제 실패: " + imgFile.getAbsolutePath());
	            }
	        }
	    }
	}
	
	
	@Transactional
	public int deleteByReadyInquiry(String[] ids,AdminUserVO adminVO) throws Exception{
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		try {
			for (String id : ids) {
				deleteFileByInquiry(id);
	            cnt += deleteAdminInquiry(id);
	        }
		}catch(Exception ex) {
			success = false; 
			throw new Exception(ex.getMessage());
		}finally {
			logVO.set권한(adminVO.get권한());
			logVO.set이름(adminVO.getName());
			logVO.set위치("1:1문의관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminUserLogMapper.InsertByAdminLog(logVO);
		}
		return cnt;
	}
	
	
 
}
