(function($){
  
  var traders = [];
  
  window.show_portfolio_traders = function(traders_from_content){
    traders = traders_from_content;
    load_and_parse_html('/html/portfolio.html', function(){
      get_monitored_traders(function(monitored_traders){
        put_traders_on_list(monitored_traders);
      });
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
  
  var get_monitored_traders = function(callback){
    $.ajax({
      url: window.api_host + '/traders/monitored_traders',
      method: 'get',
      contentType: "application/json",
      dataType: 'json',
    }).done(function(monitored_traders){
      callback(monitored_traders);
    }).fail(function(error){
      if( error.responseJSON){
        alert( error.responseJSON.join("\n") );
      }else{
        alert( error.responseText );
      }
    });
  };
  
  var put_traders_on_list = function(monitored_traders){
    
    get_trader_group_from_monitored_traders(monitored_traders);
    
    for(var i = 0; i < traders.length; i++){
      var trader = traders[i];
      $tr = $("<tr>");
      $("<td style='vertical-align: middle' >").html(trader.nickname).appendTo($tr);
      $("<td style='vertical-align: middle' >").html(trader.value).appendTo($tr);
      $("<td style='vertical-align: middle' >").html(trader.profit).appendTo($tr);
      $("<td>").append( build_performance_group_select_list(trader) ).appendTo($tr);
      $tr.appendTo( $('tbody') );
    }
    
    $('body').find('select.performance-group').on('change', function(){
      var nickname = $(this).data('nickname');
      var trader = find_trader_by_nickname(nickname);
      if(trader){
        trader.performance_group = $(this).val();
      }
    });
    
    $('.save_traders_btn').on('click', save_traders);
    
  };
  
  var get_trader_group_from_monitored_traders = function(monitored_traders){
    
    for(var trader of traders){
      trader.performance_group = '';
      for(var monitored_trader of monitored_traders){
        if(trader.nickname === monitored_trader.nickname){
          trader.performance_group = monitored_trader.performance_group || '';
        } 
      }
    }
    
    traders = traders.sort( function(t1, t2){
      if( t1.performance_group > t2.performance_group ){
        return 1;
      }else if( t1.performance_group < t2.performance_group ){
        return -1;
      }else{
        return 0;
      }
    });
    
  };
  
  var build_performance_group_select_list = function(trader){
    
    $select = $("<select>").addClass('form-control performance-group').css({width: 'auto'}).data('nickname', trader.nickname);
    
    var options = {
      stellar: 'Stellar',
      most_copied: 'Most Copied',
      raising: 'Raising',
    };
    
    $select.append( $("<option value=''>-- Group --</option>") );
    
    for(var prop in options){
      if(options.hasOwnProperty(prop)){
        $option = $('<option>').val(prop).html(options[prop]);
        if( trader.performance_group === prop ){
          $option.prop('selected', true);
        }
        $select.append( $option );
      }
    }
    
    return $select;
  };
  
  var find_trader_by_nickname = function(nickname){
    var found_trader = null;
    for(var trader of traders){
      if( trader.nickname === nickname ){
        found_trader = trader;
      }
    }
    return found_trader;
  };
  
})(jQuery);