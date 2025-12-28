package LibaryAdmin.admin.depository;

import java.util.List;
import java.util.Map;

import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.BaseSearchVO;

public interface AdminLogMapper {
	
	public abstract int InsertByAdminLog(AdminLogVO vo);
	
	public abstract List<AdminLogVO> getByAdminLog(BaseSearchVO vo);
	
	public abstract int DeleteAdminLog();
	
	public abstract List<Map<String, Object>> getAllAdminLogs();
	
	public abstract int totalCountByAdminLog(BaseSearchVO vo);
	
	public abstract List<AdminLogVO> getAdminLogList(BaseSearchVO vo);
	
	public abstract int deleteByAdminLog(String value);
	
	public abstract Map<String,Object> selectOneAdminLog(String value);
	
}
