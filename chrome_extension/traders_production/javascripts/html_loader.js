(function($){
  
  window.load_and_parse_html = function( html_path, callback ){
    $.get(chrome.extension.getURL(html_path), function(html) {
      $html = $( $.parseHTML(html) );
      $html.find('.environment-indicator').removeClass('environment-indicator').addClass('environment-indicator-prod');
      $html.find('.ex-evironment-btn').removeClass('ex-evironment-btn').addClass('ex-evironment-btn-prod');
      $html.appendTo('body');
      callback($html);
    });
  };
  
})(jQuery);