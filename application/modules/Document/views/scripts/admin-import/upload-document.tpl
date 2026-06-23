<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload-photo.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<h2>
  <?php  echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?>
</h2>
 <?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'externals/fancyupload/Swiff.Uploader.js')
    ->appendFile($this->layout()->staticBaseUrl . 'externals/fancyupload/Fx.ProgressBar.js')
    ->appendFile($this->layout()->staticBaseUrl . 'externals/fancyupload/FancyUpload2.js');
  $this->headLink()
    ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/fancyupload/fancyupload.css');
  $this->headTranslate(array(
    'Overall Progress ({total})', 'File Progress', 'Uploading "{name}"',
    'Upload: {bytesLoaded} with {rate}, {timeRemaining} remaining.', '{name}',
    'Remove', 'Click to remove this entry.', 'Upload failed',
    '{name} already added.',
    '{name} ({size}) is too small, the minimal file size is {fileSizeMin}.',
    '{name} ({size}) is too big, the maximal file size is {fileSizeMax}.',
    '{name} could not be added, amount of {fileListMax} files exceeded.',
    '{name} ({size}) is too big, overall filesize of {fileListSizeMax} exceeded.',
    'Server returned HTTP-Status <code>#{code}</code>',
    'Security error occurred ({text})',
    'Error caused a send or load operation to fail ({text})',
  ));
?>

<?php if (engine_count($this->navigation)): ?>
<div class='seaocore_admin_tabs'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>


<br /><br />

