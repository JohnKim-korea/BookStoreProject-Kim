package LibaryAdmin.admin.depository;

import java.util.List;
import java.util.Map;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.PurChaseVO;

public interface StoreMapper {
	
	public abstract List<BooksVO>getBooksList(BaseSearchVO vo);
	
	public abstract int totalCountByBooks(BaseSearchVO vo);
	
	public abstract int deleteByBooks(String id);
	
	public abstract int insertByBooks(BooksVO vo);
	
	public abstract int updateByBooks(BooksVO vo);
	
	public abstract BooksVO selectOneByBook(String value);
	
	public abstract List<String> getGubunList();
	
	public abstract List<String> getGubun2List(String value);
	
	public abstract List<String> getGubun3List(Map<String,String> map);
	
	public abstract String getImgName(String value);
	
	public abstract boolean boolPurChase(String value);
	
	public abstract boolean boolPurChaseTwoMore(String value);
	
	public abstract int updatePurChaseImgName(BooksVO vo);
	
	// 구매내역
	public abstract int totalCountByPurChase(BaseSearchVO vo);
	
	public abstract List<PurChaseVO> getPurChaseList(BaseSearchVO vo);
	
	public abstract PurChaseVO selectOnePurChase(String value);
	
	public abstract Map<String,Object> selectExcelDownloadPurChase(String value);
	
	public abstract int deletePurChase(String value);
	
	public abstract int updatePurChase(PurChaseVO vo);
	
	public abstract int deleteFinishPurChase();
	
	public abstract List<Map<String,Object>> finishPurChaseList();
	
	//1:1 문의하기
	public abstract int getTotalAdminCountByInquiry(BaseSearchVO vo);
	
	public abstract List<InquiryVO> getInquiryAdminList(BaseSearchVO vo);
	
	public abstract InquiryVO getAdminInquiryOne(String value);
	
	public abstract int updateInquiryAnswer(InquiryVO vo);
	
	public abstract int deleteAdminInquiry(String value);
	
	public abstract String getInquireImgName(String value);
	
	
}
