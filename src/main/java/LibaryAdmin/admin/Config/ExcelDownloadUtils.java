package LibaryAdmin.admin.Config;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletResponse;

import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;

public class ExcelDownloadUtils {
	
	// 버전1 Form용도
	public static void downloadExcelForm(HttpServletResponse response, List<Map<String, Object>> dataLists, String[] rowArrays, String sheetName, String fileName) {
	    Workbook wb = new XSSFWorkbook(); // 엑셀 워크북 생성
	    Sheet sheet = wb.createSheet(sheetName); // 시트 생성

	    try {
	        Row headerRow = sheet.createRow(0);
	        for (int i = 0; i < rowArrays.length; i++) {
	            headerRow.createCell(i).setCellValue(rowArrays[i]);
	        }

	        // 데이터 입력
	        int rowNum = 1;
	        for (Map<String, Object> data : dataLists) {
	            Row row = sheet.createRow(rowNum++);
	            for (int i = 0; i < rowArrays.length; i++) {
	            	if(rowArrays[i].equals("자료")) {
	            		row.createCell(i).setCellValue(String.valueOf(data.get("DATA")));
	            	}else if(rowArrays[i].equals("건수")) {
	            		row.createCell(i).setCellValue(String.valueOf(data.get("CNT")));
	            	}else {
	            		row.createCell(i).setCellValue(String.valueOf(data.get(rowArrays[i])));
	            	}
	            }
	        }

	        // 열 너비 자동 조정
	        for (int i = 0; i < rowArrays.length; i++) {
	            sheet.autoSizeColumn(i);
	        }

	        // 한글
	        String encodedFileName = URLEncoder.encode(fileName, "UTF-8").replaceAll("\\+", "%20");
	        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
	        response.setHeader("Content-Disposition", "attachment; filename=\"" + encodedFileName + "\"");

	        // 파일 쓰기
	        try (OutputStream out = response.getOutputStream()) {
	            wb.write(out);
	        }

	        System.out.println("엑셀 다운로드 성공");
	    } catch (IOException e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            wb.close(); // 워크북 닫기
	        } catch (IOException e) {
	            e.printStackTrace();
	        }
	    }
	}

	
	
	//버전 2 백업용도
	public static AdminLogVO BackUpExcel(List<Map<String, Object>> dataLists, String[] rowArrays, String sheetName, String fileName,String location) {
	    Workbook wb = new XSSFWorkbook(); 
	    Sheet sheet = wb.createSheet(sheetName);
	    AdminLogVO logVO = new AdminLogVO();   
	   // String os = System.getProperty("os.name").toLowerCase();
        String backupFolder = System.getProperty("user.home") + "/Downloads/LogBackup/";

	    try {
	        Row headerRow = sheet.createRow(0);
	        for (int i = 0; i < rowArrays.length; i++) {
	            headerRow.createCell(i).setCellValue(rowArrays[i]);
	        }

	        
	        int rowNum = 1;
	        for (Map<String, Object> data : dataLists) {
	            Row row = sheet.createRow(rowNum++);
	            for (int i = 0; i < rowArrays.length; i++) {
	                row.createCell(i).setCellValue(String.valueOf(data.get(rowArrays[i])));
	            }
	        }

	        
	        for (int i = 0; i < rowArrays.length; i++) {
	            sheet.autoSizeColumn(i); //너비조절
	        }
	        
	        String filePath;
	       
	        File directory = new File(backupFolder);
	             
	        if (!directory.exists()) {
	            directory.mkdirs();
	        }

	        filePath = backupFolder + fileName + ".xlsx";

	        try (OutputStream out = new FileOutputStream(filePath)) {
	            wb.write(out);
	        }
	        logVO.set성공여부("y");
	    } catch (IOException e) {
	        logVO.set성공여부("n");
	        e.printStackTrace();
	    } finally {	      
	        try {
	            wb.close();
	        } catch (IOException e) {
	            logVO.set성공여부("n");
	            e.printStackTrace();
	        }      
	        logVO.set위치(location);
	        logVO.set액션("액셀 다운로드");
	        logVO.set내용("전체백업");
	        logVO.set권한("ROLE_시스템관리자");
	        logVO.set이름("김민석");
	    }
	    return logVO;
	}



}
