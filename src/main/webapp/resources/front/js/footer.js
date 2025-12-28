  var swiper1 = new Swiper('.swiper-container', {
        direction: 'vertical', // 슬라이드 방향을 수직으로 설정
        slidesPerView: 1, // 한 번에 1개 슬라이드 표시
        spaceBetween: 10,
        autoplay: {
            delay: 5000, // 5초마다 자동 슬라이드
            disableOnInteraction: false,
        },
        pagination: {
            el: '.swiper-pagination',
            clickable: true,
        },
        navigation: {
            nextEl: '.swiper-button-next',
            prevEl: '.swiper-button-prev',
        },
  });
  
  
   var swiper2 = new Swiper('.swiper2-container', {
        slidesPerView: 5, // 보이는 슬라이드 수
        spaceBetween: 10, // 슬라이드 간 간격
        navigation: {
            nextEl: '.swiper2-button-next',
            prevEl: '.swiper2-button-prev',
        },
        pagination: {
            el: '.swiper2-pagination',
            clickable: true,
        },
        autoplay: {
            delay: 5000, // 5초마다 슬라이드 이동
            disableOnInteraction: false,
        },
    });
    


    
    