<script type="text/javascript">

    var importfile_id = '<?php echo $this->importfile_id; ?>';

    var up;
    var swfPath = '<?php echo $this->layout()->staticBaseUrl . 'externals/fancyupload/Swiff.Uploader.swf' ?>';
    var extraData = {
        format: 'json',
        path: '<?php echo $this->relPath ?>'
    };
    var successCount = 0;
    var failureCount = 0;
    window.addEventListener('DOMContentLoaded', function () {
        up = new FancyUpload2(scriptJquery('#demo-status'), scriptJquery('#demo-list'), {
            verbose: true,
            appendCookieData: true,
            // set cross-domain policy file
            policyFile: '<?php echo (_ENGINE_SSL ? 'https://' : 'http://') 
          . $_SERVER['HTTP_HOST'] . $this->url(array(
            'controller' => 'cross-domain'), 
            'default', true) ?>',
            url: scriptJquery('#form-upload').action + '?ul=1',
            // + '?fileimport_id/' + fileimport_id,
            path: swfPath,
            typeFilter: {
            },
            target: 'demo-browse',
            data: extraData,
            onLoad: function () {
                scriptJquery('#demo-status').css('display', '');
                scriptJquery('#demo-fallback').remove();
                this.target.on({
                    click: function () {
                        return false;
                    },
                    mouseenter: function () {
                        this.addClass('hover');
                    },
                    mouseleave: function () {
                        this.removeClass('hover');
                        this.blur();
                    },
                    mousedown: function () {
                        this.focus();
                    }
                });
                scriptJquery('#demo-clear').on('click', function () {
                    up.remove(); // remove all files
                    return false;
                });
            },
            onSelectFail: function (files) {
                files.each(function (file) {
                    // custom changes, title property is removed as it was using the lower then version 6 code check lower then 6 version for refrence
                    scriptJquery.crtEle('li', {
                        'class': 'validation-error',
                        html: file.validationErrorMessage || file.validationError,
                        events: {
                            click: function () {
                                this.remove();
                            }
                        }
                    }).inject(this.list, 'top');
                }, this);
            },
            onFileStart: function () {
                // @todo
            },
            onFileRemove: function (file) {
                // @todo
            },
            onSelectSuccess: function () {
                scriptJquery('#uploader-container').css('display', '');
                scriptJquery('#demo-list').css('display', '');
                scriptJquery('#demo-status-current').css('display', '');
                scriptJquery('#demo-status-overall').css('display', '');
                up.start();
            },
            onFileSuccess: function (file, response) {
                var json = new Hash(JSON.decode(response, true) || {});
                if (json.get('status') == '1') {
                    successCount++;
                    file.element.addClass('file-success');
                    file.info.set('html', '<span><?php echo $this->translate("Upload complete.") ?></span>');
                    window.location.href = en4.core.baseUrl + 'admin/document/import/manage';
                } else {
                    failureCount++;
                    file.element.addClass('file-failed');
                    file.info.set('html', '<span>' + (json.get('error') ? (json.get('error')) : '<?php $this->string()->escapeJavascript($this->translate('An unknown error has occurred.')) ?>')) + '</span>';
                }
            },
            onFail: function (error) {
                switch (error) {
                    case 'hidden': // works after enabling the movie and clicking refresh
                        alert("<?php echo $this->string()->escapeJavascript($this->translate("To enable the embedded uploader, unblock it in your browser and refresh (see Adblock).")) ?>");
                        break;
                    case 'blocked': // This no *full* fail, it works after the user clicks the button
                        alert("<?php echo $this->string()->escapeJavascript($this->translate("To enable the embedded uploader, enable the blocked Flash movie (see Flashblock).")) ?>");
                        break;
                    case 'empty': // Oh oh, wrong path
                        alert("<?php echo $this->string()->escapeJavascript($this->translate("A required file was not found, please be patient and we'll fix this.")) ?>");
                        break;
                    case 'flash': // no flash 9+
                        alert("<?php echo $this->string()->escapeJavascript($this->translate("To enable the embedded uploader, install the latest Adobe Flash plugin.")) ?>");
                }
            }
        });
    });

    var showFallbackUploader = function ()
    {
        scriptJquery('#uploader-container').css('display', 'block');
    }


</script>


    <?php if($this->type == 0):?>
<div class="importlisting_form">

    <div>
        <h3><?php echo $this->translate('Upload Files');?></h3>
        <p>
		 <?php echo $this->translate("Below, you can upload a zip folder containing all the files of Documents which you want to import by using the \"Upload Files\" link below. After successfully uploading the zip folder, you can start importing documents by editing the CSV file.
<br /> [Note: Please make sure that files which you have included in the zip folder are of the extensions: .pdf, .ods, .txt.
<br>Please make sure that the name of files which you have included in the zip folder and in CSV file are exactly same.]");?>
        </p>

        <br><br>
			<?php echo $this->htmlLink('javascript:void(0);', $this->translate('Upload Files'), array('id' => 'demo-browse', 'class' => 'buttonlink admin_files_upload', 'onclick' => 'showFallbackUploader();')) ?>


    </div>
</div>
    <?php elseif($this->type == 1):?>
        <?php
        $settings = Engine_Api::_()->getApi('settings', 'core');
        if (!$settings->getSetting('document.thumbnail', 0)) {?>
<div class="seaocore_tip">
    <span>
            <?php echo "Enable ‘Document Thumbnails’ setting from Global Settings of this plugin to start uploading Document’s profile photos."; ?>
    </span>
</div>
       <?php 
       return ;
        } ?>
<div class="importlisting_form">

    <div>
        <h3><?php echo $this->translate('Upload photos');?></h3>
        <p>
		 <?php echo $this->translate("Below, you can upload a zip folder containing all the profile photos of Documents which you want to import by using the \"Upload Photos\" link below. After successfully uploading the zip folder, you can start importing documents by editing the CSV file.
<br /> [Note: Please make sure that photos which you have included in the zip folder are of the extensions: .gif, .jpg, .png, .jpeg.
<br>Please make sure that the name of photos which you have included in the zip folder and in CSV file are exactly same.]");?>
        </p>

        <br><br>
			<?php echo $this->htmlLink('javascript:void(0);', $this->translate('Upload Photos'), array('id' => 'demo-browse', 'class' => 'buttonlink admin_files_upload', 'onclick' => 'showFallbackUploader();')) ?>
    </div>
</div>

    <?php endif;?>

<button onclick="document.location = 'admin/document/import/manage'"><?php echo $this->translate('Back') ?></button>



<div id="uploader-container" class="uploader admin_files_uploader" style="display: none;">
    <div id="demo-fallback">
        <form action="<?php echo $this->url(array('action' => 'upload')) ?>" method="post" id="form-upload" enctype="multipart/form-data">
            <input type="file" name="Filedata" />
            <br />
            <br />

            <input type="hidden" name="ul" value="1" />
            <input type="hidden" name="ut" value="standard" />
        </form>
    </div>
    <div id="demo-status" style="display: none;">
        <div style="display: none;">
            <a href="javascript:void(0);" id="demo-clear" style='display: none;'><?php $this->translate('Clear List') ?></a>
        </div>
        <div class="demo-status-overall" id="demo-status-overall" style="display:none">
            <div class="overall-title"></div>
            <img alt="" src="<?php echo $this->layout()->staticBaseUrl . 'externals/fancyupload/assets/progress-bar/bar.gif' ?>" class="progress overall-progress" />
        </div>
        <div class="demo-status-current" id="demo-status-current" style="display: none">
            <div class="current-title"></div>
            <img alt="" src="<?php echo $this->layout()->staticBaseUrl . 'externals/fancyupload/assets/progress-bar/bar.gif' ?>" class="progress current-progress" />
        </div>
        <div class="current-text"></div>
    </div>
    <ul id="demo-list">
    </ul>
</div>

