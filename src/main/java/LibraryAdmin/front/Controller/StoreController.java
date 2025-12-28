package LibraryAdmin.front.Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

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

import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.FreeBoardVO;
import LibaryAdmin.common.model.InquiryVO;
import LibaryAdmin.common.model.MemberVO;
import LibaryAdmin.common.model.NoticeVO;
import LibaryAdmin.common.model.PurChaseVO;
import LibraryAdmin.front.service.StoreService;

@Controller
public class StoreController { // 공지사항 구매내역은 여기서 처리 
	
	@Autowired
	StoreService storeService;
	
	@RequestMapping(value = "/notice/noticeList", method=RequestMethod.GET)
	public String NoticeList(Model model,@ModelAttribute("searchVO") BaseSearchVO vo) {
		int totalCount = storeService.totalCountByFrontNotice(vo);
		List<NoticeVO> dataList = storeService.getNoticeFrontList(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator_front(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit(),
		    		vo.getTotalPage()));
			
		return "front.noticeList";
	}
	
	@RequestMapping(value ="/notice/noticeView",method=RequestMethod.GET)
	public String NoticeView(@RequestParam(value ="id")String id,Model model,HttpServletRequest req, HttpServletResponse resp) {
		storeService.countNoticeCookie(req, resp, id);
		NoticeVO noticeVO = storeService.selectOnByFrontNotice(id);
		model.addAttribute("noticeVO",noticeVO);
		return "front.noticeView";
	}
	
	
	@RequestMapping(value = "/myPage/getPurChaseList", method=RequestMethod.GET)
	public String PurChaseList(Model model,@ModelAttribute("searchVO") PurChaseVO vo,HttpSession session) {
		MemberVO member = (MemberVO) session.getAttribute("member");
		
		vo.setUSER_ID(member.getUSER_ID());
		vo.set이름(member.getNAME());
		int totalCount = storeService.totalCountByPurChase(vo);
		List<PurChaseVO> dataList = storeService.getPurChaseList(vo);
		vo.setTotalCount(totalCount);
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator_front(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit(),
		    		vo.getTotalPage()));
			
		return "front.purChaseList";
	}
	
	@RequestMapping(value = "/myPage/updateReceipt", method=RequestMethod.POST,produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String updateReceipt(@RequestParam(value="pid")String pid) {
		int update = 0;
		update = storeService.updateReceipt(pid);
		String result = (update > 0) ? "구매내역에서 해당 주문은 완료 처리되었습니다.": "완료처리가 실패되었습니다. 잠시만 기다려주세요";
		return result;
	}
	
	// 1:1 문의하기
	@RequestMapping(value = "/myPage/inquiryList", method=RequestMethod.GET)
	public String InquiryList(Model model,@ModelAttribute("searchVO") InquiryVO vo,HttpSession session) {
		MemberVO member = (MemberVO) session.getAttribute("member");
		vo.setUSER_ID(member.getUSER_ID());
		vo.set이름(member.getNAME());
		int totalCount = storeService.getTotalCountByInquiry(vo);
		List<InquiryVO> dataList = storeService.getInquiryList(vo);
		vo.setTotalCount(totalCount);
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator_front(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit(),
		    		vo.getTotalPage()));
		
		return "front.InquiryList";
	}
	
	@RequestMapping(value = "/myPage/inquiryWrite", method=RequestMethod.GET)
	public String Inquiry(Model model,HttpSession session,
						  @RequestParam(value="mode")String mode,
						  @RequestParam(value="id",defaultValue = "") String id,
						  @RequestParam(value = "p_title", required = false)String p_title) {
		
		InquiryVO inquiryVO = new InquiryVO();
		if(StringUtils.isNotBlank(p_title)) { // 구매내역 문의
			inquiryVO.setTITLE(p_title);
		}
		
		if(!"".equals(id)) {
			model.addAttribute("InquiryVO",storeService.getInquiryOne(id));
		}else {
			model.addAttribute("InquiryVO",inquiryVO);
		}
		model.addAttribute("mode",mode);
		return "front.InquiryWrite";
	}
	
	@RequestMapping(value = "/myPage/inquiryWrite",method = RequestMethod.POST)
	public String bookAddPost(@RequestParam("file") MultipartFile file,@ModelAttribute("InquiryVO")InquiryVO inquiryVO,
							  @RequestParam(value="mode")String mode,RedirectAttributes redirectAttributes , HttpSession session) {
		int cnt = 0;
		MemberVO member = (MemberVO) session.getAttribute("member");
		inquiryVO.setUSER_ID(member.getUSER_ID());
		inquiryVO.set이름(member.getNAME());
		try {
			if("new".equals(mode)) {
				cnt = storeService.insertInquiry(inquiryVO, file);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"등록하였습니다.":"등록에 실패하였습니다.");
			}else {
				cnt = storeService.updateInquiry(inquiryVO, file);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
				redirectAttributes.addAttribute("id",inquiryVO.getID());
			}	
		}catch(Exception ex) {	
			if("modify".equals(mode)) {
				redirectAttributes.addAttribute("id",inquiryVO.getID());
			}
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
	       
		}finally {
			redirectAttributes.addAttribute("mode",mode);
		}
		
		return "redirect:/myPage/inquiryWrite";
	}
	
	@RequestMapping(value ="/myPage/InquiryView",method=RequestMethod.GET)
	public String myPageFreeBoardView(@RequestParam(value ="id")String id,Model model) {
		InquiryVO inquiryVO = storeService.getInquiryOne(id);
		model.addAttribute("inquiryVO",inquiryVO);
		return "front.InquiryView";
	}
	
	@RequestMapping(value="/myPage/deleteInquiryView", method = RequestMethod.POST)
	public String deleteInquiryView(@RequestParam(value="id")String id,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		try {
			cnt = storeService.deleteInquiry(id);
			redirectAttributes.addFlashAttribute("message", (cnt > 0) ? "삭제완료되었습니다." : "삭제에 실패하였습니다.");
		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("message", e.getMessage());
		}
		return "redirect:/myPage/inquiryList";
	}
	
	@RequestMapping(value="/myPage/deleteInquiry", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteInquiry(@RequestParam(value="id")String id) {
		String result = "";
		int cnt = 0;
		try {
			cnt = storeService.deleteInquiry(id);
			result = (cnt > 0) ? "삭제완료되었습니다." : "삭제에 실패하였습니다.";
		} catch (Exception e) {
			result = e.getMessage();
		}
		return result;
	}
	
	
}
