<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<style type="text/css">
    #TB_window iframe {
        width: 100% !important;
        min-height: 200px !important;
    }
    .import_link{
        float:right;
    }
</style>

<h2>
  <?php  echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
<div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
</div>
<?php endif; ?>

<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'import','action' => 'manage'), $this->translate('Manage CSV Import Files'), array('class' => 'buttonlink icon_document_import')) ?><br/><br/>



<div class="importlisting_form">
    <div>
        <h3><?php echo $this->translate('Import Document Detail from a CSV file');?></h3>

        <p>
		 <?php echo $this->translate("This tool allows you to import Document details corresponding to the entries from a .csv file. Here, you can also download an example .csv template file as per the selected Document Profile Type available on your website. Before starting to use this tool, please read the following points carefully.");?>
        </p>


        <ul class="importlisting_form_documents">

            <li>
				<?php echo $this->translate("1. Don't add any new column in the csv file from which importing has to be done.");?>
            </li>
<br>
            <li>
				<?php echo $this->translate("2. The data in the files should be pipe('|') separated and in a particular format or ordering. So, there should be no pipe('|') in any individual column of the CSV file . If you want to add comma(',') separated data in the CSV file, then you can select the comma(',') option during the CSV file upload process. [Note: There is one drawback of using the comma(',') separated data that you will not be able to use comma in fields with multi-option Verification, or any other field which you have created for a particular profile type for the entries in the CSV file.]");?>
            </li>
<br>

            <li>
        <?php echo $this->translate('3. Document Title, Document Description, Category are the required fields for all the entries in the file.');?>

            </li>
            <br>
            <li>
				<?php echo $this->translate("4. The process to import document files and profile pictures for listings via the CSV file is as follows:");?>
                <br><?php echo $this->translate('Make two different zipped folder containing all the document files and photos to be uploaded and mention the name of the document files and pictures in the csv file with the associated Document detail to be imported. You can later upload the folder from the “Manage CSV Import Files” section. [Note: To allow document files and photos folder to be uploaded on your site successfully, please make sure that the php_zip extension is installed on your server.]');?>
            </li>
<br>
            <li>
				<?php echo $this->translate("5. You can import maximum of 500 Documents’ details at a time and if you want to import more, you have to repeat the whole process again. For example, you have to import 750 Documents’ details, then, you have to create 2 CSV files - one with 500 entries and another with 750 entries corresponding to the Documents’ details. After that, just import both the files using 'Import CSV Files’ option.");?>
            </li>
<br>
            <li>
				<?php echo $this->translate("6. Files must be in the CSV format to be imported.");?>
            </li>
<br>

        </ul>

        <br />

        <iframe src="about:blank" style="display:none" name="downloadframe"></iframe>
  <?php if( $this->directDownload ) : ?>


        <a href="<?php echo $this->url(array( 'module'=>'document', 
                                            'controller' => 'import', 
                                            'action' => 'download-sample',
                                            'directDownload' => true, 
                                            'profile_type' => $this->profileType, 
                                          )
                                    ) ?>">
          <?php echo $this->translate('Download example CSV template file')?>
        </a> 
         <?php else: ?>
        <a  href="<?php echo $this->url(array( 'module' => 'document', 
                                            'controller' => 'import', 
                                            'action' => 'download-sample')) ?>" 
            class="smoothbox">
          <?php echo $this->translate('Download example CSV template file')?>
        </a>
    <?php endif;?>

	  <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'import', 'action' => 'import'), $this->translate('Import CSV Files'), array('class' => 'smoothbox import_link buttonlink icon_document_import')) ?>

        <br />
        <br />

    </div>
</div>		
