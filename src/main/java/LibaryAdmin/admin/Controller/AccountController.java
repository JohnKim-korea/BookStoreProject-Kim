package LibaryAdmin.admin.Controller;

import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AccountService;
import LibaryAdmin.admin.service.AdminLogService;

@Controller
@RequestMapping("/admin")
public class AccountController {
	
	@Autowired
	AccountService accountService;
	
	@Autowired
	AdminLogService adminLogService;
	
	@Autowired
	private BCryptPasswordEncoder passwordEncoder;
	
	
	@RequestMapping(value = "/account/accountInfo",method = RequestMethod.GET)
	public String getAccountList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {		
		List<AdminUserVO> dataList = accountService.getAccountList(vo);
		int totalCount = accountService.totalCountByAccount(vo);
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
	    
		return "admin.AccountInfo";
	}
	
	@RequestMapping(value="/account/deleteByAccount", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByAccount(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    try {
	        cnt += accountService.deleteByReady(ids, adminUserVO.getUsername());        
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	        logVO.set성공여부("y");      
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + "처리 중 오류가 발생했습니다.";
	        logVO.set성공여부("n");
	    } finally {
	        logVO.set위치("계정관리");
	        logVO.set액션("삭제");
	        logVO.set이름(adminUserVO.getName());
	        logVO.set권한(adminUserVO.get권한());
	        for (String id : ids) {
	            logVO.set내용(id+ "계정을");
	            adminLogService.InsertByAdminLog(logVO);
	        }
	    }   
	    return message;
	}

	
	@RequestMapping(value = "/account/addAccount",method = RequestMethod.GET)
	public String addAccountGET(@ModelAttribute("accountVO")AdminUserVO accountVO,Model model) {	
		return "admin.AddAccount";
	}
	
	@RequestMapping(value = "/account/addAccount",method = RequestMethod.POST)
	public String addAccountPOST(@ModelAttribute("accountVO")AdminUserVO accountVO,RedirectAttributes redirectAttributes) {
		 int cnt = 0;
		 String message = "";
		 AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
		 AdminLogVO logVO = new AdminLogVO();
		 String hashedPassword = passwordEncoder.encode(accountVO.getPassword());
		 accountVO.setPassword(hashedPassword);
		 try {
			 cnt = accountService.insertByAccount(accountVO);
			 if(cnt > 0) {
				 logVO.set성공여부("y");  
				 message ="계정을 추가하였습니다.";
				 redirectAttributes.addFlashAttribute("write_ok_message", message);
			 }else {
				 logVO.set성공여부("n");  
				 redirectAttributes.addFlashAttribute("write_error_message", "문제가 발생했습니다.");
			 }
		} catch (Exception ex) {
			logVO.set성공여부("n"); 
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
		}finally {
			logVO.set위치("계정관리");
			logVO.set액션("등록");
			logVO.set이름(adminUserVO.getName());
			logVO.set권한(adminUserVO.get권한());
			logVO.set내용(accountVO.getUsername() + "계정을");
			adminLogService.InsertByAdminLog(logVO);
		}
		return "redirect:/admin/account/addAccount";
	}
	
	@RequestMapping(value = "/account/updateAccount",method = RequestMethod.GET)
	public String updateAccountGET(Model model) {
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		model.addAttribute("adminVO",adminVO);
		return "admin.UpdateAccount";
	}
	
	@RequestMapping(value = "/account/updateAccount", method = RequestMethod.POST)
	public String updateAccountPOST(Model model, AdminUserVO accountVO, RedirectAttributes redirectAttributes) {
	    int cnt = 0;
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    AdminLogVO logVO = new AdminLogVO();
	    try {
	        cnt = accountService.updateByAccount(accountVO);
	        if (cnt > 0) {
	        	logVO.set성공여부("y");
	            redirectAttributes.addFlashAttribute("write_ok_message", "수정이 완료되었습니다.");
	        } else {
	        	logVO.set성공여부("n");
	            redirectAttributes.addFlashAttribute("write_error_message", "수정에 문제가 발생했습니다.");
	        }
	    } catch (Exception ex) {
	    	logVO.set성공여부("n");
	        redirectAttributes.addFlashAttribute("write_error_message", ex.getMessage());
	    }finally {	    	
	    	logVO.set위치("사용자정보");
			logVO.set액션("수정");
			logVO.set이름(adminUserVO.getName());
			logVO.set권한(adminUserVO.get권한());
			logVO.set내용("계정정보");
			adminLogService.InsertByAdminLog(logVO);			
		}
	    return "redirect:/admin/account/updateAccount";
	}
	
	@RequestMapping(value = "/account/updateAccountPassword", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String updateAccountPassword(@RequestParam Map<String,String> map) {
	    int cnt = 0;
	    String message = "";
	    AdminLogVO logVO = new AdminLogVO();
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    System.out.println("currentPassword: "+map.get("currentPassword"));
	    if(!passwordEncoder.matches(map.get("currentPassword"), adminUserVO.getPassword())) {
	    	message = "현재 비밀번호랑 맞지 않습니다.";
	    	return message;
	    }    
	    String hashedPassword = passwordEncoder.encode(map.get("newPassword"));
		map.put("hashedPassword", hashedPassword);
		map.put("username", adminUserVO.getUsername());
	    try {
	        cnt = accountService.updateByPassword(map);
	        if (cnt > 0) {
	        	 logVO.set성공여부("y");
	             message = "비밀번호 변경이 완료되었습니다.";
	        } else {
	        	logVO.set성공여부("n");
	        	message = "비밀번호 변경에 문제가 발생했습니다.";
	        }
	    } catch (Exception ex) {
	    	logVO.set성공여부("n");
	        message = ex.getMessage();
	    }finally {	    	
	    	logVO.set위치("사용자정보");
			logVO.set액션("수정");
			logVO.set이름(adminUserVO.getName());
			logVO.set권한(adminUserVO.get권한());
			logVO.set내용("비밀번호");
			adminLogService.InsertByAdminLog(logVO);			
		}
	    return message;
	}

	

}
