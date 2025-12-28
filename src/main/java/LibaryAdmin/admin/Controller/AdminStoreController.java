package LibaryAdmin.admin.Controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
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
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import LibaryAdmin.admin.Config.ExcelDownloadUtils;
import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;
import LibaryAdmin.admin.service.StoreService;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.PurChaseVO;

@Controller
@RequestMapping("/admin/store")
public class AdminStoreController {
	
	@Autowired
	StoreService storeService;
	
	@Autowired
	AdminLogService adminLogService;
	
	@RequestMapping(value = "/bookInfo",method = RequestMethod.GET)
	public String getBooksList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		List<BooksVO> dataList = storeService.getBooksList(vo);
		int totalCount = storeService.totalCountByBooks(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun()) ? "&gubun=" + vo.getGubun() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun2()) ? "&gubun2=" + vo.getGubun2() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun3()) ? "&gubun3=" + vo.getGubun3() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun5()) ? "&gubun5=" + vo.getGubun5() : "");
		
		model.addAttribute("gubunList",storeService.getGubunList());
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
		
		return "admin.BookInfo";
	}
	
	@RequestMapping(value = "/bookWrite",method = RequestMethod.GET)
	public String bookAddGet(Model model,@RequestParam(value="mode")String mode,
							 @RequestParam(value="id",defaultValue = "")String id) {
		if(!"".equals(id)) {
			model.addAttribute("bookVO",storeService.selectOneByBook(id));
		}else {
			model.addAttribute("bookVO",new BooksVO());
		}
		model.addAttribute("mode",mode);
		return "admin.BookWrite";
	}
	
	@RequestMapping(value = "/bookWrite",method = RequestMethod.POST)
	public String bookAddPost(@RequestParam("file") MultipartFile file,@ModelAttribute("bookVO")BooksVO bookVO,
							  @RequestParam("mode")String mode,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		try {
			if("new".equals(mode)) {
				bookVO.set추천("n");
				cnt = storeService.insertByBooks(bookVO,file);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"등록하였습니다.":"등록에 실패하였습니다.");
			}else {
				cnt = storeService.updateByBooks(bookVO, file);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
				redirectAttributes.addAttribute("id",bookVO.getBOOK_ID());
				success = (cnt > 0)?true:false;
			}	
		}catch(Exception ex) {	
			if("modify".equals(mode)) {
				redirectAttributes.addAttribute("id",bookVO.getBOOK_ID());
				redirectAttributes.addAttribute("mode",mode);
			}
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
	        success = false;
		}finally {
			redirectAttributes.addAttribute("mode",mode);
			logVO.set이름(adminVO.getName());
			logVO.set권한(adminVO.get권한());
			logVO.set액션("new".equals(mode)?"등록":"수정");
			logVO.set위치("new".equals(mode)?"도서등록":"도서수정");
			logVO.set내용(bookVO.getTITLE()+"을");
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);		
		}
		
		return "redirect:/admin/store/bookWrite";
	}
	
	
	
	
	@RequestMapping(value = "/getGubun2List", method = RequestMethod.GET, produces = "application/json")
	@ResponseBody
	public List<String> getGubun2List(@RequestParam(value="gubun") String gubun){
	    return storeService.getGubun2List(gubun);
	}

	
	@RequestMapping(value = "/getGubun3List",method = RequestMethod.GET, produces = "application/json")
	@ResponseBody
	public List<String> getGubun3List(@RequestParam(value="gubun",required = false) String gubun,
									  @RequestParam(value="gubun2",required = false) String gubun2){
		Map<String,String> map = new HashMap<>();
		map.put("gubun", gubun);
		map.put("gubun2", gubun2);
		List<String> gubun3List = storeService.getGubun3List(map);
		return gubun3List;
	}

	
	@RequestMapping(value="/deleteByBooks", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByBooks(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += storeService.deleteByReadyBooks(ids,adminUserVO);     
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	@RequestMapping(value="/deleteOneByBook", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByOneBook(@RequestParam(value="id")String id) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    boolean success = true;
	    try {
	    	if(storeService.boolPurChase(id)) {
	    		success = false;
	    		throw new Exception("구매접수가 아직 처리가 되지않았습니다.");
	    	}
	    	storeService.deleteFileById(id);
	        cnt += storeService.deleteByBooks(id);  
	        if (cnt > 0) message ="삭제되었습니다.";
	        success = (cnt > 0)? true : false;
	    } catch (Exception ex) {
	    	success = false;
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();
	        System.out.println(message);
	    } finally {  	
	    	logVO.set권한(adminUserVO.get권한());
			logVO.set이름(adminUserVO.getName());
			logVO.set위치("도서관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);	
	    }
	    return message;
	}
	
	
	@RequestMapping(value="/deleteByOnePurChase", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByOnePurChase(@RequestParam(value="id")String id) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    boolean success = true;
	    try {
	        cnt += storeService.deletePurChase(id);  
	        if (cnt > 0) message ="삭제되었습니다.";
	        success = (cnt > 0)? true : false;
	    } catch (Exception ex) {
	    	success = false;
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();
	        System.out.println(message);
	    } finally {  	
	    	logVO.set권한(adminUserVO.get권한());
			logVO.set이름(adminUserVO.getName());
			logVO.set위치("구매내역 관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);	
	    }
	    return message;
	}
	
	
	@RequestMapping(value="/deleteByPurChase", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByPurChase(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += storeService.deleteByReadyPurChase(ids,adminUserVO);     
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	
	@RequestMapping(value = "/getPurChaseList",method = RequestMethod.GET)
	public String getPurChaseList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		List<PurChaseVO> dataList = storeService.getPurChaseList(vo);
		int totalCount = storeService.totalCountByPurChase(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun()) ? "&gubun=" + vo.getGubun() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun2()) ? "&gubun2=" + vo.getGubun2() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun3()) ? "&gubun3=" + vo.getGubun3() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
		
		return "admin.PurChaseList";
	}
	
	@RequestMapping(value = "/purChaseWrite",method = RequestMethod.GET)
	public String updatePurChaseGet(Model model,@RequestParam(value="id",defaultValue = "")String id) {
		model.addAttribute("purChaseVO",storeService.selectOnePurChase(id));
		return "admin.PurChaseWrite";
	}
	
	@RequestMapping(value = "/purChaseWrite",method = RequestMethod.POST)
	public String updatePurChasePost(@ModelAttribute("purChaseVO")PurChaseVO purChaseVO,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		try {
			cnt = storeService.updatePurChase(purChaseVO);
			redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
			redirectAttributes.addAttribute("id",purChaseVO.getP_ID());
			success = (cnt > 0)?true:false;
		}catch(Exception ex) {	
			redirectAttributes.addAttribute("id",purChaseVO.getP_ID());
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
	        success = false;
		}finally {
			logVO.set이름(adminVO.getName());
			logVO.set권한(adminVO.get권한());
			logVO.set액션("수정");
			logVO.set위치("구매내역수정");
			logVO.set내용("구매내역 번호 :" + purChaseVO.getP_ID());
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);		
		}
		
		return "redirect:/admin/store/purChaseWrite";
	}
	
	
	@RequestMapping(value = "/purChaseDownload", method = RequestMethod.POST)
	public void ExcelDownload(HttpServletResponse response, @RequestParam(value = "ids") String[] ids) {
	    try {    
	    	System.out.println("ids 는 " + ids.toString());
	        String sheetName = "구매내역_다운로드(선택)";
	        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	        String fileName = "선택다운로드(로그)_" + LocalDateTime.now().format(formatter) + ".xlsx";
	        String rowArrays[] = {"구매번호","책아이디","책제목","시리얼넘버","사용자아이디","구매날짜","구매갯수","접수여부","문제발생원인",
	        					  "구매자","전화번호","주소","총가격","처리완료일","구매방식"};

	        List<Map<String, Object>> dataList = storeService.ReadyToSelectOneExcelDownload(ids);
	        ExcelDownloadUtils.downloadExcelForm(response, dataList, rowArrays, sheetName, fileName);
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
	@RequestMapping(value = "/getInquiryList",method = RequestMethod.GET)
	public String getInquiryList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		List<InquiryVO> dataList = storeService.getInquiryAdminList(vo);
		int totalCount = storeService.getTotalAdminCountByInquiry(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun()) ? "&gubun=" + vo.getGubun() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
		
		return "admin.InquiryList";
	}
	
	
	@RequestMapping(value = "/inquiryWrite",method = RequestMethod.GET)
	public String inquiryWriteGet(Model model,@RequestParam(value="id",defaultValue = "")String id) {
		model.addAttribute("InquiryVO",storeService.getAdminInquiryOne(id));
		return "admin.inquiryWrite";
	}
	
	@RequestMapping(value = "/inquiryWrite",method = RequestMethod.POST)
	public String inquiryWritePost(@ModelAttribute("InquiryVO")InquiryVO inquiryVO,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		inquiryVO.set문의여부("답변완료");
		inquiryVO.set답변자(adminVO.get권한());
		try {
			cnt = storeService.updateInquiryAnswer(inquiryVO);
			redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
			redirectAttributes.addAttribute("id",inquiryVO.getID());
			success = (cnt > 0)?true:false;
		}catch(Exception ex) {	
			redirectAttributes.addAttribute("id",inquiryVO.getID());
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
	        success = false;
		}finally {
			logVO.set이름(adminVO.getName());
			logVO.set권한(adminVO.get권한());
			logVO.set액션("수정");
			logVO.set위치("1:1문의관리");
			logVO.set내용("문의제목 :" + inquiryVO.getTITLE());
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);		
		}
		
		return "redirect:/admin/store/inquiryWrite";
	}
	
	@RequestMapping(value="/deleteByInquiry", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByInquiry(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += storeService.deleteByReadyInquiry(ids, adminUserVO);  
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	@RequestMapping(value="/deleteOneByInquiry", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteOneByInquiry(@RequestParam(value="id")String id) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    boolean success = true;
	    try {
	    	storeService.deleteFileByInquiry(id);
	        cnt += storeService.deleteAdminInquiry(id);  
	        if (cnt > 0) message ="삭제되었습니다.";
	        	        
	        success = (cnt > 0)? true : false;
	    } catch (Exception ex) {
	    	success = false;
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();
	        System.out.println(message);
	    } finally {  	
	    	logVO.set권한(adminUserVO.get권한());
			logVO.set이름(adminUserVO.getName());
			logVO.set위치("1:1문의관리");
			logVO.set액션("삭제");
			logVO.set내용(cnt + "건");
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);	
	    }
	    return message;
	}
	
}
