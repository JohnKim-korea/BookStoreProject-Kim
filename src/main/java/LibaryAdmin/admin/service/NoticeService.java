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
import LibaryAdmin.admin.depository.NoticeMapper;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.NoticeVO;

@Service
public class NoticeService {
	
	@Autowired
	NoticeMapper noticeMapper;
	
	@Autowired
	AdminLogMapper adminUserLogMapper;
	
	String filePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "summernote_image" + File.separator;
	
	
	public int totalCountByNotice(BaseSearchVO vo){
		return noticeMapper.totalCountByNotice(vo);
	}
	
	public NoticeVO selectOnByNotice(String value) {
		return noticeMapper.selectOnByNotice(value);
	}
	
	public List<NoticeVO> getNoticeList(BaseSearchVO vo){
		List<NoticeVO> preList = noticeMapper.getNoticeList(vo);
		List<NoticeVO> dataList = new ArrayList<>(); 
		for (NoticeVO noticeVO : preList) {
			noticeVO.setCONTENT(removeHtmlTags(noticeVO.getCONTENT()));
			dataList.add(noticeVO);
		}
		return dataList;
	}
	
	public String removeHtmlTags(String content) {
	    if (content != null && content.contains("<")) {
	        return content.replaceAll("\\<.*?\\>", "");
	    }
	    return content;
	}


	
	@Transactional
	public int insertByNotice(NoticeVO vo) {
		return noticeMapper.insertByNotice(vo);
	}
	
	@Transactional
	public int updateByNotice(NoticeVO vo) {
		return noticeMapper.updateByNotice(vo);
	}
	
	
	@Transactional
	public int deleteByReadyNotice(String[] ids,AdminUserVO adminVO) throws Exception{
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		try {
			for (String id : ids) {
				deleteNoticeFile(id); // 공지사항 이미지 삭제
	            cnt += deleteByNotice(id);
	        }
		}catch(Exception ex) {
			success = false; 
			throw new Exception(ex.getMessage());
		}finally {
			logVO.set권한(adminVO.get권한());
			logVO.set이름(adminVO.getName());
			logVO.set위치("공지사항 관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminUserLogMapper.InsertByAdminLog(logVO);
		}
		return cnt;
	}
	
	public void deleteNoticeFile(String id) throws IOException {
		NoticeVO noticeVO = selectOnByNotice(id);
	    if (StringUtils.isNotBlank(noticeVO.get멀티미디어())) {
	        String fileArray[] = noticeVO.get멀티미디어().split(",");
	        for (String fileName : fileArray) {
	            File preFile = new File(filePath, fileName.trim()); 
	            if (preFile.exists()) {
	                boolean deleted = preFile.delete();
	                if (!deleted) {
	                    throw new IOException("공지사항 이미지 파일 삭제 실패: " + preFile.getAbsolutePath());
	                }
	            }
	        }	        
	    }	
	}

	
	public int deleteByNotice(String value) {
		return noticeMapper.deleteByNotice(value);
	}
	
	@Transactional
	public int updateByMultiMidia(NoticeVO vo) {
		return noticeMapper.updateByMultiMidia(vo);
	}
	

}
