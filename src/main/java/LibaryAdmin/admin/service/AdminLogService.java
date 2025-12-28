package LibaryAdmin.admin.service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.admin.depository.AdminLogMapper;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;

@Service
public class AdminLogService {
	
	@Autowired
	AdminLogMapper adminUserLogMapper;
	
	@Transactional
	public int InsertByAdminLog(AdminLogVO vo) {
		return adminUserLogMapper.InsertByAdminLog(vo);
	}
	
	public List<AdminLogVO> getByAdminLog(BaseSearchVO vo) {
		return adminUserLogMapper.getByAdminLog(vo);
	}
	
	@Transactional
	public void ALLDeleteAdminLogs(String loaction) {
		AdminLogVO logVO = new AdminLogVO();
		DeleteAdminLog();
		logVO.set액션("전체삭제");
		logVO.set성공여부("y");
		logVO.set위치(loaction);
		logVO.set이름("김민석");
		logVO.set권한("ROLE_시스템관리자");
		logVO.set내용("30일마다");
		InsertByAdminLog(logVO);
	}

	public int DeleteAdminLog() {
		return adminUserLogMapper.DeleteAdminLog();
	}
	
	//엑셀 백업
	public List<Map<String,Object>> getAllAdminLogs(){
		return adminUserLogMapper.getAllAdminLogs();
	}
	
	
	public int totalCountByAdminLog(BaseSearchVO vo) {
		return adminUserLogMapper.totalCountByAdminLog(vo);
	}
	
	public List<AdminLogVO> getAdminLogList(BaseSearchVO vo) {
		return adminUserLogMapper.getAdminLogList(vo);
	}
	
	@Transactional
	public int deleteByAdminLogReady(String[] ids, AdminUserVO vo) throws Exception {
	    int cnt = 0;
	    AdminLogVO logVO = new AdminLogVO();
	    boolean success = true;
	    try {
	        for (String id : ids) {
	            cnt += deleteByAdminLog(id);
	        }            
	    } catch (Exception ex) {
	        success = false; 
	        throw new Exception(ex.getMessage());
	    } finally {
	        logVO.set이름(vo.getName());
	        logVO.set권한(vo.get권한());
	        logVO.set위치("로그관리");
	        logVO.set액션("삭제");
	        logVO.set내용(cnt + "건");
	        logVO.set성공여부(success ? "y" : "n");
	        InsertByAdminLog(logVO);
	    }
	    return cnt;
	}
	
	
	public int deleteByAdminLog(String value) {
		return adminUserLogMapper.deleteByAdminLog(value);
	}
	
	public List<Map<String,Object>> ReadyToSelectOneExcelDownload(String[] ids)throws Exception{
		List<Map<String,Object>> list = new ArrayList<>();
		try {
			for(String id : ids) {
				list.add(selectOneAdminLog(id));
			}
		} catch (Exception ex) {
			throw new Exception(ex.getMessage());
		}
		return list;
	}
	
	public Map<String,Object> selectOneAdminLog(String value) {
		return adminUserLogMapper.selectOneAdminLog(value);
	}
	

}
