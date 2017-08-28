(function($){
  
  window.parse_trader_statistic = function(){
    var trading_section_percents = parse_trading_section_percents();
    var statistic = {
      nickname: $.trim( $('.w-instrument-navigation-link-top-name').html() ),
      in_date: format_today(),
      risk_score: parseInt( parse_risk_score( $('div.performance-head-title .risk-label').attr('class') ) ),
      max_daily_drawdown: Math.abs( parseFloat( $('.performance-menu .performance-percent:nth-child(2) span').html()) ),
      max_weekly_drawdown: Math.abs( parseFloat( $('.performance-menu .performance-percent:nth-child(3) span').html()) ),
      max_yearly_drawdown: Math.abs( parseFloat( $('.performance-menu .performance-percent:nth-child(4) span').html()) ),
      trades_per_week: parseFloat($('.top-trade-colum:nth-child(2) .top-trade-profit .top-trade-profit-procent').html() ),
      avarage_holding_days: parse_avarage_holding_days(),
      profitable_week_percent: extract_number($('.top-trade-colum:nth-child(4) .top-trade-profit .top-trade-profit-procent').html()),
      last_12_months_profit_in_percent: parseFloat( $('.head-info-stats-value-user').html() ),
      total_trades: parseInt($('.performance-total-trades').text(), 10),
      profitable_trades_in_percent: parseFloat($('.performance-chart-trading .top-trade-profit').text(), 10),
      avarage_profit_per_trade_in_percent: parseFloat($('.top-pie .top-trade-stat .positive').text(), 10),
      avarage_loss_per_trade_in_percent: Math.abs( parseFloat($('.top-pie .top-trade-stat .negative').text(), 10) ),
      trades_in_stocks_in_percent: trading_section_percents.stocks || 0,
      trades_in_cryptos_in_percent: trading_section_percents.crypto || 0,
      trades_in_currencies_in_percent: trading_section_percents.currencies || 0,
      trades_in_commodities_in_percent: trading_section_percents.commodities || 0,
      trades_in_indices_in_percent: trading_section_percents.indices || 0,
      trades_in_people_in_percent: trading_section_percents.people || 0,
      trades_in_etfs_in_percent: trading_section_percents.etfs || 0,
      active_since: format_active_since_date( $('.performance-additional-stats .top-trade-colum:nth-child(4) .top-trade-profit .top-trade-profit-procent').html() ),
    };
    
    //statistic = {"nickname":"plomesgate","in_date":"2017-8-27","risk_score":"8","max_daily_drawdown":80.68,"max_weekly_drawdown":80.68,"max_yearly_drawdown":80.68,"trades_per_week":"5.36","avarage_holding_days":"6.50","profitable_week_percent":"67.86","last_12_months_profit_in_percent":-75.96,"total_trades":300,"profitable_trades_in_percent":65,"avarage_profit_per_trade_in_percent":11.69,"avarage_loss_per_trade_in_percent":30.73,"trades_in_stocks_in_percent":0.33,"trades_in_cryptos_in_percent":13,"trades_in_currencies_in_percent":38.99,"trades_in_commodities_in_percent":18.67,"trades_in_indices_in_percent":5.33,"trades_in_people_in_percent":0,"trades_in_etfs_in_percent":23.66,"active_since":"2014-1-31","avg_profit_per_trade_among_all_trades":"-3.16"};
    
    statistic.avg_profit_per_trade_among_all_trades = calculate_avarage_profit_per_trade_among_all_trades(statistic);
    statistic.profit_potential_score = calculate_profit_potential_score(statistic);
    
    return statistic;
  };
  
  window.parse_traders_on_watch_lists = function(){
    //return [{"nickname":"AnnieToro","risk_score":"6"},{"nickname":"filoki","risk_score":"2"},{"nickname":"Schmidtwin","risk_score":"5"},{"nickname":"stebliss","risk_score":"5"},{"nickname":"AlexPlesk","risk_score":"4"},{"nickname":"Mari22","risk_score":"6"},{"nickname":"szanka","risk_score":"2"},{"nickname":"isssso","risk_score":"3"},{"nickname":"vjeko5","risk_score":"5"},{"nickname":"6084330642","risk_score":"6"},{"nickname":"jaynemesis","risk_score":"5"},{"nickname":"Maximefsr7","risk_score":"6"},{"nickname":"Quantas","risk_score":"6"},{"nickname":"b4rk13","risk_score":"7"},{"nickname":"LMNRTYInvestment","risk_score":"6"},{"nickname":"shammad","risk_score":"4"},{"nickname":"Burundukchip","risk_score":"3"},{"nickname":"Alvindu13","risk_score":"4"},{"nickname":"Kepler36","risk_score":"6"},{"nickname":"MarcinWdowiak","risk_score":"4"},{"nickname":"nibs81","risk_score":"7"},{"nickname":"Davidedellaquila","risk_score":"8"},{"nickname":"deshan","risk_score":"7"},{"nickname":"plomesgate","risk_score":"7"},{"nickname":"Talky51","risk_score":"5"},{"nickname":"RobHansen","risk_score":"0"}];
    var traders = [];
    $('div.table-body.people div.table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.user-info span.user-nickname').html() );
      var $risk_label = $row.find('div.risks div.risk-label');
      if( $risk_label.length > 0){
        var risk_score = parse_risk_score( $risk_label.attr('class') );
        if(risk_score){
          traders.push({nickname: nickname, risk_score: matches[1]});
        }
      }
    });
    return traders;
  };
  
  window.parse_traders_on_portfolio = function(){
    //return [{"nickname":"MarcinWdowiak","date":"2017-8-22","value":"396.69"},{"nickname":"filoki","date":"2017-8-22","value":"399.80"},{"nickname":"vjeko5","date":"2017-8-22","value":"399.92"},{"nickname":"isssso","date":"2017-8-22","value":"399.97"},{"nickname":"Alvindu13","date":"2017-8-22","value":"400.00"},{"nickname":"Sparrow66","date":"2017-8-22","value":"400.00"},{"nickname":"6084330642","date":"2017-8-22","value":"400.01"},{"nickname":"Burundukchip","date":"2017-8-22","value":"400.03"},{"nickname":"AlexPlesk","date":"2017-8-22","value":"400.09"},{"nickname":"szanka","date":"2017-8-22","value":"400.12"},{"nickname":"shammad","date":"2017-8-22","value":"400.15"},{"nickname":"nibs81","date":"2017-8-22","value":"400.21"},{"nickname":"Schmidtwin","date":"2017-8-22","value":"400.22"},{"nickname":"b4rk13","date":"2017-8-22","value":"400.38"},{"nickname":"Kepler36","date":"2017-8-22","value":"400.42"},{"nickname":"stebliss","date":"2017-8-22","value":"400.79"},{"nickname":"LMNRTYInvestment","date":"2017-8-22","value":"400.87"},{"nickname":"jaynemesis","date":"2017-8-22","value":"400.94"},{"nickname":"Mari22","date":"2017-8-22","value":"402.10"},{"nickname":"Quantas","date":"2017-8-22","value":"402.63"},{"nickname":"Maximefsr7","date":"2017-8-22","value":"423.13"}];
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
  
  var calculate_avarage_profit_per_trade_among_all_trades = function(statistic){
    var avg_profit = statistic.avarage_profit_per_trade_in_percent; // avarage profit per trade among profitable trades in percent
    var avg_loss = statistic.avarage_loss_per_trade_in_percent; // avarage loss per trade among lost trades in percent
    var profitable_trades = statistic.profitable_trades_in_percent; //profitable traders in percent
    var avg_profit_per_trade_among_all_trades = ( avg_profit*profitable_trades - avg_loss*(100 - profitable_trades) )/100;
    return avg_profit_per_trade_among_all_trades.toFixed(2);
  };
  
  var calculate_profit_potential_score = function(statistic){
    return (statistic.avg_profit_per_trade_among_all_trades*statistic.trades_per_week*statistic.risk_score).toFixed(2);
  };
  
  var extract_number = function(text){
    text = text || '';
    var match = text.match(/([0-9]+\.?[0-9]+)|([0-9]+)/) || ['0.0'];
    return match[0];
  };
  
  var format_today = function(){
    return format_date( new Date() );
  };
  
  var format_active_since_date = function(active_since_text){
    active_since_text = active_since_text || '';
    active_since_tex = $.trim(active_since_text);
    var parts = active_since_text.split("/");
    var year = parseInt(parts[2], 10);
    var month = parseInt(parts[1], 10);
    var day = parseInt(parts[0], 10);
    var active_since_date = new Date(year, month - 1, day);
    return format_date(active_since_date);
  };
  
  var format_date = function(date){
    var day = date.getDate();
    var month = date.getMonth() + 1;
    var year = date.getFullYear();
    return year + '-' + month + '-' + day;
  };
  
  var parse_risk_score = function(class_string){
    class_string = class_string || '';
    var matches = class_string.match(/risk-(\d+)/) || [];
    return matches[1];
  };
  
  var parse_avarage_holding_days = function(){
    
    var text = $('.performance-additional-stats .top-trade-colum:nth-child(3) .top-trade-profit-procent').html();
    text = text || '0';
    
    var avarage_holding_days = parseFloat(text, 10);
    if( text.indexOf('month') != -1 || text.indexOf('Month') != -1 ){
      avarage_holding_days = avarage_holding_days*30;
    }else if( text.indexOf('week') != -1 || text.indexOf('Week') != -1 ){
      avarage_holding_days = avarage_holding_days*7;
    }else if( text.indexOf('day') != -1 || text.indexOf('Day') != -1 ){
      avarage_holding_days = avarage_holding_days*1;
    }else if( text.indexOf('hour') != -1 || text.indexOf('Hour') != -1 ){
      avarage_holding_days = avarage_holding_days/24;
    }else{
      avarage_holding_days = 0.0;
    }
    
    return avarage_holding_days.toFixed(2);
  };
  
  var parse_trading_section_percents = function(){
    var section_percents = {};
    $('.performance-trads-details .details').each(function(){
      var section_text = $(this).find('span[class^=e-name]').text();
      var percent = parseFloat($(this).find('.numbers').text(), 10);
      var sections = ['crypto', 'currencies', 'commodities', 'stocks', 'people', 'indices', 'etfs'];
      for( var section of sections ){
        if( section_text.toLowerCase().indexOf(section) != -1 ){
          section_percents[section] = percent;  
        }
      }
    });
    return section_percents;
  };
  
})(jQuery);