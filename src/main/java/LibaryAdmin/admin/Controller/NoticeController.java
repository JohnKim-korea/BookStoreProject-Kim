package LibaryAdmin.admin.Controller;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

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

import com.google.gson.JsonObject;

import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;
import LibaryAdmin.admin.service.NoticeService;
import LibaryAdmin.common.model.NoticeVO;

@Controller
@RequestMapping("/admin/store")
public class NoticeController {
	
	@Autowired
	NoticeService noticeService;
	
	@Autowired
	AdminLogService adminLogService;
	
    String fileRoot = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "summernote_image" + File.separator;

	
	
	@RequestMapping(value = "/noticeInfo",method = RequestMethod.GET)
	public String getNoticeList(Model model,@ModelAttribute("searchVO")BaseSearchVO vo) {
		List<NoticeVO> dataList = noticeService.getNoticeList(vo);
		int totalCount = noticeService.totalCountByNotice(vo);
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun5()) ? "&gubun5=" + vo.getGubun5() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit()));
		
		return "admin.NoticeInfo";
	}
	
	
	@RequestMapping(value = "/noticeWrite",method = RequestMethod.GET)
	public String noticeWriteGet(Model model,@RequestParam(value="mode")String mode,
							 @RequestParam(value="id",defaultValue = "")String id) {
		if(!"".equals(id)) {
			model.addAttribute("noticeVO",noticeService.selectOnByNotice(id));
		}else {
			model.addAttribute("noticeVO",new NoticeVO());
		}
		model.addAttribute("mode",mode);
		return "admin.NoticeWrite";
	}
	
	@RequestMapping(value = "/noticeWrite",method = RequestMethod.POST)
	public String noticeWritePost(@ModelAttribute("noticeVO")NoticeVO noticeVO,
								  @RequestParam("mode")String mode,RedirectAttributes redirectAttributes) {
		int cnt = 0;
		AdminLogVO logVO = new AdminLogVO();
		boolean success = true;
		AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser();
		try {
			if("new".equals(mode)) {
				cnt = noticeService.insertByNotice(noticeVO);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"등록하였습니다.":"등록에 실패하였습니다.");
			}else {
				cnt = noticeService.updateByNotice(noticeVO);
				redirectAttributes.addFlashAttribute("write_ok_message", (cnt > 0)?"수정하였습니다.":"수정에 실패하였습니다.");
				redirectAttributes.addAttribute("id",noticeVO.getID());
				success = (cnt > 0)?true:false;
			}	
		}catch(Exception ex) {			
	        redirectAttributes.addFlashAttribute("write_error_message",ex.getMessage());
	        success = false;
		}finally {
			redirectAttributes.addAttribute("mode",mode);
			logVO.set이름(adminVO.getName());
			logVO.set권한(adminVO.get권한());
			logVO.set액션("new".equals(mode)?"등록":"수정");
			logVO.set위치("new".equals(mode)?"공지사항 등록":"공지사항 수정");
			logVO.set내용(noticeVO.getTITLE()+"을");
			logVO.set성공여부(success ? "y" : "n");
			adminLogService.InsertByAdminLog(logVO);		
		}
		
		return "redirect:/admin/store/noticeWrite";
	}
	
	
	@RequestMapping(value="/deleteByNotice", method = RequestMethod.POST, produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String deleteByNotice(@RequestParam(value="ids[]") String[] ids) {
	    int cnt = 0; 
	    String message = "";
	    AdminUserVO adminUserVO = AdminUserVO.getCurrentAdminUser();
	    try {
	        cnt += noticeService.deleteByReadyNotice(ids,adminUserVO);     
	        if (cnt > 0) message = cnt + "건 삭제되었습니다.";
	     
	    } catch (Exception ex) {
	        message = "삭제하지 못했습니다. \n 오류원인 => " + ex.getMessage();       
	    }
	    return message;
	}
	
	
	@RequestMapping(value = "/uploadSummernoteImageFile", method = RequestMethod.POST, produces = "application/json")
	@ResponseBody
	public Map<String, Object> uploadSummernoteImageFile(@RequestParam("file") MultipartFile multipartFile,
	                                                     @RequestParam("id") String id,
	                                                     @RequestParam("mode") String mode) {
	    Map<String, Object> responseMap = new HashMap<>();
	    String originalFileName = multipartFile.getOriginalFilename(); 
	    String extension = originalFileName.substring(originalFileName.lastIndexOf(".")); 

	    String savedFileName = UUID.randomUUID() + extension;
	    File targetFile = new File(fileRoot + savedFileName);

	    try {
	        
	        // 폴더가 존재하지 않으면 폴더 생성
	        Files.createDirectories(Paths.get(fileRoot));
	        // 파일 저장
	        InputStream fileStream = multipartFile.getInputStream();
	        FileUtils.copyInputStreamToFile(fileStream, targetFile);

	        responseMap.put("url", "/summernoteImage/" + savedFileName);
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
	    System.out.println("닫을때 이미지 삭제");
	}
	
	
	@RequestMapping(value = "/deleteImage", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> deleteImage(@RequestParam("fileName") String fileName,									   
										   @RequestParam("mode") String mode) {
	    Map<String, Object> responseMap = new HashMap<>();
	    File file = new File(fileRoot + fileName.trim());
	    System.out.println("여기 들어옴");
	    /*
	    NoticeVO noticeVO = new NoticeVO();
	    if ("modify".equals(mode)) {
            noticeVO.setID(id);
            noticeVO.set멀티미디어(fileArray);
            noticeService.updateByMultiMidia(noticeVO);
        }*/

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




	

}
