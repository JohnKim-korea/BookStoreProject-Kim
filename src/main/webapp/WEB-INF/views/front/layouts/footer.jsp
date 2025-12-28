<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    


<div class="container">
   <span style = "color: white !important;" class="text-muted">
     <img alt="도서로고" src="<c:url value='/resources/front/images/bookLogo.png'/>" width="50" height="30">
   	 2024 도서 판매 사이트
   </span> 
</div>

<script src="<c:url value='/resources/front/js/footer.js'/>"></script>

<script>
function deleteLayer(){
	$('#cancelButton').click(function() {
		 $('#confirmCancelLayer').hide();
		 $('#cancelButton').off('click');
	});
	return false;
}


function goKakaoPay(){
	$('#purChaseModal').modal('hide');
	var bookID = $("#bookID").val();
	var totalSize = $("#totalSize").val();
	var size = $("#size").val();
	var csize = parseInt(size, 10);
	var ctotalSize = parseInt(totalSize, 10);
	/* console.log("csize : ",csize);
	console.log("ctotalSize : ",ctotalSize);
	console.log("result : ",csize > ctotalSize);
	return false; */
	if (csize > ctotalSize) {
   	  $("#confirmationLayer").show();
      $('#confirmationLayer p').text("구매수량이 물량보다 많습니다.");
      
         $('#confirmButton').click(function () {
             $('#confirmationLayer').hide();
             $('#confirmationLayer p').text("");
             $('#confirmButton').off('click');
         });
         
       return false;
   }
	
	$.ajax({
	    url: '/book/goKaKaoPay',
	    method: 'GET',
	    data: { id: bookID, size: size},
	    success: function (data) {
	        console.log("data:", data); // 전체 데이터 확인
	        if (data.status) {
	            var url = data.next_redirect_pc_url;
	            var tid = data.tid;
	            setCookie("tid",tid,1);
	            window.open(url, "_blank", "width=600,height=500,resizable=yes");
	        } else {
	            alert("URL not found in response.");
	        }
	    },
	    error: function (error) {
	        console.error("Error:", error);
	        alert("An error occurred. Check console for details.");
	    }
	});

}

function goPurChaseList(){
	$('#purChaseModal').modal('hide');
    location.href="${pageContext.request.contextPath}/myPage/getPurChaseList";
}

function resetSizeWhenModalClosed() {
    /* const sizeInput = document.querySelector('#size'); */
    $('#purChaseModal #size').val(1);
    /* sizeInput.value = 1; */ 
}


function goPurchase(){
	$('#purChaseModal').modal('hide');
	var bookID = $("#bookID").val();
	var totalSize = $("#totalSize").val();
	var size = $("#size").val();
	var csize = parseInt(size, 10);
	var ctotalSize = parseInt(totalSize, 10);
	if (csize > ctotalSize) {
   	  $("#confirmationLayer").show();
      $('#confirmationLayer p').text("구매수량이 물량보다 많습니다.");
         $('#confirmButton').click(function () {
        	 $('#confirmationLayer p').text("");
             $('#confirmationLayer').hide();
             $('#confirmButton').off('click');
         });
       return false;
   }
	
	
	  $.ajax({
          url: '/book/bookPurchase',
          method: 'POST',
          data: { id: bookID, size: size },
          success: function (data) {
        	  $("#confirmationLayer").show();
        	  $(".confirmation-layer-content").css('width','600px');
        	  $(".confirmation-layer").css('top','80%');
        	  $(".confirmation-layer").css('left','80%');
        	  $('#confirmationLayer p').html(data.error || data.success.replace(/\n/g, "<br>"));
              
              $('#confirmButton').click(function() {
                  $('#confirmationLayer').hide();
                  $('#confirmationLayer p').text("");
                  $('#confirmButton').off('click'); // 이벤트 핸들러 제거
                  location.reload();
              });	  
        	  
          },
          error: function () {
              alert('구매 오류');
          }
      });
	  
	
}
</script>

<div id="confirmationLayer" class="confirmation-layer" style = "z-index: 2000;">
    <div class="confirmation-layer-content">
        <p></p>
        <button id="confirmButton">확인</button>
    </div>
</div>

<div id="confirmCancelLayer" class="confirmation-layer">
    <div class="confirmation-layer-content">
        <p></p>
        <button id="confirmButton2">확인</button>
        <button id="cancelButton">취소</button>
    </div>
</div>

