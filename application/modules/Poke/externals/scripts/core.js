// CORE.JS
var pokeinfo = function(poke_id, poke_receiver_id)
{
	var total_div = document.getElementById('count_div').value;
	if(total_div >=  1 ) {
    total_div = total_div - 1;
	}
  var globalContentElement = document.getElementById('se-content') ? 'se-content' : 'global_content';
	var childnode =  scriptJquery('#'+globalContentElement).find('.layout_poke_list_pokeusers');
	en4.core.request.send(scriptJquery.ajax({      	
    url : en4.core.baseUrl + 'poke/pokeusers/deletepoke/',
    data : {
      format : 'html',
      pokedelete_id : poke_id, 
      poke_receiverid : poke_receiver_id},
    success : function(responseHTML) {
			if(total_div == 0) {
				document.getElementById(poke_id+ '_poke').innerHTML = '';
				childnode.remove();
			} else {
				document.getElementById(poke_id+ '_poke').innerHTML = '';
				document.getElementById('count_div').value = total_div;
			}
		}
  }))
};