package LibaryAdmin.admin.depository;

import java.util.List;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.NoticeVO;

public interface NoticeMapper {
	
	public abstract int totalCountByNotice(BaseSearchVO vo);
	
	public abstract List<NoticeVO> getNoticeList(BaseSearchVO vo);
	
	public abstract int insertByNotice(NoticeVO vo);
	
	public abstract int updateByNotice(NoticeVO vo);
	
	public abstract int deleteByNotice(String value);
	
	public abstract NoticeVO selectOnByNotice(String value);
	
	public abstract int updateByMultiMidia(NoticeVO vo);

}
