package LibaryAdmin.front.depository;

import java.util.List;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.NoticeVO;
import LibaryAdmin.common.model.PurChaseVO;

public interface StoreInterface {
	
	public abstract int totalCountByFrontNotice(BaseSearchVO vo);
	
	public abstract List<NoticeVO> getNoticeFrontList(BaseSearchVO vo);
	
	public abstract NoticeVO selectOnByFrontNotice(String value);
	
	public abstract int updateByCountNotice(String id);
	
	public abstract List<BooksVO> getSuggestBooks();
	
	public abstract List<NoticeVO> getNoticeTop10();
	
	public abstract List<NoticeVO> getNoticeTop5();
	
	// 구매내역 
	public abstract int totalCountByPurChase(PurChaseVO vo);
	
	public abstract List<PurChaseVO> getPurChaseList(PurChaseVO vo);
	
	public abstract int updateReceipt(String id);
	
	//1:1문의하기
	public abstract int getTotalCountByInquiry(InquiryVO vo);
	
	public abstract List<InquiryVO> getInquiryList(InquiryVO vo);
	
	public abstract InquiryVO getInquiryOne(String value);
	
	public abstract int insertInquiry(InquiryVO vo);
	
	public abstract int updateInquiry(InquiryVO vo);
	
	public abstract int deleteInquiry(String value);
	
	public abstract String getInquiryImgName(String value);
	
}
