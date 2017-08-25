(function($){
  
  window.load_and_parse_html = function( html_path, callback ){
    $.get(chrome.extension.getURL(html_path), function(html) {
      $html = $( $.parseHTML(html) );
      callback($html);
    });
  };
  
})(jQuery);