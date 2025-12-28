package LibaryAdmin.admin.Controller;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;
import LibaryAdmin.admin.service.BoardService;
import LibaryAdmin.common.model.FreeBoardVO;

@Controller
@RequestMapping("/admin/store")
public class BoardController {
	
	@Autowired
	BoardService boardService; // 자유게시판
	
	@Autowired
	AdminLogService adminLogService;
	
	
	@RequestMapping(value = "/FreeBoardInfo",method = RequestMethod.GET)
	public String getBoardList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		List<FreeBoardVO> dataList = boardService.getFreeBoardList(vo);
		int totalCount = boardService.totalCountByFreeBoard(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
		
		return "admin.FreeBoardInfo";
	}
	
	
	@RequestMapping(value = "/FreeBoardView",method = RequestMethod.GET)
	public String FreeBoardView(Model model,@RequestParam(value="id")String id) {
		model.addAttribute("item",boardService.selectOnByBoard(id));
		return "admin.FreeBoardView";
	}
	
	@RequestMapping(value="/deleteOneByFreeBoard", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByOneFreeBoard(@RequestParam(value="id")String id) {
	    int cnt = 0; 
	    String message = "";
	    FreeBoardVO freeBoardVO = boardService.selectOnByBoard(id);
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    boolean success = true;
	    try {
	    	boardService.deleteBoardFile(id);
	        cnt += boardService.deleteByFreeBoard(id);  
	        if (cnt > 0) message ="삭제되었습니다.";
	        success = (cnt > 0)? true : false;
	    } catch (Exception ex) {
	    	success = false;
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    } finally {
	    	logVO.set권한(adminUserVO.get권한());
			logVO.set이름(adminUserVO.getName());
			logVO.set위치("자유게시판 관리");
			logVO.set액션("삭제");
			logVO.set내용(freeBoardVO.getTITLE());
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);	
	    }
	    return message;
	}
	
	
	@RequestMapping(value="/deleteByFreeBoard", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByFreeBoard(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += boardService.deleteByReadyFreeBoard(ids,adminUserVO);     
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	
	

}
