package LibaryAdmin.admin.depository;

import java.util.List;
import java.util.Map;

import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;

public interface AccountMapper {
	
	public abstract List<AdminUserVO> getAccountList(BaseSearchVO vo);
	
	public abstract int totalCountByAccount(BaseSearchVO vo);
	
	public abstract int deleteByAccount(String id);
	
	public abstract int insertByAccount(AdminUserVO vo);
	
	public abstract int updateByAccount(AdminUserVO vo);
	
	public abstract int updateByPassword(Map<String,String> map);

}
