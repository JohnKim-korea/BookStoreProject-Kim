<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!-- CSS -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400&family=Roboto&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="<c:url value='/resources/front/css/frontStyle.css'/>">
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">


<!-- Swiper CSS -->
<link rel="stylesheet" href="https://unpkg.com/swiper/swiper-bundle.min.css" />


<!-- JavaScript -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<!-- <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script> -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<!-- Swiper JS -->
<script src="https://unpkg.com/swiper/swiper-bundle.min.js"></script>

<!-- icon -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<!-- Summernote CSS & JS -->
<script src="<c:url value='/resources/admin/summernote/summernote.min.js'/>"></script>
<script src="<c:url value='/resources/admin/summernote/lang/summernote-ko-KR.js' />"></script>
<link href="<c:url value='/resources/admin/summernote/summernote.min.css'/>" rel="stylesheet">


<script>
$(document).ready(function() {
	 	var member = "${member}";
	 	if (!member) {
	 		deleteCookieName("access_token");
	 		deleteCookieName("refresh_token");
	 		deleteCookieName("shoppingCart"); // 장바구니
	 		deleteCookieName("tid");
	    } // 맴버가 없으면 해당쿠키 삭제
	    
	 	var message = "${message}";
		if(message){
			$("#confirmationLayer").show();
		    $('#confirmationLayer p').text(message);
		    $('#confirmButton').click(function() {
		       $('#confirmationLayer').hide();
		       $('#confirmationLayer p').text("");
		       $('#confirmButton').off('click');
		     });	  
		}	
		
		// 해당 버튼 클릭시 구매갯수 1로 초기화
		 $('#confirmButton').click(function () {
			 resetSizeWhenModalClosed();
		 });
	   
	    
		var searchGubun = "${searchVO['gubun']}";
	    var searchGubun2 = "${searchVO['gubun2']}";
	    var searchGubun3 = "${searchVO['gubun3']}";
	    var searchQuery = encodeURIComponent("${searchVO['searchQuery']}");
	    var searchQ = encodeURIComponent("${searchVO['q']}");
	    

	    $("input[name='gubun']").on("click", function() {
	        var checkGubun = $(this).val(); 
	        var url = "<c:url value='/book/bookList'/>?gubun=" + checkGubun + "&pageUnit="+"${searchVO['pageUnit']}"; 
	        if (checkGubun === searchGubun) {
	            url = url.replace("gubun=" + checkGubun, ""); 
	        }
	        location.href = url;                     
	    });

	    $("input[name='gubun2']").on("click", function() {
	        var checkGubun2 = $(this).val(); 
	        var url = "<c:url value='/book/bookList'/>?gubun=" + searchGubun + "&gubun2=" + checkGubun2 + "&pageUnit="+"${searchVO['pageUnit']}"; 
	        if (checkGubun2 === searchGubun2) {
	            url = url.replace("&gubun2=" + checkGubun2, ""); 
	        }
	        location.href = url;                     
	    });

	    $("input[name='gubun3']").on("click", function() {
	        var checkGubun3 = $(this).val(); 
	        var url = "<c:url value='/book/bookList'/>?gubun=" + searchGubun + "&gubun2=" + searchGubun2 + "&gubun3=" + checkGubun3 + "&pageUnit="+"${searchVO['pageUnit']}"; 
	        if (checkGubun3 === searchGubun3) {
	            url = url.replace("&gubun3=" + checkGubun3, "");
	        }
	        location.href = url;                     
	    });	
	 

	 $('#pageUnit').change(function(){
	        var selectValue = $(this).val();
	        location.href = "${currentURI}?pageUnit=" + selectValue;
	 });
	 
	 console.log(getCookie("shoppingCart"));
	 
	   
	    $('#bookModal').on('show.bs.modal', function (event) { // 책 상세보기
	        var button = $(event.relatedTarget);
	        var bookId = button.data('id'); 
	        $.ajax({
	            url: '/book/bookView',
	            method: 'GET',
	            data: { id: bookId },
	            success: function (data) {
	            	var pub_date = new Date(data.pub_DATE);
	            	$('#modalTitle').text(data.title);
	            	$('#modal-gubun').text(data.gubun);
	            	$('#modal-gubun2').text((data.gubun2)?data.gubun2:'미정');
	            	$('#modal-gubun3').text((data.gubun3)?data.gubun3:'미정');
	            	$('#modal-isbn').text(data.isbn);
	            	$('#modal-author').text(data.author);
	            	$('#modal-size').text(data['수량']+'개');
	            	$('#modal-price').text(data.price.toLocaleString() + '원'); 
	            	$('#modal-publisher').text(data.publisher);
	            	$('#modal-date').text(pub_date.getFullYear() + '-' + (pub_date.getMonth() + 1) + '-' + pub_date.getDate()); 
	            	$('#modal-description').text(data.description);

	            	if (data.imgname) {
	            	    $('#modalImage').attr('src', "/images/" + data.imgname);
	            	} else {
	            	    $('#modalImage').attr('src', "<c:url value='/resources/front/images/noImage.png'/>");
	            	}

	            },
	            error: function () {
	                alert('책 정보를 불러오는 데 실패');
	            }
	        });
	    });
	    
	    
	    var member = "${member}";
	    
	    document.getElementById("swr").addEventListener("change", function () {
	        document.getElementById("swr").value = this.checked ? "true" : "false";
	        if (!this.checked) {
	            $("input[name='searchQuery']").val('');
	        }
	    });
	    $("#swr").val("${searchVO['swr']}");
	    if ("${searchVO['swr']}" == "true") {
	        $("#swr").prop("checked", true);
	    } else {
	        $("#swr").prop("checked", false);
	    }
	       
	 
});

