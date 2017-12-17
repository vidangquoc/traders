(function($){
  
  window.parse_trader_statistic = function(){
    //return {"nickname":"deshan","in_date":"2017-9-1","risk_score":7,"max_daily_drawdown":100,"max_weekly_drawdown":100,"max_yearly_drawdown":100,"trades_per_week":21.82,"avarage_holding_days":"0.44","profitable_week_percent":"59.84","last_12_months_profit_in_percent":-100,"total_trades":372,"profitable_trades_in_percent":66.13,"avarage_profit_per_trade_in_percent":14.88,"avarage_loss_per_trade_in_percent":36.85,"trades_in_stocks_in_percent":2.43,"trades_in_cryptos_in_percent":2.97,"trades_in_currencies_in_percent":68.3,"trades_in_commodities_in_percent":26.34,"trades_in_indices_in_percent":0,"trades_in_people_in_percent":0,"trades_in_etfs_in_percent":0,"active_since":"2009-10-27","avg_profit_per_trade_among_all_trades":"-2.64","profit_potential_score":"-57.60"};
    var trading_section_percents = parse_trading_section_percents();
    var statistic = {
      nickname: $.trim( $('.w-instrument-navigation-link-top-name').html() ),
      in_date: format_today(),
      risk_score: parseInt( parse_risk_score( $('div.performance-head-title .risk-label').attr('class') ) ),
      max_daily_drawdown: Math.abs( parseFloatNumber( $('.performance-menu .performance-percent:nth-child(2) span') ) ),
      max_weekly_drawdown: Math.abs( parseFloatNumber( $('.performance-menu .performance-percent:nth-child(3) span') ) ),
      max_yearly_drawdown: Math.abs( parseFloatNumber( $('.performance-menu .performance-percent:nth-child(4) span') ) ),
      trades_per_week: parseFloatNumber( $('.top-trade-colum:nth-child(2) .top-trade-profit .top-trade-profit-procent') ),
      avarage_holding_days: parse_avarage_holding_days(),
      profitable_week_percent: extract_number($('.top-trade-colum:nth-child(4) .top-trade-profit .top-trade-profit-procent').html()),
      last_12_months_profit_in_percent: parseFloatNumber( $('.head-info-stats-value-user') ),
      total_trades: parseInt($('.performance-total-trades').text(), 10),
      profitable_trades_in_percent: parseFloatNumber($('.performance-chart-trading .top-trade-profit')),
      avarage_profit_per_trade_in_percent: parseFloatNumber($('.top-pie .top-trade-stat .positive')),
      avarage_loss_per_trade_in_percent: Math.abs( parseFloatNumber( $('.top-pie .top-trade-stat .negative') )),
      trades_in_stocks_in_percent: trading_section_percents.stocks || 0,
      trades_in_cryptos_in_percent: trading_section_percents.crypto || 0,
      trades_in_currencies_in_percent: trading_section_percents.currencies || 0,
      trades_in_commodities_in_percent: trading_section_percents.commodities || 0,
      trades_in_indices_in_percent: trading_section_percents.indices || 0,
      trades_in_people_in_percent: trading_section_percents.people || 0,
      trades_in_etfs_in_percent: trading_section_percents.etfs || 0,
      active_since: format_active_since_date( $('.performance-additional-stats .top-trade-colum:nth-child(4) .top-trade-profit .top-trade-profit-procent').html() ),
      number_of_copiers: parseInt( $('div.performance-chart-copy .info-procents').text(), 10),
    };
    
    statistic.avg_profit_per_trade_among_all_trades = calculate_avarage_profit_per_trade_among_all_trades(statistic);
    statistic.profit_potential_score = calculate_profit_potential_score(statistic);
    
    //console.log(JSON.stringify(statistic));
    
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
    
    //console.log(JSON.stringify(traders));
    
    return traders;
  };
  
  window.parse_traders_on_portfolio = function(){
    //return [{"nickname":"deshan","date":"2017-9-1","value":"435.97"},{"nickname":"6084330642","date":"2017-9-1","value":"421.17"},{"nickname":"jaynemesis","date":"2017-9-1","value":"417.26"},{"nickname":"Mari22","date":"2017-9-1","value":"416.34"},{"nickname":"LMNRTYInvestment","date":"2017-9-1","value":"412.87"},{"nickname":"stebliss","date":"2017-9-1","value":"412.52"},{"nickname":"Schmidtwin","date":"2017-9-1","value":"410.33"},{"nickname":"plomesgate","date":"2017-9-1","value":"409.61"},{"nickname":"Talky51","date":"2017-9-1","value":"408.38"},{"nickname":"Alvindu13","date":"2017-9-1","value":"409.63"},{"nickname":"MarcinWdowiak","date":"2017-9-1","value":"408.73"},{"nickname":"b4rk13","date":"2017-9-1","value":"406.25"},{"nickname":"nibs81","date":"2017-9-1","value":"405.05"},{"nickname":"Quantas","date":"2017-9-1","value":"405.32"},{"nickname":"Burundukchip","date":"2017-9-1","value":"400.33"},{"nickname":"AlexPlesk","date":"2017-9-1","value":"400.32"},{"nickname":"shammad","date":"2017-9-1","value":"399.91"},{"nickname":"isssso","date":"2017-9-1","value":"398.67"},{"nickname":"filoki","date":"2017-9-1","value":"398.17"},{"nickname":"vjeko5","date":"2017-9-1","value":"398.11"},{"nickname":"szanka","date":"2017-9-1","value":"397.96"},{"nickname":"Kepler36","date":"2017-9-1","value":"381.04"}];
    var traders = [];
    $('ui-table-body a.ui-table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.table-first-name').html() );
      var profit = parseFloatNumber( $row.find('ui-table-body-slot ui-table-cell:nth-child(4) span.i-ptc-rate-value') );
      var value = parseFloatNumber( $row.find('ui-table-body-slot ui-table-cell:nth-child(6) span.i-ptc-rate-value') );
      traders.push({nickname: nickname, date: format_today(), profit: profit, value: value});
    });
    //console.log(JSON.stringify(traders));
    
    return traders;
  };
  
  window.detect_wrong_statistics_on_porfolio = function(){
    var has_wron_statistic = false;
    $('ui-table-body a.ui-table-row').each(function(){
      var $row = $(this);
      var nickname = $.trim( $row.find('div.table-first-name').html() );
      var profit = parseFloatNumber( $row.find('ui-table-body-slot ui-table-cell:nth-child(4) span.i-ptc-rate-value') );
      var value = parseFloatNumber( $row.find('ui-table-body-slot ui-table-cell:nth-child(6) span.i-ptc-rate-value') );
      var diff = (1000 + profit - value).toFixed(2);
      if( Math.abs(diff) > 30 && nickname != 'TrendingR7'){
        $row.find('ui-table-body-slot ui-table-cell:nth-child(6) span.i-ptc-rate-value').append(' (<span style="color: red"> ' + diff + ' </span>)');
        has_wron_statistic = true;
      }
    });
    
    return has_wron_statistic;
  };
  
  var calculate_avarage_profit_per_trade_among_all_trades = function(statistic){
    var avg_profit = statistic.avarage_profit_per_trade_in_percent; // avarage profit per trade among profitable trades in percent
    var avg_loss = statistic.avarage_loss_per_trade_in_percent; // avarage loss per trade among lost trades in percent
    var profitable_trades = statistic.profitable_trades_in_percent; //profitable traders in percent
    var avg_profit_per_trade_among_all_trades = ( avg_profit*profitable_trades - avg_loss*(100 - profitable_trades) )/100;
    return avg_profit_per_trade_among_all_trades.toFixed(2);
  };
  
  var calculate_profit_potential_score = function(statistic){
    return (statistic.avg_profit_per_trade_among_all_trades*statistic.trades_per_week).toFixed(2);
  };
  
  var extract_number = function(text){
    text = text || '';
    text = text.replace('$', '');
    var match = text.match(/-?([0-9]+\,*\.?[0-9]+)|([0-9]+)/) || ['0.0'];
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
      var percent = parseFloatNumber($(this).find('.numbers'));
      var sections = ['crypto', 'currencies', 'commodities', 'stocks', 'people', 'indices', 'etfs'];
      for( var section of sections ){
        if( section_text.toLowerCase().indexOf(section) != -1 ){
          section_percents[section] = percent;  
        }
      }
    });
    return section_percents;
  };
  
  var parseFloatNumber = function($element){
    var text = $element.text();
    text = extract_number(text);
    text = text.replace(',', '');
    return parseFloat(text, 10);
  };
  
})(jQuery);