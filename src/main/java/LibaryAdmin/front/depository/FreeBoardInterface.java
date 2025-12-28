package LibaryAdmin.front.depository;

import java.util.List;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.FreeBoardVO;


public interface FreeBoardInterface {
	
	public abstract FreeBoardVO selectOnByBoard(String value);
	
	public abstract int insertByFreeBoard(FreeBoardVO vo);
	
	public abstract int updateByFreeBoard(FreeBoardVO vo);
	
	public abstract int deleteByFreeBoard(String value);
	
	public abstract int totalCountByFreeBoard(BaseSearchVO vo);
	
	public abstract int updateByCountFreeBoard(String id);
	
	public abstract List<FreeBoardVO> getFreeBoardList(BaseSearchVO vo);
	
	public abstract List<FreeBoardVO> selectTop2Board();
	
	public abstract List<FreeBoardVO> selectTop10Board();
	
	// 마이페이지
	
	public abstract int totalCountByMyPageFreeBoard(FreeBoardVO vo);
	
	public abstract List<FreeBoardVO> getMyPageFreeBoardList(FreeBoardVO vo);

}