function handlePageChange(param) {
    const pageInput = $("#goPage").val();
    var page = pageInput;
    var totalPage = parseInt("${searchVO['totalPage']}");
    
    if (page > totalPage) {
        page = totalPage;
    }
    if (page && !isNaN(page) && page >= 1) {  
        location.href = "?page=" + page + "&" + param;
    }
}
// 장바구니에 담기
function shoppingCart(id) {
    var name = "shoppingCart";
    var initialCart = [];

    if (getCookie(name) !== null) {
        initialCart = JSON.parse(getCookie(name));
        if (!initialCart.includes(id)) {
            initialCart.push(id);
        }
    } else {
        initialCart = [id];
    }
    
    $("#confirmationLayer").show();
	$('#confirmationLayer p').text("장바구니에 추가 했습니다.");
    
    $('#confirmButton').click(function() {
        $('#confirmationLayer').hide();
        $('#confirmationLayer p').text("");
        $('#confirmButton').off('click');
    });	  
    
    setCookie(name, JSON.stringify(initialCart), 1);
}


function setCookie(name, value, days) {
    let expires = "";
    if (days && days > 0) {
        const date = new Date();
        date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
        expires = "; expires=" + date.toUTCString();
    }
    document.cookie = name + "=" + encodeURIComponent(value) + expires + "; path=/";
}

function deleteCookie(id) {
    var name = "shoppingCart";
    var value = getCookie(name);   
    if (value) {
        var cartItems = JSON.parse(value);
        
        cartItems = cartItems.filter(item => item !== id);
        
        if (cartItems.length > 0) {
            setCookie(name, JSON.stringify(cartItems), 1);
        }
        
       	if(cartItems.length <= 0){
        	document.cookie = name + "=; Max-Age=0; path=/;";
       	}
       	
        $("#confirmationLayer").show();
    	$('#confirmationLayer p').text("장바구니에서 삭제되었습니다.");
        
        $('#confirmButton').click(function() {
            $('#confirmationLayer').hide();
            $('#confirmationLayer p').text("");
            $('#confirmButton').off('click');
            location.reload();
        });	  
    } else {
        console.log("쿠키가 존재하지 않습니다.");
    }
}

function deleteCookieName(name) {
    document.cookie = name + "=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/";
}


function getCookie(name) {
    const cookies = document.cookie.split("; ");
    for (let cookie of cookies) {
        const [cookieName, cookieValue] = cookie.split("=");
        if (cookieName === name) {
            return decodeURIComponent(cookieValue);
        }
    }
    return null;
}

function Logout (sign){
	var url = location.href;
	$("input[name='url']").val(url);
	$("#logoutForm").submit();
}

function goBookSearch(){
    var swr = $("#swr").val();
    var qw = $("#qw").val();

    if(swr == 'true'){
        if(qw == ""){
            $("#confirmationLayer").show();
            $('#confirmationLayer p').text("결과 내 검색을 이용하기 위해선 검색 선택자을 선택해주세요");
            $("#qw").focus(); 

            $('#confirmButton').click(function() {
                $('#confirmationLayer').hide();
                $('#confirmationLayer p').text("");
                $('#confirmButton').off('click');
            });

            return false;
        } else {
            return true; 
        }
    }
    return true;
}

</script>

<form id="logoutForm" action="<c:url value='/login/logout' />" method="POST" style="display:none;">
    <input type="hidden" name="url" value="" />
</form>
