var url = location.href;
var request_content = {};

if( url.match(/portfolio/) ){
  request_content = {page: 'portfolio' , traders: parse_traders_on_portfolio()};
}else if( url.match(/watchlists/) ){
  request_content = {page: 'watchlists', traders: parse_traders_on_watch_lists()};
}

chrome.extension.sendRequest({content: request_content});
