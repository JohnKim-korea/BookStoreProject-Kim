<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<script>
$(document).ready(function(){
	var result = "${result}";
	if (result == 'success') {
	    opener.location.reload();
	}
	if (result == 'refund') {
	    opener.location.reload();
	}
	
    $(window).on('beforeunload', function() {
        deleteCookieName("tid");
    });
});

function deleteCookieName(name){
    document.cookie = name + "=; Max-Age=0; path=/;";
}

function closeWindow() {
	window.close();
}
</script>

<div class="pay-content">
    <h1 class="pay-h1">결제 상태</h1>
    
    <c:choose>
        <c:when test="${result == 'success'}">
            <div class="payment-status success">
                <div class="status-header">
                    <span class="status-icon success-icon"></span>
                    <h3 class="pay-h3">결제 성공!</h3>
                </div>
                <p class="status-message">감사합니다. 결제가 정상적으로 처리되었습니다.</p>
                <p class="status-detail">${dataMap.bsuccess}</p>
            </div>
        </c:when>

       
        <c:when test="${result == 'fail'}">
            <div class="payment-status fail">
                <div class="status-header">
                    <span class="status-icon fail-icon"></span>
                    <h3 class="pay-h3">결제 실패!</h3>
                </div>
                <p class="status-message">결제에 실패하였습니다. 다시 시도해주세요.</p>
                <c:if test="${not empty dataMap.error}">
                    <p class="error-detail">결제 실패 사유: ${dataMap.error}</p>
                </c:if>
            </div>
        </c:when>

       
        <c:when test="${result == 'cancel'}">
            <div class="payment-status cancel">
                <div class="status-header">
                    <span class="status-icon cancel-icon"></span>
                    <h3 class="pay-h3">결제 취소!</h3>
                </div>
                <p class="status-message">결제가 취소되었습니다. 결제를 다시 시도해주세요.</p>
            </div>
        </c:when>
        
         <c:when test="${result == 'refund'}">
            <div class="payment-status cancel">
                <div class="status-header">
                    <span class="status-icon refund-icon"></span>
                    <h3 class="pay-h3">
                    <c:if test="${dataMap.refund_result eq 'success'}">
                    	환불완료
                    </c:if>
                     <c:if test="${dataMap.refund_result eq 'fail'}">
                     	환불실패
                     </c:if>
                    </h3>
                </div>
                <p class="status-message">
                	 <c:if test="${dataMap.refund_result eq 'success'}">
                    	환불이 완료되었습니다.
                    </c:if>
                     <c:if test="${dataMap.refund_result eq 'fail'}">
                     	환불이 실패하였습니다.
                     </c:if>
                </p>
            </div>
        </c:when>

        
        <c:otherwise>
            <div class="payment-status unknown">
                <div class="status-header">
                    <span class="status-icon unknown-icon"></span>
                    <h3 class="pay-h3">알 수 없는 상태입니다.</h3>
                </div>
                <p class="status-message">결제 관련 문의는 고객센터에 연락주세요.</p>
            </div>
        </c:otherwise>
    </c:choose>

    <div class="paybtn-container">
        <button class="paybtn" onclick="closeWindow()">확인</button>
    </div>
</div>



    