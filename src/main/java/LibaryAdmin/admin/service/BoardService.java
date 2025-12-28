package LibaryAdmin.admin.service;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.admin.depository.AdminLogMapper;
import LibaryAdmin.admin.depository.FreeBoardMapper;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.FreeBoardVO;

@Service
public class BoardService {
	
	@Autowired
	FreeBoardMapper freeBoardMapper ;
	
	@Autowired
	AdminLogMapper adminUserLogMapper;
	
	String filePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "freeBoardImage" + File.separator;
	
	
	public FreeBoardVO selectOnByBoard(String value) {
		return freeBoardMapper.selectOnByBoard(value);
	}
	
	
	public int totalCountByFreeBoard(BaseSearchVO vo){
		return freeBoardMapper.totalCountByFreeBoard(vo);
	}
	
	public List<FreeBoardVO> getFreeBoardList(BaseSearchVO vo){
		List<FreeBoardVO> dataList = freeBoardMapper.getFreeBoardList(vo);
		List<FreeBoardVO> newList = new ArrayList<>();
		for(FreeBoardVO freeBoardVO : dataList) {
			freeBoardVO.setCONTENT(freeBoardVO.getCONTENT().replaceAll("<[^>]*>", ""));
			newList.add(freeBoardVO);
		}
		return newList;
	}
	
	
	@Transactional
	public int deleteByReadyFreeBoard(String[] ids,AdminUserVO adminVO) throws Exception{
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		try {
			for (String id : ids) {
				deleteBoardFile(id); // 자유게시판 이미지 삭제
	            cnt += deleteByFreeBoard(id);
	        }
		}catch(Exception ex) {
			success = false; 
			throw new Exception(ex.getMessage());
		}finally {
			logVO.set권한(adminVO.get권한());
			logVO.set이름(adminVO.getName());
			logVO.set위치("자유게시판 관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminUserLogMapper.InsertByAdminLog(logVO);
		}
		return cnt;
	}
	
	@Transactional
	public int deleteByFreeBoard(String id) {
		return freeBoardMapper.deleteByFreeBoard(id);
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
	

}
