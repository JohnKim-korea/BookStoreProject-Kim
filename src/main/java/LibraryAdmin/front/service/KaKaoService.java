package LibraryAdmin.front.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONException;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.MemberVO;
import LibaryAdmin.common.model.PurChaseVO;

@Service
public class KaKaoService {
	
	@Autowired
	BookService bookService;
	
	@Value("${KAKAOLOGIN.AUTH.URL}")
	String KaKaoLogin_Auth_url;
	
	@Value("${KAKAOLOGIN.Client.ID}")
	String KaKaoLogin_Client_ID;
	
	@Value("${KAKAOLOGIN.Nid.URL}")
	String KaKaoLogin_Nid_URL;
	
	@Value("${KAKAOLOGIN.Client.Secret}")
	String KaKaoLogin_Client_Secret;
	
	@Value("${KAKAOLOGIN.Me.URL}")
	String KaKaoLogin_Me_URL;
	
	@Value("${KAKAOLOGIN.Address.URL}")
	String KaKaoLogin_Address_URL;
	
	@Value("${KAKAOLOGIN.ADMIN.KEY}")
	String KaKaoLogin_Admin_key;
	
	@Value("${KAKAOLOGIN.logout.URL}")
	String KaKaoLogin_logout_URL;
	
	@Value("${KAKAOLOGIN.GetToken.URL}")
	String KaKaoLogin_GetToken_URL;
	
	@Value("${KAKAOLOGIN.Secession.URL}")
	String KaKaoLogin_Secession_URL;
	
	@Value("${KaKaoPay.Connect.URL}")
	String KaKaoPay_Connect_URL;
	
	@Value("${KaKaoPay.SECRET.KEY}")
	String KAKAOPAY_SECRET_KEY;
	
	@Value("${KaKaoPay.CID}")
	String KAKAOPAY_cid;
	
	@Value("${KaKaoPay.URL}")
	String KAKAOPAY_URL;
	
	@Value("${KaKaoPay.REFUND.URL}")
	String KAKAOPAY_REFUND_URL;
	
	@Autowired
	LoginService loginService;
	
	 public String KaKaoLoginConnect(String login) { //인가코드 발급 
		   SecureRandom random = new SecureRandom();
	       String state = new BigInteger(130, random).toString(32);
	       StringBuffer url = new StringBuffer();
	       url.append(KaKaoLogin_Auth_url);
	       url.append("client_id=" + KaKaoLogin_Client_ID);
	       url.append("&response_type=code");
	       url.append("&redirect_uri=http://localhost:8080/login/regist?login="+login);
	       url.append("&state=" + state);
	       return url.toString();
	 }
	 
	 // 카카오 회원탈퇴
	 public String goKaKaoSecession(HttpServletRequest req) {
		 Map<String,Object> resultMap = new HashMap<>();
		 String result = "";
		 try {
			 String access_token = loginService.getAccess_Token(req);
			 URL url = new URL(KaKaoLogin_Secession_URL);
			 HttpURLConnection conn = (HttpURLConnection) url.openConnection();
			 conn.setRequestMethod("POST");
			 conn.setRequestProperty("Authorization", "Bearer" + " " + access_token);
			 conn.setDoOutput(true);
			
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
		     result = (resultMap.containsKey("id")) ? "회원탈퇴가 성공적으로 완료되었습니다." : "회원탈퇴중 오류가 났습니다.";
						 
		 }catch(Exception ex) {
			 System.out.println(ex.getMessage());
		 }
		 return result;
	 }
	 
