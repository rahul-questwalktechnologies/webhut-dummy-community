<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manage.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<style type="text/css">
	input[type=text].error{

		border: 2px solid #FF0000;
	}
	select.error{

		border: 2px solid #FF0000;
	}
	td.error{
		max-width:305px !important; 
		max-height: 43px !important; 
		overflow:auto;
	}
	.status{
		margin: 10px;
	}
	.loader{
		    border: 5px solid #f3f3f3;
		    -webkit-animation: spin 1s linear infinite;
		    animation: spin 1s linear infinite;
		    border-top: 5px solid #555;
		    border-radius: 50%;
		    width: 25px;
		    height: 25px;
		    margin: 10px;
	}
	@-webkit-keyframes spin {
	  	0% { -webkit-transform: rotate(0deg); }
	  	100% { -webkit-transform: rotate(360deg); }
	}
	@keyframes spin {
	  	0% { transform: rotate(0deg); }
	  	100% { transform: rotate(360deg); }
	}	
</style>
<?php 
	$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/saveDocument.js');
?>
<script type="text/javascript">
  	var page = Number("<?php echo $this->page; ?>");
  	var totalCount = Number("<?php echo $this->totalCount; ?>");
  	var itemCountPerPage = Number("<?php echo $this->itemCountPerPage ?>");
  	var loading = false;
  	setInterval(function(){
  
	  	var totalHeight, currentScroll, visibleHeight;
		  
		  	if (document.documentElement.scrollTop){ 
		  		currentScroll = document.documentElement.scrollTop; 
		  	}else{ 
		  		currentScroll = document.body.scrollTop; 
		  	}
		  
		  	totalHeight = document.body.offsetHeight;
		  	visibleHeight = document.documentElement.clientHeight;
		  
		  	
		  	if(totalHeight <= currentScroll + visibleHeight && !loading){
		    	scriptJquery('#data_loading').css('display','block');
		    	page = page + 1;
		    	var items = 0;
		    	if((totalCount/itemCountPerPage) >= 1){
		    		items = itemCountPerPage;
		    	}else{
		    		items = totalCount%itemCountPerPage;
		    	}
		    	totalCount = totalCount - items;
		    	if(totalCount <= 0){
		    		scriptJquery('#data_loading').css('display','None');
		    		scriptJquery('#message').html( 'There is no more data in this file.' );
		    		page--;
		    		return;
		    	}
		    	loading = true;
		    	en4.core.request.send(scriptJquery.ajax({
					'url' : "<?php echo $this->url(array('action'  => 'edit'));?>",
   					'data' : {
                        'format' : 'json',
                        'fileimport_id': '<?php echo $this->fileImportId ?>',
                        'is_ajax': 1,
                        'page':page,
                        'sNo' : sNo,
                        'type' :'post',        
            		},
					success : function(responseJSON){
						responseJSON = JSON.parse(responseJSON);
						sNo = responseJSON.sNo;
						loading = false;
						data = document.getElementById('admin_table').getElementsByTagName('tbody')[0].innerHTML + responseJSON.data;;
						document.getElementById('admin_table').getElementsByTagName('tbody')[0].innerHTML = '';
						document.getElementById('admin_table').getElementsByTagName('tbody')[0].innerHTML = data;
					}
				}));
		  	}   
	}, 500);
  var 	importRequest = false;
  function multiImport() {
	
	var input = scriptJquery('input.checkbox[type="checkbox"]:checked');
    if( input.length == 0) {
			alert('Please select atleast one row.');
			 return ;
	}     
    var confirmation_check = confirm('<?php echo $this->string()->escapeJavascript($this->translate("Selected entries will get imported on your website.")) ?>');
    
    if(confirmation_check == false) { return; }

  	var data = {};

		scriptJquery.each(input, function(index, obj) {
  		row = '.data_'+obj.value;
  		rowData = scriptJquery('input'+row);
  		var dataRow = {};
			scriptJquery.each(rowData, function(index, obj) {
  			if(obj.name != undefined){
  				dataRow[obj.name] = obj.value;
  			}	
  		});
  		if(obj.value != undefined){
  			data[obj.value] = dataRow;
  		}
  	});
  	if(importRequest){
  		return;
  	}
  	importRequest = true;
  	data = JSON.stringify(data);
  	var file = '<?php echo $this->fileImportId ?>';
		scriptJquery('.loader').css('display','block');
		scriptJquery('.status').html('Checking Data...');
  	en4.core.request.send(scriptJquery.ajax({
			'url' : "<?php echo $this->url(array('action'  => 'bulk-insertion'));?>",
			'dataType' : 'POST',
 			'data' : {
        'format' : 'json',
        'data':data,
        'fileimport_id':  file,
        'type' :'post'        
        },
        error: function(error){
  				console.log(error);
        },
				success : function(responseJSON) {
					importRequest = false;
					var path = en4.core.baseUrl + 'admin/document/import/edit/fileimport_id/' + '<?php echo $this->fileImportId; ?>';
					
					en4.document.saveDocument.params = {fileId:file,keys:responseJSON.keys,redirect:path}; 
					en4.document.saveDocument.referer = 'edit' ;
					en4.document.saveDocument.documentData = responseJSON.data;
					
					if(responseJSON.data.length == 0){
						scriptJquery('.loader').css('display','none');
						scriptJquery('.status').html('');
						window.location.href = path;	
					} else{
						en4.document.saveDocument.processSave();
					}

				}
			}));
  	}
  	
	function multiDelete() {
		
		var input = scriptJquery('input.checkbox[type="checkbox"]:checked');
		
		if( input.length == 0) {
			alert('Please select atleast one row.');
		}
		else {
			if(confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure that you want to delete the selected file entries? If yes, these entries will not be recoverable once deleted.")) ?>')) {
	     		scriptJquery('#multidelete_form').submit();
			}
		}
			
	}

	function selectAll()
	{
		var i;
		var inputs = scriptJquery('input.checkbox[type="checkbox"]');
		var selectAll = scriptJquery('input.checkboxAll[type="checkbox"]')[0];
		for (i = 0; i < inputs.length; i++) {
		    if (!inputs[i].disabled) {
		    	inputs[i].checked = selectAll.checked;
		    }
	  	}
	}
		
