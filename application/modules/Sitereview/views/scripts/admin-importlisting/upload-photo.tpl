<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload-photo.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
 
<h2 class="fleft"><?php echo $this->translate('Reviews & Ratings Plugin'); ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>

<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitereview', 'controller' => 'importlisting','action' => 'manage'), $this->translate('Back to Manage Import Files'), array('class' => 'buttonlink seaocore_icon_back')) ?>
<br /><br />
 
<script type="text/javascript">

  function startImporting(file_id) {
    
    Smoothbox.open(scriptJquery('#startImporting').html());
    importfile_id = file_id;
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl+'admin/sitereview/importlisting/data-import?importfile_id='+importfile_id,
      method: 'get',
      data : {
        //'format' : 'json',
      },

      success : function(responseJSON) {
        window.location.href= en4.core.baseUrl+'admin/sitereview/importlisting/manage';
        parent.Smoothbox.close();
          
        }
    }))
  }
</script>

<div id="startImporting" style="display:none;">
  <center class="bold">
    <?php echo $this->translate("Import listings..."); ?>
  </center>
  <center class="mtop10">
    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/loader.gif" alt="Importing sitereviews" />
  </center>
  <br />
  <center><button name="submit" id="submit" type="submit" onclick='stopImoprt();'><?php echo $this->translate("Stop");?></button></center>
</div>

<div class="importlisting_form">
  <div>
    <h3><?php echo $this->translate('Upload photos');?></h3>
    <p>
     <?php echo $this->translate("Below, you can upload a zip folder containing all the profile photos of listings which you want to import by using the \"Upload Photos\" link below. After successfully uploading the folder, you can start importing the csv file by using the \”Start Import\” button. Before starting to use this tool, please read the following points carefully.
<br /> <b>Note</b>: Start Import button will be shown only when the status of file to be imported is pending.");?>
    </p>
    <ul class="importlisting_form_sitereview">
      <li>
        <?php echo $this->translate("First, make the zip folder of photos which you want to upload.");?>
      </li>
      <li>
        <?php echo $this->translate("Please make sure that photos which you have included in the zip folder are of the extensions: .gif, .jpg, .png, .jpeg.");?>
      </li>
      <li>
        <?php echo $this->translate("Please make sure that the name of photos which you have included in the zip folder and csv file are same.");?>
      </li><br />
      <?php echo $this->htmlLink($this->url(array('action' => 'upload')), $this->translate('Upload Photos'), array('id' => 'demo-browse', 'class' => 'smoothbox buttonlink')) ?>
    </ul>
  </div>
</div>

<?php if($this->importFile->status != 'Running' && $this->importFile->status != 'Completed' && empty($this->runningSomeImport)): ?>
    <button onclick='startImporting("<?php echo $this->importFile->importfile_id; ?>");'><?php echo $this->translate('Start Import') ?></button>&nbsp;&nbsp;&nbsp;<b><?php echo $this->translate('After uploading the photos you can start the import.') ?></b>
<?php endif;?>