<!-- 구매내역 뷰 모달 -->
<div class="modal fade" id="purChaseHistoryModal" tabindex="-1" role="dialog" aria-labelledby="purChaseHistoryModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 id="bookModalLabel" style="color: #555 !important; font-size: 1.5rem;">
                    구매내역-<span id="p-id"></span>번
                </h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div style="display: flex; justify-content: center; align-items: center;">
                    <!-- 이미지 사이즈 줄이기 -->
                    <img src="" alt="구매 도서 이미지" id="purChaseImage" class="img-fluid mb-3" style="max-width: 150px; height: auto;">
                </div>
	              <div>
				    <!-- 구매 정보 내용 정렬 -->
				    <h5 id="p-btitle" style="font-weight: bold; text-align: center;"></h5>
				    
				    <p style="text-align: center; margin-bottom: 10px;">
				        <strong>시리얼넘버:</strong> <span id="p-isbn"></span>
				    </p>
				    
				    <p style="text-align: center; margin-bottom: 10px;">
				        <strong>구매자:</strong> <span id="p-name"></span>  
				        <strong style="margin-left: 10px;">전화번호:</strong> <span id="p-phone"></span>
				    </p>
				    
				    <p style="text-align: center; margin-bottom: 10px;">
				        <strong>구매일시:</strong> <span id="p-date"></span>
				        <strong style="margin-left: 10px;">접수여부:</strong> <span id="p-reicpt"></span>
				    </p>
				    
				    <p style="text-align: center; margin-bottom: 10px;">
				        <strong>수량:</strong> <span id="p-size"></span>
				        <strong style="margin-left: 10px;">총 가격:</strong> 
				        <span id="p-total" style="font-weight: bold; color: #333; margin-right: 5px;"></span>
				    </p>
				</div>
       
                <div id="problem-section" style="display: none;">
                    <p>
                        <strong>원인:</strong> <span id="p-problem"></span>
                    </p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">닫기</button>
            </div>
        </div>
    </div>
</div>






<!-- 구매 뷰 모달 -->
<div class="modal fade" id="purChaseModal" tabindex="-1" role="dialog" aria-labelledby="purChaseLabel" aria-hidden="true" data-backdrop="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <!-- 모달 헤더 -->
            <div class="modal-header">
                <h5 id="purChaseLabel">책 구매</h5>
                <button type="button" onclick="resetSizeWhenModalClosed();" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <!-- 모달 본문 -->
            <div class="modal-body" style="display: flex; flex-direction: column; justify-content: center; align-items: center;">
                <!-- 책 정보 -->
                <div class="form-group">
                    <input type="hidden" id="bookID" name="bookID">
                    <input type="hidden" id="totalSize">
                    <p id="bookTitle" class="book-title-text"></p>
                    <div style="display: flex; align-items: center;">
                        <input type="number" id="size" name="size" class="form-control quantity" min="1" value="1" style="width: 80px; margin-right: 5px;">
                        <span>개</span>
                    </div>
                </div>
            </div>
            <!-- 모달 푸터 -->
            <div class="modal-footer" style="display: flex; justify-content: center; align-items: center;">
                <!-- 구매 버튼 -->
                <div>
                     <!-- 카카오페이 버튼 -->
				    <button type="button" onclick="goKakaoPay();" class="btn btn-primary" style="background-color: #ffeb3b; color: black;">
				        <i class="fas fa-credit-card" style="margin-right: 5px; font-size: 1.2em; color: black;"></i>카카오페이
				    </button>			    
				     <button type="button" onclick="goPurChaseList();" class="btn" style = "background-color:#ff6347; color: white;" onclick="window.close()">
				     	구매내역
				     </button>
				    <!-- 네이버페이 버튼 -->
				   <!--  <button type="button" onclick="goNaverPay();" class="btn btn-primary" style="background-color: #03c75a;">
				        <i class="fas fa-credit-card" style="margin-right: 5px; font-size: 1.2em; color: white;"></i>네이버페이
				    </button> -->
                </div>
            </div>
        </div>
    </div>
</div>



<!--도서 뷰 모달 -->
<div class="modal fade" id="bookModal" tabindex="-1" role="dialog" aria-labelledby="bookModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 id="bookModalLabel" style = "color: #555 !important; font-size: 1.5rem;">책 정보</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
            	<div style="  display: flex; justify-content: center; align-items: center;">
                <img src="" alt="도서 이미지" id="modalImage" class="img-fluid mb-3">
                </div>
                <h5 id="modalTitle" style = "color:black;"></h5>
                
                <!-- 구분 섹션 -->
                <p><strong>구분:</strong> <span id="modal-gubun"></span> → <span id="modal-gubun2"></span> → <span id="modal-gubun3"></span></p>
                <p><strong>시리얼넘버:</strong> <span id="modal-isbn"></span></p>
                <p><strong>저자:</strong> <span id="modal-author"></span></p>
                <p><strong>수량:</strong> <span id="modal-size"></span></p>
                <p><strong>가격:</strong> <span id="modal-price"></span></p>
                <p><strong>출판사:</strong> <span id="modal-publisher">  </span> <strong>출판일:</strong> <span id="modal-date"></span></p>
                
                <p id="modal-description"></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">닫기</button>
            </div>
        </div>
    </div>
</div>





