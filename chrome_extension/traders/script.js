(function($){
  
  $(function(){
    //insert_menu();
  });
  
  window.insert_menu = function(){
    $.get(chrome.extension.getURL('/context_menu.html'), function(data) {
      $( $.parseHTML(data) ).appendTo('body');
    });
  };
  
  window.parse_traders = function(){
    var traders = [];
    $('ui-table-body a.ui-table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.table-first-name').html() );
      var value = $.trim( $row.find('ui-table-body-slot ui-table-cell:nth-child(6) span.i-ptc-rate-value').html() );
      value = extract_number(value);
      traders.push({nickname: nickname, value: value});
    });
    return traders;
  };
  
  window.extract_number = function(text){
    var match = text.match(/[0-9]+\.?[0-9]+/) || ['0.0'];
    return match[0];
  };
  
  
})(jQuery);