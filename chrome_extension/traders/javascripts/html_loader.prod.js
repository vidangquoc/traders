(function($){
  
  window.load_and_parse_html = function( html_path, callback ){
    $.get(chrome.extension.getURL('/html/traders.html'), function(html) {
      $html = $( $.parseHTML(html) );
      $html.find('.environment-indicator').removeClass('environment-indicator').addClass('environment-indicator-prod');
      $html.find('.ex-evironment-btn').removeClass('ex-evironment-btn').addClass('ex-evironment-btn-prod');
      callback($html);
    });
  };
  
})(jQuery);