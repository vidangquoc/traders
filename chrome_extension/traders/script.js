(function($){
  
  $(function(){
    
    insert_menu();
    
    //$('img').on('mouseover', function(){
    //  var image_url = extract_image_url( decodeURIComponent( $(event.target).closest('a').attr('href') ) );
    //  if(image_url !== '')
    //  {
    //    $('body').data('current_image_url', image_url);
    //    var top = $(this).offset().top;
    //    var left = $(this).offset().left;
    //    $('#context_menu').css({top: top, left: left}).show();
    //  }
    //  else
    //  {
    //    $('body').data('current_image_url', '');
    //    $('#context_menu').hide();
    //  }
    //});
    //
    //$('body').delegate('#add_button', 'click', function(){
    //  
    //  if(document.referrer)
    //  {
    //    window.open( document.referrer + '?added_image_url=' + encodeURIComponent( $('body').data('current_image_url') ) );   
    //  }
    //  
    //});
    
  });
  
  window.insert_menu = function(){
    $.get(chrome.extension.getURL('/context_menu.html'), function(data) {
      $( $.parseHTML(data) ).appendTo('body');
    });
  };
  
})(jQuery);