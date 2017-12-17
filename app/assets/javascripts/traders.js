$(function(){
  
  $(function(){
    
    $('.sortable').on('click',function(){
    
      var sorted_column = $(this).data('sorted-column');
      
      var sorting_order = 'up';
      var $icon = $(this).find('i');
      if( $icon.hasClass('glyphicon-chevron-down') ){
        sorting_order = 'up';
      }else if( $icon.hasClass('glyphicon-chevron-up') && !$icon.hasClass('disabled') ) {
        sorting_order = 'down';
      }
      
      $('#sorted_column').val(sorted_column);
      $('#sorting_order').val(sorting_order);
      
      $('form').submit();
  
    });
  });
  
  
});