package LibaryAdmin.front.depository;

import java.util.List;
import java.util.Map;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.PurChaseVO;

public interface BookInterface {
	
	public abstract List<BooksVO> getFrontBookList(BaseSearchVO vo);
	
	public abstract int totalCountByFrontBooks(BaseSearchVO vo);
	
	public abstract BooksVO selectOneByBook(String value);
	
	public abstract List<String> getFrontGubunList();
	public abstract List<String> getFrontGubun2List(BaseSearchVO vo);
	public abstract List<String> getFrontGubun3List(BaseSearchVO vo);
	
	public abstract int insertPurChase(PurChaseVO vo);
	public abstract int updateBookSize(Map<String,Object> map);
	public abstract boolean boolPurChase(String id);
	
	public abstract PurChaseVO selectOneByPurChase(String id);
	public abstract int updatePurChaseRefund(String id);
	public abstract int updateRefundBook(String id);

}
