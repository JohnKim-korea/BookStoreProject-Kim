package LibaryAdmin.front.depository;

import java.util.List;
import java.util.Map;

public interface StatInterface {
	
	public abstract List<Map<String,String>> getGroupStoreStat();
	
	public abstract int getStoreStatCount();

}