</script>
<h2>
  <?php  echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?>
</h2>
		<?php if (engine_count($this->navigation)): ?>
			<div class='seaocore_admin_tabs'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
			<?php endif; ?>
			<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'import', 'action' => 'manage'), $this->translate('Manage CSV Import Files'), array('class' => 'buttonlink icon_document_import')) ?>
			<?php  if($this->TotalNumberRow > 0) :?>
			<div style="margin: 5px;padding: 5px;">	
				<h3>File: <?php echo $this->fileName; ?></h3>
			</div>
			<button type='submit' name="delete" onclick="multiDelete()" ><?php echo $this->translate('Delete Selected'); ?></button>&nbsp;&nbsp;&nbsp;
			<button name="multi_import" onclick="multiImport()" ><?php echo $this->translate('Import Selected'); ?></button>

			<form id='multidelete_form' name='multidelete_form' method="post"  onsubmit='return multiDelete()' action="<?php echo $this->url(array('action' => 'delete-data'));?>">
				<div style="padding: 5px; margin: 5px; margin-left: 0px;">
					<?php echo $this->totalCount." Document's Data found." ?> 
				</div>
				<div class='loader' style="display: none"></div>
				<div class='status'></div>
				<div style="width: 100%; overflow:auto;">
					<table class='admin_table' width='100%' id = 'admin_table'>
						<thead>
							<tr>
								<th width="1%" align="left"><input onclick="selectAll()" type='checkbox' class='checkboxAll'></th>
								<th width="1%" align="left">
									<a href="javascript:void(0);" >
										<?php echo $this->translate('S No.'); ?>
									</a>
								</th>	
								<?php	if($this->errorCount > 0): ?> 
											<th width="1%" align="left">
												<a href="javascript:void(0);" >
													<?php echo $this->translate('Errors'); ?>
												</a>
											</th>
								<?php   endif; ?>
								<?php foreach( $this->nameLabels as $column_name ) :?>
									<?php 	if(strtolower($column_name) == 'profile type' || strtolower($column_name) == 'save' ) { 
												continue ;
											} 
									?>
									<th width="1%" align="left">
										<a href="javascript:void(0);" >
											<?php echo $this->translate($column_name); ?>
										</a>
									</th>
								<?php endforeach;?>

							</tr>
						</thead>
						<tbody>
							<?php foreach( $this->paginator as $item ) : ?>
								<tr >
									<td>
										<input name="d_<?php echo $item['unique_Id'];?>" type="checkbox" class="checkbox" value="<?php echo $item['unique_Id'] ?>"/>
									</td>
									<td>
										<b><?php echo $this->sNo++; ?></b>
									</td>
									<?php $errors = json_decode($item['error_is']); ?>
									<?php $renderError = false; ?>
									<?php foreach( $item as $key =>$getColumnItem ) : ?>
                                                                        <?php if(!isset($this->nameLabels[$key])):
                                                                            continue;
                                                                        endif;
?>
										<?php 	if( !$renderError && $this->errorCount > 0) : $renderError = true; ?>
													<td class='error'>
														<div width="100%" align="left"  style="width:215px; max-width:305px !important; max-height: 43px !important; overflow:auto;  "> 
															<?php
																 
															?>
															<ul>
																<?php foreach ($errors as $name=>$error) { ?>
																		<li>
																			<?php echo $this->nameLabels[$name].' : '.$error; ?>
																		</li>	
																<?php } ?>
															</ul>
														</div>
													</td>
										<?php 	endif; ?>
									<?php 
										$errorClass = "";
										if(array_key_exists($key, $errors)){
											$errorClass = "error";
										}
									?>
									
									<?php if($key == 'unique_Id' || $key == 'error_is') { continue ;}  ?>
									<td width="100%" align="left">
										<input name="<?php echo $key ?>" class="data_<?php echo $item['unique_Id'].' '.$errorClass;?>" type="text" id="<?php echo $this->fileImportId;?>" value="<?php echo $getColumnItem; ?>"/>
									</td>
								
									<?php endforeach;?>
								</tr>		
							<?php endforeach; ?>
						</tbody>
					</table>
				</div>
			</form>
			<div id="data_loading" style="display: none;">
		    	<img src="<?php echo $this->layout()->staticBaseUrl.'application/modules/Document/externals/images/loading.gif' ?>" alt="Loading">Loading ...
		    </div>
		    <div id='message'></div>
		<?php endif; ?>
		<script type="text/javascript">
			var sNo = Number('<?php echo $this->sNo ?>');
		</script>


