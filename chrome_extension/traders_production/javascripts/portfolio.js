(function($){
  
  var traders = [];
  
  window.show_portfolio_traders = function(traders_from_content){
    traders = traders_from_content;
    load_and_parse_html('/html/portfolio.html', function($html){
      put_traders_on_list();
      $html.find('.save_traders_btn').on('click', save_traders);
    });
  };
  
  var save_traders = function(event){
    $(event.target).prop('disabled', true).html('Saving ...');
    $.ajax({
      url: window.api_host + '/trader_values/add_values',
      method: 'post',
      contentType: "application/json",
      dataType: 'json',
      data: JSON.stringify({data: traders}),
    }).done(function(){
      
    }).fail(function(error){
      if( error.responseJSON){
        alert( error.responseJSON.join("\n") );
      }else{
        alert( error.responseText );
      }
    }).always(function(){
      $(event.target).prop('disabled', false).html('Save');
    });
  };
  
  var put_traders_on_list = function(){
    for(var i = 0; i < traders.length; i++){
      var trader = traders[i];
      $tr = $("<tr>");
      $("<td>").html(trader.nickname).appendTo($tr);
      $("<td>").html(trader.value).appendTo($tr);
      $tr.appendTo( $html.find('tbody') );
    }
  };
  
})(jQuery);