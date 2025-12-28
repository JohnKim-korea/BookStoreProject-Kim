package LibaryAdmin.admin.depository;

import java.util.List;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.FreeBoardVO;

public interface FreeBoardMapper {
	
		//자유게시판
		public abstract FreeBoardVO selectOnByBoard(String value);
		
		public abstract List<FreeBoardVO> getFreeBoardList(BaseSearchVO vo);
		
		public abstract int deleteByFreeBoard(String value);
		
		public abstract int totalCountByFreeBoard(BaseSearchVO vo);

}
