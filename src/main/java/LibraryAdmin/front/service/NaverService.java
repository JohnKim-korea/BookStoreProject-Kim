package LibraryAdmin.front.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.SecureRandom;
import java.sql.Connection;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class NaverService {
	
	 @Value("${Naver.Client.ID}")
	 private String Naver_Client_ID;
	 
	 @Value("${Naver.Client.Secret}")
	 private String Naver_Client_Secret;
	 
	 @Value("${Naver.Auth.URL}")
	 private String Naver_Auth_URL;
	 
	 @Value("${Naver.Nid.URL}")
	 private String Naver_Nid_URL;
	 
	 @Value("${Naver.Me.URL}")
	 private String Naver_Me_URL;
	 
	 @Value("${Naver.GetToken.URL}") // 로그아웃 이랑 같은 URL임
	 private String Naver_GetToken_URL;
	 
	 @Autowired
	 LoginService loginService;
	
	
	 public String naverConnect(String login) { //인가코드 발급
	        // state용 난수 생성 CSRF 방지
	        SecureRandom random = new SecureRandom();
	        String state = new BigInteger(130, random).toString(32);
	        
	        StringBuffer url = new StringBuffer();
	        url.append(Naver_Auth_URL);
	        url.append("client_id=" + Naver_Client_ID);
	        url.append("&response_type=code");
	        url.append("&redirect_uri=http://localhost:8080/login/regist?login="+login);
	        url.append("&state=" + state);
	        
	        return url.toString();
	 }

	 
	 public Map<String, Object> naverRegistReady(String code, String state) { // 인가코드 와 state로 해당 접근토큰 및 갱신토큰 가지고오기
	        Map<String, Object> resultMap = new HashMap<>();	        
	        try {
	            URL url = new URL(Naver_Nid_URL);
	            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
	            connection.setRequestMethod("POST");
	            connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
	            connection.setDoOutput(true);
	             
	            String params = "client_id=" + Naver_Client_ID +
	                            "&client_secret=" + Naver_Client_Secret +
	                            "&grant_type=authorization_code" +
	                            "&state=" + state +
	                            "&code=" + code;
	            
	            try (OutputStream os = connection.getOutputStream()) {
	                byte[] input = params.getBytes("utf-8");
	                os.write(input, 0, input.length);
	            }

	            int responseCode = connection.getResponseCode();
	            InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? connection.getInputStream() : connection.getErrorStream();

	            BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
	            StringBuilder response = new StringBuilder();
	            String inputLine;
	            while ((inputLine = in.readLine()) != null) {
	                response.append(inputLine);
	            }
	            in.close();

	            JSONObject jsonResponse = new JSONObject(response.toString());
	            resultMap = jsonResponse.toMap(); // 맵으로 변환

	        } catch (IOException e) {
	            e.printStackTrace();
	        }

	        return resultMap;
	    }
	 
	 
	 public Map<String, Object> getNaverUserInfo(String accessToken, String token_type) {
		    Map<String, Object> userInfo = new HashMap<>();  
		    try {
		        URL url = new URL(Naver_Me_URL);
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        
		        connection.setRequestMethod("GET");
		        connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
		        
		        connection.setRequestProperty("Authorization", token_type + " " + accessToken);

		        int responseCode = connection.getResponseCode();
		        
		        InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? connection.getInputStream() : connection.getErrorStream();

		        BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
		        StringBuilder response = new StringBuilder();
		        String inputLine;
		        while ((inputLine = in.readLine()) != null) {
		            response.append(inputLine);
		        }
		        in.close();

		        JSONObject jsonResponse = new JSONObject(response.toString());
		        
		        Map<String,Object> jsonResponseMap = jsonResponse.toMap();
		        if ("success".equals(jsonResponseMap.get("message"))) {
		            Object responseObject = jsonResponseMap.get("response");
		            if (responseObject != null && responseObject instanceof Map) {
		                userInfo = (Map<String, Object>) responseObject;
		            } else {
		                System.out.println("사용자 정보가 없습니다.");
		            }
		        } else {
		            String errorMessage = (String) jsonResponseMap.get("message");
		            System.out.println("로그인 실패: " + errorMessage);
		        }

		    } catch (IOException e) {
		        e.printStackTrace();
		    }
		    return userInfo;
	}
	 
	 //네이버 회원탈퇴
	 public String goNaverSecession(HttpServletRequest req) {
		 Map<String,Object> resultMap = new HashMap<>();
		 String result = "";
		 try {
			 URL url = new URL(Naver_GetToken_URL);
			 HttpURLConnection conn = (HttpURLConnection) url.openConnection();
			 conn.setRequestMethod("POST");
			 conn.setDoOutput(true);
			 String access_token = loginService.getAccess_Token(req);
			 String params = "client_id=" + Naver_Client_ID + 
					 		 "&client_secret=" + Naver_Client_Secret + 
					 		 "&grant_type=delete" + 
					 		 "&access_token=" + access_token;
			 
			 try(OutputStream os = conn.getOutputStream()){
				 byte input[] = params.getBytes("utf-8");
				 os.write(input, 0, input.length);
			 }
			 
			 int responseCode = conn.getResponseCode();
		     InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? conn.getInputStream() : conn.getErrorStream();
		        
		     BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
		     StringBuilder response = new StringBuilder();
		     String inputLine;
		     while ((inputLine = in.readLine()) != null) {
		         response.append(inputLine);
		     }
		     in.close();

		     JSONObject jsonResponse = new JSONObject(response.toString());
		     resultMap = jsonResponse.toMap();
		     result = (resultMap.containsKey("result")) ? (String) resultMap.get("result") : "회원탈퇴중 오류가 났습니다.";
		     if(result.equals("success")) {
		    	 result = "회원탈퇴를 하였습니다.";
		     }
		     
						 
		 }catch(Exception ex) {
			 System.out.println(ex.getMessage());
		 }
		 return result;
	 }
	 
	 // 토큰들 갱신
	 public boolean getNaverUpdateToken(HttpServletResponse resp,String refreshToken) {
		 	boolean result = false;
		    Map<String, Object> resultMap = new HashMap<>();
		    try {
		        URL url = new URL(Naver_GetToken_URL);
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        connection.setRequestMethod("POST");
		        connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
		        connection.setDoOutput(true);

		        String params = "client_id=" + Naver_Client_ID + 
		                        "&client_secret=" + Naver_Client_Secret + 
		                        "&grant_type=refresh_token" + 
		                        "&refresh_token=" + refreshToken;
		        
		        try (OutputStream os = connection.getOutputStream()) {
		            byte[] input = params.getBytes("utf-8");
		            os.write(input, 0, input.length);
		        }

		        int responseCode = connection.getResponseCode();
		        InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? connection.getInputStream() : connection.getErrorStream();
		        result = (responseCode >= 200 && responseCode < 300) ? true : false;
		        
		        BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
		        StringBuilder response = new StringBuilder();
		        String inputLine;
		        while ((inputLine = in.readLine()) != null) {
		            response.append(inputLine);
		        }
		        in.close();

		        JSONObject jsonResponse = new JSONObject(response.toString());
		        resultMap = jsonResponse.toMap();
		        
		        String newAccessToken = (String) resultMap.get("access_token");
		        String newRefreshToken = (resultMap.containsKey("refresh_token")) ? (String) resultMap.get("refresh_token") : refreshToken;
		        loginService.setTokenCookie (resp, newAccessToken, newRefreshToken);

		    } catch (IOException e) {
		        e.printStackTrace();
		    }
		    return result;
	}
	 

}
