en4.document = {};

en4.document.saveDocument = {

	saveUrl: en4.core.baseUrl+'admin/document/import/bulk-save',
	completeUrl: en4.core.baseUrl+'admin/document/import/after-bulk-save',
	loadUrl: '',
	formId:'',
	counter:0,
	chunkData: new Array(),
	processStatus: '',
	documentData:{},
	total:0,
	savedCount:0,
	params: new Array(),
	referer:'',

	load: function(){
		
		scriptJquery('.loader').css('display','block');
		scriptJquery('#downloadCustom').css('display','none');
		scriptJquery('.status').set('html','Checking data...');
		scriptJquery('ul.form-errors').remove();

		// var formData = scriptJquery(this.formId).toQueryString().parseQueryString();
		var formData = {};
	    scriptJquery(this.formId).serializeArray().forEach((item)=>{
	        formData[item.name] = item.value;
	    });

		this.params = formData;
		en4.core.request.send(scriptJquery.ajax({
	      url: this.loadUrl,
	      dataType: 'json',
	      data: {
	        format: 'json',
	        data: formData,
	      },
	      success: function(responseJSON) {
	      		console.info(responseJSON);

	      		if(responseJSON.status == 'error'){
	      			
	      			var errorHtml = '<ul class="form-errors">';
	      			var noErrorDownload = true;
	      			for (const [error, name] of Object.entries(responseJSON.errors)) {
	      				if(name == 'Domain Name'){
	      					noErrorDownload = false;
	      					errorHtml+='<li>'+name+'<ul class="errors"><li>'+error+'</li></ul></li>';
	      				}
					}
	      			if(noErrorDownload){
		      			for (const [error, name] of Object.entries(responseJSON.errors)) {
		      				if(name == 'Domain Name'){
	      						errorHtml+='<li>'+name+'<ul class="errors"><li>'+error+'</li></ul></li>';
		      					console.log(name + ':' + error);
		      				}
						}
		      			scriptJquery('#downloadCustom').css('display','block');
		      		}	
	      			
	      			errorHtml+='</ul>';
	      			console.log(errorHtml);
	      			scriptJquery('.loader').css('display','none');
	      			scriptJquery('.status').html(errorHtml);
	      			
	      			var type_of_insertion = responseJSON.type_of_insertion;
	      				
      				maleUsers = type_of_insertion.maleUser;
      				femaleUsers = type_of_insertion.femaleUser;
      				bothUsers = type_of_insertion.bothUser;

	      		} else if (responseJSON.status == 'success' && responseJSON.data && responseJSON.data.length > 0) {
	      			en4.document.saveDocument.documentData = responseJSON.data;
	      			en4.document.saveDocument.total = en4.document.saveDocument.documentData.length;
	      			en4.document.saveDocument.processSave();
	      		}
	      },
	      complete: function(response) {
	        // console.info(response);
	      },
	      error: function(error){
	      	console.log(error);
	      }
	    }));
	},
	complete: function() {
		
		var request = scriptJquery.ajax({
	     	url: en4.document.saveDocument.completeUrl,
	     	dataType: 'json',
	  		data: {
	        	format: 'json',
	        	referer: en4.document.saveDocument.referer,
	        	params: en4.document.saveDocument.params,
	      	},
	      	success: function(responseText) {
	      		if (responseText.status=='success') {
					en4.document.saveDocument.afterComplete();
	      		} else if (responseText.status=='error'){
	      			en4.document.saveDocument.showError(responseText.msg);
	      		}
	      	},
	      	complete: function(response) {
	         	console.info(response);
	      	},
	      	error: function(error){
	      		console.log(error);
	      	}
	    });
		en4.core.request.send(request);				

	},
	afterComplete: function(){

		if(this.referer == 'add-bulk-data-csv'){

			var type_of_insertion = en4.document.saveDocument.params.type_of_insertion;
				
			if(type_of_insertion == 1){

				maleUsers = 0;
				if(femaleUsers == 0){
					bothUsers = 0;
				}
			}else if(type_of_insertion == 2){

				femaleUsers = 0;
				if(maleUsers == 0){
					bothUsers = 0;
				}
			}else if(type_of_insertion == 3){

				bothUsers = 0;
				maleUsers = 0;
				femaleUsers = 0;
			}						

			scriptJquery('.loader').css('display','none');
			var notice = '<ul class="form-notices"><li>'+en4.document.saveDocument.savedCount+' Documents Created Successfully.</li></ul>';
			scriptJquery('.status').html(notice);
		
		}else if(this.referer == 'edit'){

			scriptJquery('.loader').css('display','none');
			var notice = '<ul class="form-notices"><li>'+en4.document.saveDocument.savedCount+' Documents Created Successfully.</li></ul>';
			scriptJquery('.status').html(notice);

			setTimeout(function(){ window.location.href = en4.document.saveDocument.params['redirect']; }, 1500);	
		}

	},
	processSave: function(){

		if(this.clean()){
			
			if( this.documentData.length > 0 && this.processStatus == ''){
				
				this.processStatus = 'start';
			}else if( this.documentData.length == 0 && this.processStatus == 'start'){
				
				this.processStatus = 'complete';
				this.complete();
			}
			else if( this.documentData.length <= 0 ){
				alert('Data Not Found');
				return;
			}

			var chunkReady = this.prepareChunk();

			if(chunkReady){
				this.save();	
			}
		}

	},
	clean: function(){

		var data = new Array();
		var flag = false;
		var cleanRun = false;
		scriptJquery(this.documentData).each(function(index, user) {
			if(en4.document.saveDocument.documentData[index] != null){
				data.push(user);
			}
			if(index+1 == en4.document.saveDocument.documentData.length){
				flag = true;
			}
			cleanRun = true;
		});
		
		if(flag){
			this.documentData = new Array();
			this.documentData = data;
			return true;
		}else if(this.documentData[0] == null){
			this.documentData = data;
			return true;
		}
	},
	getChunk: function(user,index,data){
		
		if(en4.document.saveDocument.counter <= 10 && user){
			
			en4.document.saveDocument.chunkData[index] = user;
			delete en4.document.saveDocument.documentData[index];
			en4.document.saveDocument.counter++;
		}
	},
	prepareChunk: function(){

		this.chunkData = new Array();
		this.counter = 1;
		this.documentData.some(this.getChunk);
		
		if(this.chunkData.length<=10){
			return true;
		}
	},
	save:function(){
		
		if(this.processStatus != 'start'){
			return;
		}
		if(this.chunkData.length == 0 ){
			return;
		}
		
		// save the chunk extracted
		var request = scriptJquery.ajax({
	      url: en4.document.saveDocument.saveUrl,
	      dataType: 'json',
	      data: {
	        format: 'json',
	        referer: en4.document.saveDocument.referer,
	        params: en4.document.saveDocument.params,
	        data: en4.document.saveDocument.chunkData,
	      },
	      success: function(responseText){
	      		if(responseText.status=='success'){
	      			en4.document.saveDocument.savedCount += responseText.count; 
	      			scriptJquery('.status').html(en4.document.saveDocument.savedCount+" Documents Created Successfully.");
	      			en4.document.saveDocument.processSave();
	      		}else if(responseText.status=='error'){
	      			en4.document.saveDocument.showError(responseText.msg);
	      		}
	      },
	      complete: function(response) {
	         console.info(response);
	      },
	      error: function(error){
	      	console.log(error);
	      }
	    });

	    en4.core.request.send(request);		
	},
	showError:function(error){
		scriptJquery('.loader').css('display','none');
		alert(error);
	}

}