var url = location.href;

if( url.match(/portfolio/) ){
  show_portfolio_traders();
}else if( url.match(/watchlists/) ){
  show_watch_lists_traders();  
}


