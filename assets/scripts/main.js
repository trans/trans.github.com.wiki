
function show(li, id){
  $('nav li').removeClass('tabOn');
  $(li).addClass('tabOn');
  $('.tab').hide();
  $(id).fadeIn();
};

