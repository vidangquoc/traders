(function($){

  window.show_watch_lists_traders = function(){
    load_and_parse_html('/html/watch_lists.html', function($html){
        $html.appendTo('body');
        put_traders_on_list($html.find('tbody'));
        $html.find('.save_traders_btn').on('click', save_traders);
        $html.find('.close_traders_btn').on('click', function(){
          $html.remove();
        });
    });
  };
  
  var save_traders = function(event){
    $(event.target).prop('disabled', true).html('Saving ...');
    var traders = parse_traders();
    $.ajax({
      url: window.api_host + '/traders',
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
  
  var put_traders_on_list = function($tbody){
    var traders = parse_traders();
    for(var i = 0; i < traders.length; i++){
      var trader = traders[i];
      $tr = $("<tr>");
      $("<td>").html(trader.nickname).appendTo($tr);
      $("<td>").html(trader.risk_score).appendTo($tr);
      $tr.appendTo($tbody);
    }
  };
  
  var parse_traders = function(){
    //return [{"nickname":"AnnieToro","risk_score":"6"},{"nickname":"filoki","risk_score":"2"},{"nickname":"Schmidtwin","risk_score":"5"},{"nickname":"stebliss","risk_score":"5"},{"nickname":"AlexPlesk","risk_score":"4"},{"nickname":"Mari22","risk_score":"6"},{"nickname":"szanka","risk_score":"2"},{"nickname":"isssso","risk_score":"3"},{"nickname":"vjeko5","risk_score":"5"},{"nickname":"6084330642","risk_score":"6"},{"nickname":"jaynemesis","risk_score":"5"},{"nickname":"Maximefsr7","risk_score":"6"},{"nickname":"Quantas","risk_score":"6"},{"nickname":"b4rk13","risk_score":"7"},{"nickname":"LMNRTYInvestment","risk_score":"6"},{"nickname":"shammad","risk_score":"4"},{"nickname":"Burundukchip","risk_score":"3"},{"nickname":"Alvindu13","risk_score":"4"},{"nickname":"Kepler36","risk_score":"6"},{"nickname":"MarcinWdowiak","risk_score":"4"},{"nickname":"nibs81","risk_score":"7"},{"nickname":"Davidedellaquila","risk_score":"8"},{"nickname":"deshan","risk_score":"7"},{"nickname":"plomesgate","risk_score":"7"},{"nickname":"Talky51","risk_score":"5"},{"nickname":"RobHansen","risk_score":"0"}];
    var traders = [];
    $('div.table-body.people div.table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.user-info span.user-nickname').html() );
      var $risk_label = $row.find('div.risks div.risk-label');
      if( $risk_label.length > 0){
        var matches = $risk_label.attr('class').match(/risk-(\d+)/);
        if( matches && matches[1]){
          traders.push({nickname: nickname, risk_score: matches[1]});
        }
      }
    });
    return traders;
  };
  
})(jQuery);