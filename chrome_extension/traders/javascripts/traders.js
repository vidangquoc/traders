(function($){
  
  $(function(){
    $('body').delegate('#save_traders_btn', 'click', save_traders);
    $('body').delegate('#close_traders_btn', 'click', function(){
      $('#trader_list_container').remove();
    });
  });
  
  window.show_traders = function(){
    
    load_and_parse_html('/html/traders.html', function($html){
        $html.appendTo('body');
        put_traders_on_list($html.find('tbody'));
    });
    //$.get(chrome.extension.getURL('/html/traders.html'), function(html) {
    //  $container =$( $.parseHTML(html) );
    //  $container.appendTo('body');
    //  put_traders_on_list($container.find('tbody'));
    //});  
  };
  
  var save_traders = function(){
    $('#save_traders_btn').prop('disabled', true);
    var traders = parse_traders();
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
      $('#save_traders_btn').prop('disabled', false);
    });
  };
  
  var put_traders_on_list = function($tbody){
    var traders = parse_traders();
    for(var i = 0; i < traders.length; i++){
      var trader = traders[i];
      $tr = $("<tr>");
      $("<td>").html(trader.nickname).appendTo($tr);
      $("<td>").html(trader.value).appendTo($tr);
      $tr.appendTo($tbody);
    }
  };
  
  var parse_traders = function(){
    return [{"nickname":"MarcinWdowiak","date":"2017-8-22","value":"396.69"},{"nickname":"filoki","date":"2017-8-22","value":"399.80"},{"nickname":"vjeko5","date":"2017-8-22","value":"399.92"},{"nickname":"isssso","date":"2017-8-22","value":"399.97"},{"nickname":"Alvindu13","date":"2017-8-22","value":"400.00"},{"nickname":"Sparrow66","date":"2017-8-22","value":"400.00"},{"nickname":"6084330642","date":"2017-8-22","value":"400.01"},{"nickname":"Burundukchip","date":"2017-8-22","value":"400.03"},{"nickname":"AlexPlesk","date":"2017-8-22","value":"400.09"},{"nickname":"szanka","date":"2017-8-22","value":"400.12"},{"nickname":"shammad","date":"2017-8-22","value":"400.15"},{"nickname":"nibs81","date":"2017-8-22","value":"400.21"},{"nickname":"Schmidtwin","date":"2017-8-22","value":"400.22"},{"nickname":"b4rk13","date":"2017-8-22","value":"400.38"},{"nickname":"Kepler36","date":"2017-8-22","value":"400.42"},{"nickname":"stebliss","date":"2017-8-22","value":"400.79"},{"nickname":"LMNRTYInvestment","date":"2017-8-22","value":"400.87"},{"nickname":"jaynemesis","date":"2017-8-22","value":"400.94"},{"nickname":"Mari22","date":"2017-8-22","value":"402.10"},{"nickname":"Quantas","date":"2017-8-22","value":"402.63"},{"nickname":"Maximefsr7","date":"2017-8-22","value":"423.13"}];
    var traders = [];
    $('ui-table-body a.ui-table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.table-first-name').html() );
      var value = $.trim( $row.find('ui-table-body-slot ui-table-cell:nth-child(6) span.i-ptc-rate-value').html() );
      value = extract_number(value);
      traders.push({nickname: nickname, date: format_today(), value: value});
    });
    
    return traders;
  };
  
  var extract_number = function(text){
    var match = text.match(/[0-9]+\.?[0-9]+/) || ['0.0'];
    return match[0];
  };
  
  var format_today = function(){
    var today = new Date();
    var day = today.getDate();
    var month = today.getMonth() + 1;
    var year = today.getFullYear();
    return year + '-' + month + '-' + day;
  };
  
})(jQuery);