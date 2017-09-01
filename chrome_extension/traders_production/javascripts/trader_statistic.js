(function($){
  
  var trader_statistic = {};
  
  window.show_trader_statistic = function(trader_statistic_from_webpage){
    trader_statistic = trader_statistic_from_webpage;
    load_and_parse_html('/html/trader_statistic.html', function($html){
      for (var property in trader_statistic) {
        if (trader_statistic.hasOwnProperty(property)) {
          $elem = $html.find('#' + property);
          if( $elem.is('input') ){
            $elem.val(trader_statistic[property]);
          }else{
            $elem.html(trader_statistic[property]);  
          }
        }
      }
      $html.find('#performance_group').html( build_performance_group_select_list() ).find('select').on('change', function(){
        trader_statistic.performance_group = $(this).val();
      });
      $('#risk_score').on('keyup', function(){
        trader_statistic.risk_score = $(this).val();
      });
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
      return false;
    }).always(function(){
      $(event.target).prop('disabled', false).html('Save');
    });
  };
  
  var build_performance_group_select_list = function(){
    
    $select = $("<select>").addClass('form-control performance-group').css({width: 'auto'});
    
    var options = {
      stellar: 'Stellar',
      stable: 'Stable',
      potential: 'Potential',
      raising: 'Raising',
    };
    
    $select.append( $("<option value=''>-- Group --</option>") );
    
    for(var prop in options){
      if(options.hasOwnProperty(prop)){
        $option = $('<option>').val(prop).html(options[prop]);
        $select.append( $option );
      }
    }
    
    return $select;
  };
  
})(jQuery);