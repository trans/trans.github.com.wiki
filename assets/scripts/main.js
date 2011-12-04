
function show(btn, id){
  $('nav button').removeClass('active');
  $(btn).addClass('active');
  $('.tab').hide();
  $(id).fadeIn();
};

