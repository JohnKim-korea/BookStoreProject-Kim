package LibaryAdmin.admin.depository;

import java.util.List;
import java.util.Map;
import LibaryAdmin.admin.model.BaseSearchVO;

public interface StatMapper {
	
	public abstract int getStoreStatCount();
	
	public abstract List<Map<String,Object>> getStoreStat(BaseSearchVO vo);

}
