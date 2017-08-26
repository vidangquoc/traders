chrome.extension.onRequest.addListener(function(request) {
  var page = request.content.page;
  if( page == 'portfolio' ){
    show_portfolio_traders(request.content.traders);
  }else if( page == 'watchlists' ){
    show_watch_lists_traders( request.content.traders );
  }else if( page == 'trader_stats' ){
    show_trader_statistic( request.content.trader_statistic );
  }
});

chrome.tabs.getSelected(null, function() {
  chrome.tabs.executeScript(null, {file: 'javascripts/bridge.js'});
});