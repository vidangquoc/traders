var url = location.href;
var request_content = {};

if( url.match(/portfolio/) ){
  if( !detect_wrong_statistics_on_porfolio() ){
    request_content = {page: 'portfolio' , traders: parse_traders_on_portfolio()};
  }
}else if( url.match(/watchlists/) ){
  request_content = {page: 'watchlists', traders: parse_traders_on_watch_lists()};
}else if( url.match(/stats/) ){
  request_content = {page: 'trader_stats', trader_statistic: parse_trader_statistic()};
}else if( url.match(/people\/results/) ){
  bind_people_list_scroll();
}

chrome.extension.sendRequest({content: request_content});
