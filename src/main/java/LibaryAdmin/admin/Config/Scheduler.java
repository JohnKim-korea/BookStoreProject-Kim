package LibaryAdmin.admin.Config;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;

import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.service.AdminLogService;
import LibaryAdmin.admin.service.StoreService;

@Configuration
@EnableScheduling
public class Scheduler {

	@Autowired
	AdminLogService adminLogService;
	
	@Autowired
	StoreService storeService;
	
//	@Scheduled(cron = "0 0 0 * * ?") // 매일 자정에 실행함
//	@Scheduled(cron = "0/15 * * * * ?") // 매일 15초마다 실행함 (테스트 용도)
//	@Scheduled(cron = "0 0 0 1 1 ?") // 매년 1월 1일 자정에 실행
	@Scheduled(cron = "0 0 0 1 * ?") // 매월 1일 자정에 실행
	public void scheduledTask() {
		List<Map<String,Object>> dataList = adminLogService.getAllAdminLogs();
		String rowArrays[] = {"이름", "액션", "권한", "위치", "등록일", "내용", "성공여부"};		
		String sheetName = "백업(로그)";
		String location = "로그기록";
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	    String fileName = "로그백업_" + LocalDateTime.now().format(formatter);
		AdminLogVO logVO = ExcelDownloadUtils.BackUpExcel(dataList, rowArrays, sheetName, fileName,location);
		if(logVO != null && "y".equals(logVO.get성공여부())) {
			adminLogService.ALLDeleteAdminLogs(location);
		}
		adminLogService.InsertByAdminLog(logVO);
	}
	
	
	//@Scheduled(cron = "0/15 * * * * ?") // 매일 15초마다 실행함 (테스트 용도)
	@Scheduled(cron = "0 0 0 * * ?") // 매일 자정에 실행함
	public void sceduledTask2() {
		int deleteCnt = 0;
		List<Map<String,Object>> dataList = storeService.finishPurChaseList();
		String rowArrays[] = {"구매번호","책아이디","책제목","시리얼넘버","사용자아이디","구매날짜","구매갯수","접수여부","문제발생원인",
							  "구매자","전화번호","주소","총가격","처리완료일","구매방식"};
		String sheetName = "구매내역(백업)";
		String location = "구매내역";
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
		String fileName = "구매내역(백업)_" + LocalDateTime.now().format(formatter);
		AdminLogVO logVO = ExcelDownloadUtils.BackUpExcel(dataList, rowArrays, sheetName, fileName,location);
		deleteCnt =  storeService.deleteFinishPurChase();
		if(logVO != null && "y".equals(logVO.get성공여부()) && deleteCnt > 0) {
			adminLogService.ALLDeleteAdminLogs(location);
		}
		adminLogService.InsertByAdminLog(logVO);
	}
	
}
