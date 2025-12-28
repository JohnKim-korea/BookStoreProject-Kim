<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>


<script>
$(document).ready(function() {
    $('#gubun').val("${searchVO['gubun']}").prop('selected',true);
 	var gubun_s = "${searchVO['gubun']}"
    var gubun2_s = "${searchVO['gubun2']}";
    var gubun3_s = "${searchVO['gubun3']}"
    
    $("#gubun").change(function() { // 처음 대분류를 바꿨을때
    	var gubun = $(this).val();
    	if(gubun == ""){
    		$("#gubun2").prop("disabled", true);
    		$("#gubun3").prop("disabled", true);
    	}else{
    		$("#gubun2").prop("disabled", false);	
    		$("#gubun3").prop("disabled", false);
    	}
        getGubun2List(gubun);
        $("#gubun3").empty();
        $("#gubun2").change(function() {
        	$("#gubun3").prop("disabled", false);
        	var gubun2 = $(this).val();
            getGubun3List(gubun,gubun2);
        });     
    });
    
    $("#gubun2").change(function() { // 중분류만 바꿨을때
    	$("#gubun3").prop("disabled", false);
    	var gubun = $("#gubun").val();
    	var gubun2 = $(this).val();
        getGubun3List(gubun,gubun2);
    });   
    
    
    if(gubun_s != null && gubun_s != ""){
    	$("#gubun2").prop("disabled", false);
    	getGubun2List(gubun_s);       
    }else{
    	$("#gubun2").prop("disabled", true);
    }
    
    if(gubun_s != null && gubun_s != "" && gubun2_s != null && gubun2_s != ""){
    	$("#gubun3").prop("disabled", false);
    	getGubun3List(gubun_s,gubun2_s);       
    }else{
    	$("#gubun3").prop("disabled", true);
    }
    
});

function getGubun2List(gubun) {
    $.ajax({
        type: "GET",
        url: "/admin/store/getGubun2List",
        data: { gubun: gubun },
        dataType: "json",
        success: function(data) {
        	var html = "";
            html += '<option value="">전체</option>';
            for (var i = 0; i < data.length; i++) {
                html += '<option value="' + data[i] + '">' + data[i] + '</option>';
            }
            $("#gubun2").empty();
            $("#gubun2").html(html);
            $("#gubun2").val("${searchVO['gubun2']}");
        },
        error: function(xhr, status, error) {       
            console.log(xhr.status + " : " + status + " : " + error);
        }
    });
}
	
	
function getGubun3List(gubun,gubun2) {
    $.ajax({
        type: "GET",
        url: "/admin/store/getGubun3List",
        data: { gubun: gubun,
        		gubun2: gubun2
        },
        dataType: "json",
        success: function(data) {
        	var html = "";
            html += '<option value="">전체</option>';
            for (var i = 0; i < data.length; i++) {
                html += '<option value="' + data[i] + '">' + data[i] + '</option>';           
            }
            
            $("#gubun3").empty();
            $("#gubun3").html(html);
            $("#gubun3").val("${searchVO['gubun3']}");
        },
        error: function(xhr, status, error) {       
        	 console.log(xhr.status + " : " + status + " : " + error);
        }
    });
}	
</script>

<div class="container">
<form  id= "statExcelDownload" method="post" action="/admin/stat/excelDownload" style="display: none;"> <!-- 통계다운로드 -->
		<input type="hidden" name="mode" id="mode" value="">
		<input type="hidden" name="gubun" value="${searchVO.gubun}">
		<input type="hidden" name="gubun2" value="${searchVO.gubun2}">
		<input type="hidden" name="gubun3" value="${searchVO.gubun3}">
</form>

<div class="widget-box border mx-auto width-custom">
		<div class="widget-title d-flex justify-content-between align-items-center">
			<span>통계 조건</span>
			<button id="toggleBtn1" class="btn btn-link" data-toggle="collapse"
				data-target="#widgetBody1" aria-expanded="true"
				aria-controls="widgetBody1">
				<i class="fas fa-chevron-up"></i>
			</button>
		</div>	
		<div id="widgetBody1" class="collapse show">
			<div class="widget-content">
				<div class="clearfix text-center">
					<form id="searchForm" action="/admin/stat/storeStat" method="get" class="form-inline">
					    
					     	<label class=" col-form-label mr-2"><i class="fas fa-book mr-2"></i> 대분류 :</label>
					     	<select class="mr-3" id="gubun" name="gubun" style="width: 8%;">
							    <option value="">전체</option>
							    <c:forEach items="${gubunList}" var="gubun">
						            <option value="${gubun}">${gubun}</option>
						        </c:forEach>
							</select>
					     	
					     	<label class=" col-form-label mr-2"><i class="fas fa-book-open mr-2"></i> 중분류 :</label>
					     	<select class="mr-3" id="gubun2" name="gubun2" style="width: 10%;" disabled="disabled"></select>
					     	
					     	<label class=" col-form-label mr-2"><i class="fas fa-list-alt mr-2"></i> 세분류 :</label>
					     	<select class="mr-3" id="gubun3" name="gubun3" style="width: 10%;" disabled="disabled"></select>
					     
				
						<button type="submit" class="btn btn-primary mr-2 btn-sm">통계보기</button>
						<button type="button" class="btn btn-info btn-sm" onclick="statExcelDownload('자료현황')">
						    <i class="fas fa-file-excel"></i> 엑셀다운로드
						</button>
					</form>				
				</div>
			</div>
		</div>
