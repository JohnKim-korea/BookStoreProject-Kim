package LibaryAdmin.admin.Controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import LibaryAdmin.admin.Config.ExcelDownloadUtils;
import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;

@Controller
@RequestMapping("/admin")
public class AdminLogController {

	@Autowired
	AdminLogService adminLogService;
	
	@RequestMapping(value="/store/logList",method = RequestMethod.GET)
	public String LogList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		
		List<AdminLogVO> dataList = adminLogService.getAdminLogList(vo);
		int totalCount = adminLogService.totalCountByAdminLog(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
			   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
			   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "") +
			   (StringUtils.isNotEmpty(vo.getGubun()) ?"&gubun="+ vo.getGubun():"");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
	    
		return "admin.LogList";
	}
	
	@RequestMapping(value="/store/deleteByAdminLog", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByAccount(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += adminLogService.deleteByAdminLogReady(ids, adminUserVO);        
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	@RequestMapping(value = "/store/logExcelDownload", method = RequestMethod.POST)
	public void ExcelDownload(HttpServletResponse response, @RequestParam(value = "ids") String[] ids) {
	    try {    
	    	System.out.println("ids 는 " + ids.toString());
	        String sheetName = "로그_다운로드(선택)";
	        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	        String fileName = "선택다운로드(로그)_" + LocalDateTime.now().format(formatter) + ".xlsx";
	        String[] rowArray = {"일련번호", "이름", "액션", "권한", "위치", "등록일", "내용", "성공여부"};

	        List<Map<String, Object>> dataList = adminLogService.ReadyToSelectOneExcelDownload(ids);
	        ExcelDownloadUtils.downloadExcelForm(response, dataList, rowArray, sheetName, fileName);
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

	
	
}
