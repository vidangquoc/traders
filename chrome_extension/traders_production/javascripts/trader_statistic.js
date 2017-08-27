(function($){
  
  var trader_statistic = {};
  
  window.show_trader_statistic = function(trader_statistic_from_webpage){
    console.log(trader_statistic_from_webpage);
    trader_statistic = trader_statistic_from_webpage;
    load_and_parse_html('/html/trader_statistic.html', function($html){
      for (var property in trader_statistic) {
        if (trader_statistic.hasOwnProperty(property)) {
          $html.find('#' + property).html(trader_statistic[property]);
        }
      }
      $html.find('.save_trader_statistic_btn').on('click', save_trader_statistic);
    });
  };
  
  var save_trader_statistic = function(event){
    $(event.target).prop('disabled', true).html('Saving ...');
    $.ajax({
      url: window.api_host + '/trader_statistics/update_statistic',
      method: 'post',
      contentType: "application/json",
      dataType: 'json',
      data: JSON.stringify({statistic: trader_statistic}),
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
  
})(jQuery);