	 public boolean getKaKaoUpdateToken(HttpServletResponse resp, String refreshToken) {
		 	boolean result = false;
		    Map<String, Object> dataMap = new HashMap<>();
		    try {
		        URL url = new URL(KaKaoLogin_GetToken_URL);
		        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
		        conn.setRequestMethod("POST");
		        conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");
		        conn.setDoOutput(true);

		        String params = "client_id=" + KaKaoLogin_Client_ID +
		        				"&client_secret=" + KaKaoLogin_Client_Secret+
		        				"&grant_type=refresh_token" +
		                        "&refresh_token=" + refreshToken;
		        
		        try (OutputStream os = conn.getOutputStream()) {
		            byte[] input = params.getBytes("utf-8");
		            os.write(input, 0, input.length);
		        }

		        int responseCode = conn.getResponseCode();
		        InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? conn.getInputStream() : conn.getErrorStream();
		        result = (responseCode >= 200 && responseCode < 300) ? true : false;
		        
		        BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
		        StringBuilder response = new StringBuilder();
		        String inputLine;
		        while ((inputLine = in.readLine()) != null) {
		            response.append(inputLine);
		        }
		        in.close();

		        JSONObject jsonResponse = new JSONObject(response.toString());
		        dataMap = jsonResponse.toMap();
		        String newAccessToken = (String) dataMap.get("access_token");
		        String newRefreshToken = (dataMap.containsKey("refresh_token")) ? (String) dataMap.get("refresh_token") : refreshToken;
		        loginService.setTokenCookie(resp, newAccessToken, newRefreshToken);
		        
		    } catch (IOException e) {
		        e.printStackTrace();
		    }
		    return result;
		}
	 
	 public Long goKaKaoAccessTokenLogout(String access_token) {
		 Long id = null;
		 try {
			 URL url = new URL(KaKaoLogin_logout_URL);        
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        connection.setRequestMethod("POST");
		        connection.setRequestProperty("Authorization", "Bearer " + access_token);
		       
		        int responseCode = connection.getResponseCode();
		        InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? 
		                                  connection.getInputStream() : 
		                                  connection.getErrorStream();

		
		        BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
		        StringBuilder response = new StringBuilder();
		        String inputLine;
		        while ((inputLine = in.readLine()) != null) {
		            response.append(inputLine);
		        }
		        in.close();

		    
		        JSONObject jsonResponse = new JSONObject(response.toString());
		        Map<String, Object> jsonResponseMap = jsonResponse.toMap();

		        if (jsonResponseMap.containsKey("id")) {
		            id = (Long) jsonResponseMap.get("id");
		        }
		 }catch(Exception ex) {
			 System.out.println(ex.getMessage());
		 }
		 
		 return id;
	 }

	 
	 public Long goKaKaoLogout(Long user_id) {
		    Long id = null;
		    try {
		        // URL 설정
		        URL url = new URL(KaKaoLogin_logout_URL);        
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        connection.setRequestMethod("POST");
		        connection.setRequestProperty("Authorization", "KakaoAK " + KaKaoLogin_Admin_key);
		        connection.setDoOutput(true);

		        String params = "target_id_type=user_id" +
		                        "&target_id=" + user_id;

		        try (OutputStream os = connection.getOutputStream()) {
		            byte[] input = params.getBytes(StandardCharsets.UTF_8);
		            os.write(input, 0, input.length);
		        }


		        int responseCode = connection.getResponseCode();
		        InputStream inputStream = (responseCode >= 200 && responseCode < 300) ? 
		                                  connection.getInputStream() : 
		                                  connection.getErrorStream();

		
		        BufferedReader in = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
		        StringBuilder response = new StringBuilder();
		        String inputLine;
		        while ((inputLine = in.readLine()) != null) {
		            response.append(inputLine);
		        }
		        in.close();

		    
		        JSONObject jsonResponse = new JSONObject(response.toString());
		        Map<String, Object> jsonResponseMap = jsonResponse.toMap();

		        if (jsonResponseMap.containsKey("id")) {
		            id = (Long) jsonResponseMap.get("id");
		        }

		    } catch (IOException | JSONException | NullPointerException e) {
		        e.printStackTrace();
		    }

		    return id;
		}

	 
	 public Map<String, Object> getKaKaoAddress(Long user_id) {
		    Map<String, Object> addressMap = new HashMap<>();
		    try {
		        String params = "target_id_type=user_id&target_id=" + user_id;
		        URL url = new URL(KaKaoLogin_Address_URL + "?" + params);
		        
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        connection.setRequestMethod("GET");
		        connection.setRequestProperty("Authorization", "KakaoAK " + KaKaoLogin_Admin_key);  // 공백 확인
		        connection.setDoOutput(true);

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
		        Map<String, Object> jsonResponseMap = jsonResponse.toMap();

		        if (jsonResponseMap.containsKey("shipping_addresses")) {
		            Object shippingAddresses = jsonResponseMap.get("shipping_addresses");
		            if (shippingAddresses instanceof List) {
		                List<Map<String, Object>> addressList = (List<Map<String, Object>>) shippingAddresses;
		                
		                if (!addressList.isEmpty()) {
		                    Map<String, Object> primaryAddress = addressList.get(0);
		                    addressMap.putAll(primaryAddress); 
		                } else {
		                    System.out.println("배송지 정보가 없습니다.");
		                }
		            }
		        }

		    } catch (IOException e) {
		        e.printStackTrace();
		    }

		    return addressMap;
	}

	 
	public Map<String, Object> KaKaoRegistReady (String code,String state,String login) {
		Map<String, Object> dataMap = new HashMap<>();
		 try {
	            URL url = new URL(KaKaoLogin_Nid_URL);
	            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
	            connection.setRequestMethod("POST");
	            connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");
	            connection.setDoOutput(true);
	             
	            String params = "client_id=" + KaKaoLogin_Client_ID +
	                            "&client_secret=" + KaKaoLogin_Client_Secret +
	                            "&grant_type=authorization_code" +
	                            "&state=" + state +
	                            "&code=" + code +
	                            "&redirect_uri=http://localhost:8080/login/regist?login="+login;
	            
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
	            dataMap = jsonResponse.toMap(); // 맵으로 변환

	        } catch (IOException e) {
	            e.printStackTrace();
	        }
		
		return dataMap;
	}
	
