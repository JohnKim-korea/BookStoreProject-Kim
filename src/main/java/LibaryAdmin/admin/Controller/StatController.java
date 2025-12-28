package LibaryAdmin.admin.Controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import LibaryAdmin.admin.Config.ExcelDownloadUtils;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;
import LibaryAdmin.admin.service.StatService;
import LibaryAdmin.admin.service.StoreService;

@Controller
@RequestMapping("/admin/stat")
public class StatController {
	
	@Autowired
	StatService statService;
	
	@Autowired
	StoreService storeService;
	
	@Autowired
	AdminLogService adminLogService;
	
	@RequestMapping(value = "/storeStat",method = RequestMethod.GET)
	public String getStoreStat(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		int totalCount = statService.getStoreStatCount();
		List<Map<String,Object>> dataList = statService.getStoreStat(vo);
		
		model.addAttribute("gubunList",storeService.getGubunList());
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
		return "admin.StoreStat";
	}
	
	@RequestMapping(value = "/excelDownload", method = RequestMethod.POST)
	public void statExcelDownload(HttpServletResponse response,@ModelAttribute(value="searchVO")BaseSearchVO vo,
								  @RequestParam(value = "mode",defaultValue="")String mode) {
		AdminLogVO logVO = new AdminLogVO();
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		boolean success = true;
		try {
			String sheetName = mode+"_다운로드(엑셀)";
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
			String fileName = "통계다운로드("+ mode +")_" + LocalDateTime.now().format(formatter) + ".xlsx";
			String[] rowArray = {"자료", "건수"};
				
			List<Map<String,Object>> dataList = statService.getStoreStat(vo);
			ExcelDownloadUtils.downloadExcelForm(response, dataList, rowArray, sheetName, fileName);
		} catch (Exception e) {
			success = false;
			e.printStackTrace();
		}finally {
			logVO.set위치("자료현황");
			logVO.set내용("자료통계");
			logVO.set액션("엑셀다운로드");
			logVO.set이름(adminVO.getName());
			logVO.set권한(adminVO.get권한());
			logVO.set성공여부(success ?"y":"n");
			adminLogService.InsertByAdminLog(logVO);
		}
	}

}
