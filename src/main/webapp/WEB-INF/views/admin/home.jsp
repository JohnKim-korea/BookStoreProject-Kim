<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
 
<script>

</script>
<div class="container">
   <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>사용자 정보</span>
            <button id="toggleBtn" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody" aria-expanded="true" aria-controls="widgetBody">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        <div id="widgetBody" class="collapse show">
            <div class="widget-content">
	             <div class="clearfix">
		            <div class = "float-left">
		              이름:  ${adminUserVO['name']}
		            </div>
		             <div class="float-right col-md-3">
		            	등록일 :  <fmt:formatDate value="${adminUserVO['등록일']}" pattern="yyyy-MM-dd" />            	
		            </div>	            
		            <div class = "text-center col-md-10">
		              <c:choose>
		              	<c:when test="${'ROLE_시스템관리자' eq adminUserVO['권한']}">
		              		권한 : 시스템관리자
		              	</c:when>
		              	<c:when test="${'ROLE_일반관리자' eq adminUserVO['권한']}">
		              		권한 : 일반관리자
		              	</c:when>
		              	<c:otherwise>권한 : 기타</c:otherwise>
		              </c:choose>	              
		            </div>
		        </div>    
            </div>
        </div>
    </div>
    
    
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>최근 기록</span>
            <button id="toggleBtn" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody2" aria-expanded="true" aria-controls="widgetBody">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        <div id="widgetBody2" class="collapse show">
            <div class="widget-content">
	             <div class="clearfix">
			         <div class="w-100 AdminLog-custom font-large">
					    <c:if test="${empty dataList}">
					        <p class="font-large-notFound">최근 사용된 기록이 없습니다.</p>
					    </c:if>	          
					    <c:if test="${not empty dataList}">
						    <div class="log-container">
						        <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
						            <div class="log-item">
					
						                <span class="log-date"><fmt:formatDate value="${item['등록일']}" pattern="yyyy년MM월dd일 HH시mm분ss초" /></span>: =>
						                <span class="log-role">
						                    <c:choose>
						                        <c:when test="${'ROLE_시스템관리자' eq item['권한']}">시스템관리자</c:when>
						                        <c:when test="${'ROLE_일반관리자' eq item['권한']}">일반관리자</c:when>
						                        <c:otherwise>기타</c:otherwise>
						                    </c:choose>
						                </span>
						                <span class="log-name">(${item['이름']})님이</span>
						                <span class="log-location">${item['위치']}</span>에서
						                <span class="log-action">${item['내용']} ${item['액션']}</span>
						                <c:if test="${'y' eq item['성공여부']}">했습니다.</c:if>
						                <c:if test="${'y' ne item['성공여부']}">하지 못했습니다.</c:if>
						            </div>
						        </c:forEach>
						    </div>
						</c:if>
					</div>
		        </div>    
            </div>
        </div>
    </div>
    
</div>


