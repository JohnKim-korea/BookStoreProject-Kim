package LibraryAdmin.front.Controller;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.io.FileUtils;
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
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.FreeBoardVO;
import LibaryAdmin.common.model.MemberVO;
import LibraryAdmin.front.service.FreeBoardService;
import LibraryAdmin.front.service.LoginService;

@Controller
@RequestMapping("/freeBoard")
public class FreeBoardController {
	
	@Autowired
	FreeBoardService boardService;
	
	@Autowired
	LoginService loginService;
	
	String fileRoot = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "freeBoardImage" + File.separator;
	
	@RequestMapping(value = "/freeBoardList", method=RequestMethod.GET)
	public String freeBoardList(Model model,@ModelAttribute("searchVO") BaseSearchVO vo,HttpServletRequest request) {
		int totalCount = boardService.totalCountByFreeBoard(vo);
		List<FreeBoardVO> dataList = boardService.getFreeBoardList(vo);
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
			
		return "front.freeBoardList";
	}
	
	@RequestMapping(value = "/uploadSummernoteImageFile", method = RequestMethod.POST, produces = "application/json")
	@ResponseBody
	public Map<String, Object> uploadSummernoteImageFile(@RequestParam("file") MultipartFile multipartFile,
	                                                     @RequestParam("mode") String mode) {
	    Map<String, Object> responseMap = new HashMap<>();
	    String originalFileName = multipartFile.getOriginalFilename(); 
	    String extension = originalFileName.substring(originalFileName.lastIndexOf(".")); 

	    String savedFileName = UUID.randomUUID()+ extension;
	    File targetFile = new File(fileRoot + savedFileName);

	    try {
	        
	        Files.createDirectories(Paths.get(fileRoot));
	        
	        InputStream fileStream = multipartFile.getInputStream();
	        FileUtils.copyInputStreamToFile(fileStream, targetFile);

	        responseMap.put("url", "/freeBoardImage/" + savedFileName);
	        responseMap.put("fileName",savedFileName);
	        responseMap.put("responseCode", "success");

	    } catch (IOException e) {
	        FileUtils.deleteQuietly(targetFile);  
	        responseMap.put("responseCode", "error");
	        e.printStackTrace();
	    }
	    return responseMap; 
	}
	
	
	@RequestMapping(value = "/deleteImageByClose", method = RequestMethod.POST)
	@ResponseBody
	public void deleteImageFileByClose( @RequestParam("imsiArray[]") String[] imsiArray) {
	   
	    for(String fileName: imsiArray) {
		    File file = new File(fileRoot + fileName.trim());	    
		    if (file.exists()) {
		        file.delete();	        
		    }
	    }
	    System.out.println("닫을때 이미지 삭제_자유게시판");
	}
	
	
	@RequestMapping(value = "/deleteImage", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> deleteImage(@RequestParam("fileName") String fileName,									   
										   @RequestParam("mode") String mode) {
	    Map<String, Object> responseMap = new HashMap<>();
	    File file = new File(fileRoot + fileName.trim());
	    System.out.println("여기 들어옴");

	    if (file.exists()) {
	        boolean deleted = file.delete();
	        if (deleted) {
	            responseMap.put("responseCode", "success");
	        } else {
	            responseMap.put("responseCode", "error");
	            responseMap.put("message", "파일 삭제 실패");
	        }
	    } else {
	        responseMap.put("responseCode", "error");
	        responseMap.put("message", "파일이 존재하지 않습니다");
	    }

	    return responseMap;
	}
	
	@RequestMapping(value = "/freeBoardView", method = RequestMethod.GET)
	public String freeBoardView(@RequestParam(value = "id") String id,Model model,HttpServletRequest req,HttpServletResponse resp) {
		boardService.countBoardCookie(req, resp, id);
	    FreeBoardVO freeBoardVO = boardService.selectOnByBoard(id);
	    model.addAttribute("freeBoardVO", freeBoardVO);
	    
	    return "front.freeBoardView";
	}

	
	// 마이페이지
	@RequestMapping(value ="/myPage/freeBoardView",method=RequestMethod.GET)
	public String myPageFreeBoardView(@RequestParam(value ="id")String id,Model model) {
		FreeBoardVO freeBoardVO = boardService.selectOnByBoard(id);
		model.addAttribute("freeBoardVO",freeBoardVO);
		return "front.myPageFreeBoardView";
	}
	
	@RequestMapping(value = "/myPage/freeBoardList", method=RequestMethod.GET)
	public String myPageFreeBoardList(Model model,@ModelAttribute("searchVO") FreeBoardVO vo,HttpSession session) {
		
		//session.setMaxInactiveInterval(2); 테스트 용도
		MemberVO member = (MemberVO) session.getAttribute("member");
		vo.set아이디(member.getUSER_ID());
		vo.set이름(member.getNAME());
		int totalCount = boardService.totalCountByMyPageFreeBoard(vo);
		List<FreeBoardVO> dataList = boardService.getMyPageFreeBoardList(vo);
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
			
		return "front.myPageFreeBoardList";
	}
	
	
	@RequestMapping(value="/myPage/deleteFreeBoard", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteFreeBoard(@RequestParam(value="id")String id) {
		String result = "";
		int cnt = 0;
		try {
			cnt = boardService.deleteByFreeBoard(id);
			result = (cnt > 0) ? "삭제완료되었습니다." : "삭제에 실패하였습니다.";
		} catch (Exception e) {
			result = e.getMessage();
		}
		return result;
	}
	
	@RequestMapping(value="/myPage/deleteFreeBoardView", method = RequestMethod.POST)
	public String deleteFreeBoardView(@RequestParam(value="id")String id,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		try {
			cnt = boardService.deleteByFreeBoard(id);
			redirectAttributes.addFlashAttribute("message", (cnt > 0) ? "삭제완료되었습니다." : "삭제에 실패하였습니다.");
		} catch (IOException e) {
			redirectAttributes.addFlashAttribute("message", e.getMessage());
		}
		return "redirect:/freeBoard/myPage/freeBoardList";
	}
	
	@RequestMapping(value = "/myPage/freeBoardWrite", method=RequestMethod.GET)
	public String freeBoardWrite(Model model,@RequestParam(value="mode")String mode,
											 @RequestParam(value="id",defaultValue = "")String id) {		
		if(!"".equals(id)) {
			model.addAttribute("boardVO",boardService.selectOnByBoard(id));
		}else {
			model.addAttribute("boardVO",new FreeBoardVO());
		}
		model.addAttribute("mode",mode);
		
		return "front.freeBoardWrite";
	}
	
	
	@RequestMapping(value = "/myPage/freeBoardWrite",method = RequestMethod.POST)
	public String freeBoardWritePost(@ModelAttribute("boardVO")FreeBoardVO boardVO,
								  @RequestParam("mode")String mode,RedirectAttributes redirectAttributes,HttpSession session) {
		
		int cnt = 0;
		MemberVO member = (MemberVO) session.getAttribute("member");
		boardVO.set이름(member.getNAME());
		boardVO.set아이디(member.getUSER_ID());	
		
		try {
			if("new".equals(mode)) {
				cnt = boardService.insertByFreeBoard(boardVO);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"등록하였습니다.":"등록에 실패하였습니다.");
			}else {
				cnt = boardService.updateByFreeBoard(boardVO);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
				redirectAttributes.addAttribute("id",boardVO.getID());
			}	
		}catch(Exception ex) {			
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
		}finally {
			redirectAttributes.addAttribute("mode",mode);
		}
		
		return "redirect:/freeBoard/myPage/freeBoardWrite";
	}

}
