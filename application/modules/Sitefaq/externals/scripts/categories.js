/* $Id: categories.js 6590 2012-18-05 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies Pvt. Ltd. $ */

var field_id;
var subcategories = function(category_id, sub, thisObject)
{ 
	field_id = thisObject;
	if(document.getElementById('buttons-wrapper')) {
		document.getElementById('buttons-wrapper').style.display = 'none';
	}
	
	document.getElementById('sub'+field_id+'_backgroundimage').style.display = 'block';
	document.getElementById('sub'+field_id).style.display = 'none';
	document.getElementById('subsub'+field_id).style.display = 'none';
	if(document.getElementById('sub'+field_id+'-label'))
		document.getElementById('sub'+field_id+'-label').style.display = 'none';
		document.getElementById('sub'+field_id+'_backgroundimage').innerHTML = '<img src="application/modules/Core/externals/images/loading.gif" alt="" />';
	if(document.getElementById('subsub'+field_id+'-label'))
		document.getElementById('subsub'+field_id+'-label').style.display = 'none';       

	var request = scriptJquery.ajax({
		url : sitefaq_subcategory_url,
		dataType: 'json',
		data : {
			format : 'json', 
			category_id_temp : category_id
		},
		success : function(responseJSON) {          
			if(document.getElementById('buttons-wrapper')) {
				document.getElementById('buttons-wrapper').style.display = 'block';
			}
			document.getElementById('sub'+field_id+'_backgroundimage').style.display = 'none';
			clear('sub'+field_id);
			var  subcatss = responseJSON.subcats;		

			addOption(document.getElementById('sub'+field_id)," ", '0');
			for (i=0; i< subcatss.length; i++) {
				addOption(document.getElementById('sub'+field_id), subcatss[i]['category_name'], subcatss[i]['category_id']);
				document.getElementById('sub'+field_id).value = sub;
			}
		
			if(category_id == 0) {
				clear('sub'+field_id);
				document.getElementById('sub'+field_id).style.display = 'none';
				if(document.getElementById('sub'+field_id+'-label'))
					document.getElementById('sub'+field_id+'-label').style.display = 'none';
				if(document.getElementById('subsub'+field_id+'-label'))
					document.getElementById('subsub'+field_id+'-label').style.display = 'none';
			}
		}
	});
	en4.core.request.send(request);
};

function clear(ddName)
{ 
	for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
	{ 
		document.getElementById(ddName).options[ i ]=null; 
	} 
}	

function addOption(selectbox,text,value)
{ 
	var optn = document.createElement("OPTION");
	optn.text = text;
	optn.value = value;

	if(optn.text != '' && optn.value != '') {
		document.getElementById('sub'+field_id).style.display = 'block';
		if(document.getElementById('sub'+field_id+'-wrapper'))
			document.getElementById('sub'+field_id+'-wrapper').style.display = 'block';
		if(document.getElementById('sub'+field_id+'-label'))
			document.getElementById('sub'+field_id+'-label').style.display = 'block';
		selectbox.options.add(optn);
	} else {
		document.getElementById('sub'+field_id).style.display = 'none';
		if(document.getElementById('sub'+field_id+'-wrapper'))
			document.getElementById('sub'+field_id+'-wrapper').style.display = 'none';
		if(document.getElementById('sub'+field_id+'-label'))
			document.getElementById('sub'+field_id+'-label').style.display = 'none';
		selectbox.options.add(optn);
	}
}

function addSubOption(selectbox,text,value)
{
	var optn = document.createElement("OPTION");
	optn.text = text;
	optn.value = value;
	if(optn.text != '' && optn.value != '') {
		document.getElementById('subsub'+field_id).style.display = 'block';
			if(document.getElementById('subsub'+field_id+'-wrapper'))
			document.getElementById('subsub'+field_id+'-wrapper').style.display = 'block';
			if(document.getElementById('subsub'+field_id+'-label'))
			document.getElementById('subsub'+field_id+'-label').style.display = 'block';
		selectbox.options.add(optn);
	} else {
		document.getElementById('subsub'+field_id).style.display = 'none';
			if(document.getElementById('subsub'+field_id+'-wrapper'))
			document.getElementById('subsub'+field_id+'-wrapper').style.display = 'none';
			if(document.getElementById('subsub'+field_id+'-label'))
			document.getElementById('subsub'+field_id+'-label').style.display = 'none';
		selectbox.options.add(optn);
	}
}

function changesubcategory(subcatid, thisObjectId, subsubcat_id) {

	var sub_field_id = thisObjectId.split('sub');
	field_id = sub_field_id[1]; 

	if(document.getElementById('buttons-wrapper')) {
		document.getElementById('buttons-wrapper').style.display = 'none';
	}

	document.getElementById('subsub'+field_id+'_backgroundimage').style.display = 'block';
	document.getElementById('subsub'+field_id).style.display = 'none';
	if(document.getElementById('subsub'+field_id+'-label'))
		document.getElementById('subsub'+field_id+'-label').style.display = 'none';

	document.getElementById('subsub'+field_id+'_backgroundimage').innerHTML = '<img src="application/modules/Core/externals/images/loading.gif" alt="" /></center>';

	var request = scriptJquery.ajax({
		url : sitefaq_subsubcategory_url,
		dataType : 'json',
		data : {
			format : 'json',
			subcategory_id_temp : subcatid
		},
		success : function(responseJSON) {
			if(document.getElementById('buttons-wrapper')) {
				document.getElementById('buttons-wrapper').style.display = 'block';
			}
			document.getElementById('subsub'+field_id+'_backgroundimage').style.display = 'none';
			clear('subsub'+field_id);
			var subsubcatss = responseJSON.subsubcats;

			addSubOption(document.getElementById('subsub'+field_id)," ", '0');
			for (i=0; i< subsubcatss.length; i++) {
				addSubOption(document.getElementById('subsub'+field_id), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
			}

			if(subsubcat_id)
				document.getElementById('subsub'+field_id).value = subsubcat_id;
		}
	});
	en4.core.request.send(request);
}