	 public Map<String, Object> getKaKaoUserInfo(String accessToken, String token_type) {
		    Map<String, Object> userInfo = new HashMap<>();  
		    try {
		        URL url = new URL(KaKaoLogin_Me_URL);
		        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
		        
		        connection.setRequestMethod("GET");
		        connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");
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
		        if(jsonResponseMap.containsKey("kakao_account")) {
		        	userInfo = (Map<String, Object>) jsonResponseMap.get("kakao_account");
		        	userInfo.put("id", jsonResponseMap.get("id"));
		        }

		    } catch (IOException e) {
		        e.printStackTrace();
		    }
		    return userInfo;
	}
	 
	// 카카오페이 요청
	 public Map<String, Object> KaKaoPayConnect(String id, int size, MemberVO member) {
		 	Map<String, Object> responseMap = new HashMap<>();
			try {
				BooksVO bookVO = bookService.selectOneByBook(id);
				// 카카오페이 요청 URL
				URL address = new URL(KaKaoPay_Connect_URL);
				HttpURLConnection connection = (HttpURLConnection) address.openConnection();
				connection.setRequestMethod("POST");
				connection.setRequestProperty("Authorization", "SECRET_KEY " + KAKAOPAY_SECRET_KEY);
				connection.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
				connection.setDoOutput(true);

				// JSON 데이터 작성
				JSONObject param = new JSONObject();
				param.put("cid", KAKAOPAY_cid);
				param.put("partner_order_id", id);
				param.put("partner_user_id", member.getUSER_ID());
				param.put("item_name", bookVO.getTITLE());
				param.put("quantity", size);
				param.put("total_amount", bookVO.getPRICE() * size);
				param.put("tax_free_amount", 0);

				// param.put("approval_url","http://localhost:8080/");
				param.put("approval_url", "http://localhost:8080/book/paymentPage?id=" + id + "&size=" + size
						+ "&result=success" + "&order_id=" + id + "&user_id=" + member.getUSER_ID() + "&payMethod=K");

				param.put("fail_url", "http://localhost:8080/book/paymentPage?result=fail");
				param.put("cancel_url", "http://localhost:8080/book/paymentPage");

				// 데이터 전송
				OutputStream output = connection.getOutputStream();
				output.write(param.toString().getBytes("UTF-8"));
				output.flush();
				output.close();

				int resultCode = connection.getResponseCode();
				InputStream input = (resultCode >= 200 && resultCode < 300) ? connection.getInputStream()
						: connection.getErrorStream();

				// 응답 처리
				BufferedReader reader = new BufferedReader(new InputStreamReader(input, "UTF-8"));
				StringBuilder response = new StringBuilder();
				String line;
				while ((line = reader.readLine()) != null) {
					response.append(line);
				}

				// 응답을 JSON 객체로 변환
				JSONObject jsonResponse = new JSONObject(response.toString());
				responseMap = jsonResponse.toMap();
				responseMap.put("status", true);

			} catch (Exception e) {
				e.printStackTrace();
				responseMap.put("status", false);
				responseMap.put("message", e.getMessage());
			}

			return responseMap;
	 }
	 
