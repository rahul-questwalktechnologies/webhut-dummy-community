////// FUNCTION FOR CREATING A LIKE OR UNLIKE.
function sitelike_content_type_likes(resource_id, resource_type) {

  var content_type = resource_type;
  //RESPONCE FROM AJAX
  const cbSuccess = function(responseJSON) {
    if(responseJSON.like_id )
    {
      scriptJquery('#' + resource_type + '_like_'+ resource_id).val(responseJSON.like_id);
      scriptJquery('#' + resource_type + '_most_likes_'+ resource_id).css('display', 'none');
      scriptJquery('#' + resource_type + '_unlikes_'+ resource_id).css('display', 'block');
      if (scriptJquery('#' + content_type + '_num_of_like_' + resource_id).length) {
        scriptJquery('#' + content_type + '_num_of_like_' + resource_id).html(responseJSON.num_of_like);      
      }  
      }
    else
    {
      scriptJquery('#' + resource_type +'_like_'+ resource_id).val(0);
      scriptJquery('#' + resource_type +'_most_likes_'+ resource_id).css('display', 'block');
      scriptJquery('#' + resource_type +'_unlikes_'+ resource_id).css('display', 'none');
      if (scriptJquery('#' + content_type + '_num_of_like_' + resource_id).length) {
        scriptJquery('#' + content_type + '_num_of_like_' + resource_id).html(responseJSON.num_of_like);
      }
    }
  };
  //SENDING REQUEST TO AJAX
  var request = sitelike_content_create_like(resource_id, resource_type, content_type, cbSuccess);
}


function sitelike_content_create_like(resource_id, resource_type, content_type, cbSuccess) {

  if(scriptJquery('#' + content_type + '_like_'+ resource_id).length)
    var like_id = scriptJquery('#' + content_type + '_like_'+ resource_id).val();

    var request = scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitelike/index/globallikes',
      data : {
        format : 'json',
        'resource_id' : resource_id,
        'resource_type' : resource_type,
        'like_id' : like_id
      },
      success : cbSuccess
    });
  }