</div>
<div >	
	<canvas id="myChart" style="height: 400px; width: 100%;"></canvas>
</div>
<script defer>
	document.addEventListener('DOMContentLoaded', function() {
	    var ctx = document.getElementById('myChart').getContext('2d');
	    var myChart = new Chart(ctx, {
	        type: 'bar',
	        data: {
	            labels: [
	                <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                	"${item['DATA']}"
	                    <c:if test="${!rowStatus.last}">,</c:if>
	                </c:forEach>
	            ],
	            datasets: [{
	                label: '건수',
	                data: [
	                    <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                        ${item['CNT']}
	                        <c:if test="${!rowStatus.last}">,</c:if>
	                    </c:forEach>
	                ],
	                backgroundColor: [
	                    <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                        <c:choose>
	                            <c:when test="${rowStatus.count % 5 == 0}">"rgba(255, 99, 132, 0.2)"</c:when>
	                            <c:when test="${rowStatus.count % 5 == 1}">"rgba(54, 162, 235, 0.2)"</c:when>
	                            <c:when test="${rowStatus.count % 5 == 2}">"rgba(255, 206, 86, 0.2)"</c:when>
	                            <c:when test="${rowStatus.count % 5 == 3}">"rgba(75, 192, 192, 0.2)"</c:when>
	                            <c:when test="${rowStatus.count % 5 == 4}">"rgba(153, 102, 255, 0.2)"</c:when>
	                        </c:choose>
	                        <c:if test="${!rowStatus.last}">,</c:if>
	                    </c:forEach>
	                ],
	                borderColor: [
	                    <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                        <c:choose>
	                            <c:when test="${rowStatus.count%5 == 0}">"rgba(255, 99, 132, 1)"</c:when>
	                            <c:when test="${rowStatus.count%5 == 1}">"rgba(54, 162, 235, 1)"</c:when>
	                            <c:when test="${rowStatus.count%5 == 2}">"rgba(255, 206, 86, 1)"</c:when>
	                            <c:when test="${rowStatus.count%5 == 3}">"rgba(75, 192, 192, 1)"</c:when>
	                            <c:when test="${rowStatus.count%5 == 4}">"rgba(153, 102, 255, 1)"</c:when>
	                        </c:choose>
	                        <c:if test="${!rowStatus.last}">,</c:if>
	                    </c:forEach>
	                ],
	                borderWidth: 1
	            }]
	        },
	        options: {
	            maintainAspectRatio: false,
	            scales: {
	                yAxes: [{
	                    ticks: {
	                        beginAtZero: true
	                    }
	                }]
	            },
	            plugins: {
	                datalabels: {
	                    color: 'black',
	                    anchor: 'end',
	                    align: 'end',
	                    offset: -5,
	                    display: function(context) {
	                        return true;
	                    },
	                    font: {
	                        weight: 'bold'
	                    },
	                    formatter: function(value, context) {
	                    	return value; 
	                    }
	                }
	            }
	        }
	    });
	});
</script>


<div class="widget-box border mx-auto width-custom">
    <div class="widget-title d-flex justify-content-between align-items-center">
        <span>자료 건수</span>
        <div class="data-count col-10 mr-5">전체건수: (${totalCount}건)</div>
        <button id="toggleBtn2" class="btn btn-link" data-toggle="collapse"
            data-target="#widgetBody2" aria-expanded="true"
            aria-controls="widgetBody2">
            <i class="fas fa-chevron-up"></i>
        </button>
    </div>

    <div id="widgetBody2" class="collapse show">
        <div class="widget-content mh-300">
            <div class="clearfix">
                <!-- 테이블 시작 -->
                <table class="table table-striped table-bordered">
                    <thead>
                        <tr class="text-center" style = "background-color: #80adff;">
                            <th>자료</th>    
                            <th>건수</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set value="0" var="rowTotal" />
                        
                        <c:if test="${not empty dataList}">
                            <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
                                <tr class="text-center">
                                    <td>${item['DATA']}</td>
                                    <td><fmt:formatNumber value="${item['CNT']}" pattern="#,###"/>건</td>
                                </tr>
                                
                                <c:set var="rowTotal" value="${rowTotal + item['CNT']}" />
                            </c:forEach>
                        </c:if>
                        
                        <tr class="text-center">
                            <td>총합계</td>
                            <td><fmt:formatNumber value="${rowTotal}" pattern="#,###"/>건</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>



</div>








