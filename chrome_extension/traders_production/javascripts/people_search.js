(function($){
  
  var saved_traders = [];
  
  window.bind_people_list_scroll = function(){
    if(saved_traders.length === 0){
      load_saved_traders(bind_scroll_event);
    }else{
      bind_scroll_event();
    }
  };
  
  var load_saved_traders = function(callback){
    $.ajax({
      url: window.api_host + '/traders/all_nicknames',
      method: 'get',
      contentType: "application/json",
      dataType: 'json',
    }).done(function(trader_nicknames){
      saved_traders = trader_nicknames;
      if(callback){
        callback();  
      }
    });
  };
  
  var bind_scroll_event = function(){
    $('.table-discover').off('scroll.trader').on('scroll.trader', function(){
      setTimeout(function(){
        $('.people-list .table-body .table-row').each(function(){
          var nickname = $.trim( $(this).find('.user-info .user-nickname').text() );
          if( saved_traders.indexOf(nickname) !== -1 ){
            $(this).addClass('a');
          }
        });
      }, 500);
    });
  };
  
  load_saved_traders();
  
})(jQuery);