	public Map<String, Object> KaKaoReFund(PurChaseVO vo) {
		Map<String, Object> responseMap = new HashMap<>();
		try {
			URL address = new URL(KAKAOPAY_REFUND_URL);
			HttpURLConnection connection = (HttpURLConnection) address.openConnection();
			connection.setRequestMethod("POST");
			connection.setRequestProperty("Authorization", "SECRET_KEY " + KAKAOPAY_SECRET_KEY);
			connection.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
			connection.setDoOutput(true);
			
			// JSON 데이터 작성
			JSONObject param = new JSONObject();
			param.put("cid", KAKAOPAY_cid);
			param.put("tid", vo.getTID());
			param.put("cancel_amount", vo.get총가격());
			param.put("cancel_tax_free_amount", 0);
			
			// 데이터 전송
			OutputStream output = connection.getOutputStream();
			output.write(param.toString().getBytes("UTF-8"));
			output.flush();
			output.close();

			int resultCode = connection.getResponseCode();
			
			InputStream input = (resultCode >= 200 && resultCode < 300) ? connection.getInputStream()
					: connection.getErrorStream();

			// 응답 처리
			BufferedReader reader = new BufferedReader(new InputStreamReader(input, "UTF-8"));
			StringBuilder response = new StringBuilder();
			String line;
			while ((line = reader.readLine()) != null) {
				response.append(line);
			}

			// 응답을 JSON 객체로 변환
			JSONObject jsonResponse = new JSONObject(response.toString());
			responseMap = jsonResponse.toMap();
			 if (responseMap.containsKey("amount")) {
	             responseMap.put("refund_result", "success");
	         }
			 if (responseMap.containsKey("error_message")) {
	             responseMap.put("refund_result", "fail");
	         }
			
		}catch(Exception ex) {
			responseMap.put("message", ex.getMessage());
			responseMap.put("refund_result", "fail");
		}finally {
			responseMap.put("result", "refund");
		}
		return responseMap;
	}
	

	public boolean checkPaymentStatus(String pg_token,String tid,String order_id,String user_id) throws IOException {
        URL address = new URL(KAKAOPAY_URL);
		HttpURLConnection connection = (HttpURLConnection) address.openConnection();
		connection.setRequestMethod("POST");
        connection.setRequestProperty("Authorization", "SECRET_KEY " + KAKAOPAY_SECRET_KEY);
        connection.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        connection.setDoOutput(true);
        
        JSONObject param = new JSONObject();
        param.put("cid", KAKAOPAY_cid);
        param.put("pg_token", pg_token);
        param.put("tid", tid);
        param.put("partner_order_id", order_id);
        param.put("partner_user_id", user_id);
        
        OutputStream output = connection.getOutputStream();
        output.write(param.toString().getBytes("UTF-8"));
        output.flush();
        output.close();
        
        int resultCode = connection.getResponseCode();
        InputStream input = (resultCode >= 200 && resultCode < 300) ? connection.getInputStream() : connection.getErrorStream();
     
        // 응답 처리
        BufferedReader reader = new BufferedReader(new InputStreamReader(input, "UTF-8"));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            response.append(line);
        }
        JSONObject jsonResponse = new JSONObject(response.toString()); // 이건 언젠가 쓸때가 있을때 쓸것
        if (resultCode == 200) {
            return true;
        } else {
            return false;
        }
	}


}
