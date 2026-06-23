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

<script type="text/javascript">
	var fileimport_id;
	function startImporting(file_id) {
	  var confirmation =  confirm('If you want import profile photos also with the listing import then use "Upload Photos" link for photos." \n\n If you do not want upload photos or already uploaded then click on "Ok" button otherwise "click" on Cancel button.');
	  if(confirmation == true) {
			Smoothbox.open(document.getElementById('startImporting').innerHTML);
			fileimport_id = file_id;
			en4.core.request.send(scriptJquery.ajax({
				url : en4.core.baseUrl+'admin/document/index/data-import?fileimport_id='+fileimport_id,
				method: 'get',
				data : {
					//'format' : 'json',
				},
				success : function(responseJSON) {
					parent.window.location.reload();
					parent.Smoothbox.close();		
				}
			}))
		}
	}
  
  

	

	function multiDelete()
	{
		
		var input = scriptJquery('input.checkbox[type="checkbox"]:checked');
	    if( input.length == 0) {
				alert('Please select atleast one row.');
				 return ;
		} 

		if(confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure that you want to delete the selected file entries? If yes, these entries will not be recoverable once deleted.")) ?>')) {
      		scriptJquery('#multidelete_form').submit();
   		}
	}
  
	function selectAll()
	{
		var i;
		var multidelete_form = document.getElementById('multidelete_form');
		var inputs = multidelete_form.elements;
		for (i = 1; i < inputs.length - 1; i++) {
			if (!inputs[i].disabled) {
				inputs[i].checked = inputs[0].checked;
			}
		}
	}
  
	var currentOrder = '<?php echo $this->order ?>';
  var currentOrderDirection = '<?php echo $this->order_direction ?>';
  var changeOrder = function(order, default_direction){

    if( order == currentOrder ) {
      document.getElementById('order_direction').value = ( currentOrderDirection == 'ASC' ? 'DESC' : 'ASC' );
    } else {
      document.getElementById('order').value = order;
      document.getElementById('order_direction').value = default_direction;
    }
    document.getElementById('filter_form').submit();
  }

</script>

<h2>
  <?php  echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
<div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
</div>
<?php endif; ?>

<div class='admin_search'>
  <?php echo $this->formFilter->render($this) ?>
</div>


<?php if($this->paginator->getTotalItemCount()): ?>	


<h3><?php echo $this->translate("Manage CSV Import Files"); ?></h3>
	<p class="form-description"><?php echo $this->translate('This page contains all the CSV files uploaded by you for importing Document details from them. Upload the folder containing profile pictures of the Documents and files by using the “Upload Photos” and “Upload Files” link respectively. You can edit the CSV file to import the Documents enlisted in it.'); ?></p> 

	
	<br />
	<div class="admin_files_document">
		<?php $documentInfo = $this->paginator->getPages(); ?>
		<?php echo $this->translate("Showing ");?><?php echo $documentInfo->firstItemNumber ?>-<?php echo $documentInfo->lastItemNumber ?><?php echo $this->translate(" of "); ?><?php echo $documentInfo->totalItemCount ?><?php echo $this->translate(" files.")?>
	</div>


	<form id='multidelete_form' name='multidelete_form' method="post" action="<?php echo $this->url(array('action' => 'multi-delete'));?>" onSubmit="return false;">
		<table class='admin_table' width='100%'>
			<thead>
				<tr>
					<th width="1%" align="left"><input onclick="selectAll()" type='checkbox' class='checkbox'></th>
					<th width="1%" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('fileimport_id', 'ASC');"><?php echo $this->translate('Id'); ?></a></th>
					<th width="30%" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('filename', 'ASC');"><?php echo $this->translate('File Name'); ?></a></th>
					<th width="15%" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('creation_date', 'ASC');"><?php echo $this->translate('Upload Date / Time'); ?></a></th>							
					<th width="10%" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('status', 'ASC');"><?php echo $this->translate('Status'); ?></a></th>
					<th width="20%" align="left"><?php echo $this->translate('Options'); ?></th>
				</tr>
			</thead>
			<tbody>
			<?php foreach( $this->paginator as $item ):?>
				<tr>
					<td width="1%">
            <?php if($item->status == 'Running'):  ?>
              <input name='d_<?php echo $item->fileimport_id;?>' type='checkbox' disabled="disabled" class='checkbox' value="<?php echo $item->fileimport_id ?>"/>           
            <?php else: ?>
              <input name='d_<?php echo $item->fileimport_id;?>' type='checkbox' class='checkbox' value="<?php echo $item->fileimport_id ?>"/>
            <?php endif; ?>
					</td>
					<td width="1%">
						<?php echo $item->fileimport_id ?>
					</td>
			
					<td width="30%">
						<span title='<?php echo $item->filename; ?>'>
							<?php $widget_title = strip_tags($item->filename);
							$widget_title = Engine_String::strlen($widget_title) > 50 ? Engine_String::substr($widget_title, 0, 50) . '..' : $widget_title;?>
							<?php echo $widget_title ?>
						</span>
					</td>

					<td width="15%">
						<?php echo $item->creation_date ?>
					</td>
						
					<td width="10%">
						<span title='<?php echo $item->status; ?>'>
							<?php if($item->status == 'Pending'):?>
								<?php echo $this->translate("Pending"); ?>
							
							<?php endif; ?>
						</span>
					</td>

					<td width="20%" style="text-align:left;">
								<!-- <a href="javascript:void(0);" onclick='startImporting("<?php echo $item->fileimport_id; ?>");'><?php echo $this->translate('Start') ?></a> -->
								<!-- | -->
								<!-- <?php //echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'index', 'action' => 'save', 'fileimport_id' => $item->fileimport_id), $this->translate('save'), array('class' => 'smoothbox')) ?> -->
								<!-- | -->
							<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'import', 'action' => 'edit', 'fileimport_id' => $item->fileimport_id), $this->translate('Edit')) ?>
							|
							<?php //echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'index', 'action' => 'delete', 'fileimport_id' => $item->fileimport_id, 'forceStop' => 1), $this->translate('Stop')) ?>
							<!-- | -->

							<!-- // Check if user cover  photo is uploaded or not -->
							
						<a href="javascript:void(0);" onclick="javascript:uploadphoto('<?php echo $item->fileimport_id;?>',0);"><?php echo $this->translate('Upload Documents'); ?></a>
                                                |
						<a href="javascript:void(0);" onclick="javascript:uploadphoto('<?php echo $item->fileimport_id;?>',1);"><?php echo $this->translate('Upload Profile Photos'); ?></a>
					</td>
				</tr>
				<?php endforeach; ?>
			</tbody>
		</table>

		<br /><?php echo $this->paginationControl($this->paginator, null, null); ?>

		<br />
		&nbsp;<button type='submit' name="delete" onclick="return multiDelete()"><?php echo $this->translate('Delete Selected'); ?></button>	&nbsp;&nbsp;&nbsp;
    
	</form>

<?php else:?>
	<div class="tip">
		<span>
			<?php echo $this->translate('You have not imported any file yet.'); ?>
		</span>
	</div>	
<?php endif; ?>



<script type="text/javascript" >
  function uploadphoto(fileimport_id,type) {
    var zip_enabled = '<?php echo extension_loaded('zip');?>';
    if(zip_enabled != '') {
      window.location.href = en4.core.baseUrl+'admin/document/import/upload-document/fileimport_id/'+fileimport_id+'/type/'+type;
    }
    else {
      alert('You have not enabled the php_zip extension on your server. Please enable it to upload photos.');
    }
    
  }
</script>
