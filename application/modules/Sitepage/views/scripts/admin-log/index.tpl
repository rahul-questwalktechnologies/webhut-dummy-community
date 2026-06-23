<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.php 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>
<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs clr'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>

<h3><?php echo $this->translate("Import History Browser") ?></h3>

<p>
  <?php echo $this->translate("Import history is helpful for troubleshooting and debugging. You can track a complete importing process over here. Select the history you would like to view below.") ?>
</p>

<br />

<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitepage', 'controller' => 'importlisting', 'action' => 'index'), $this->translate('Import a new file'), array('class'=> 'buttonlink icon_sitepage_admin_import')) ?>

<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitepage', 'controller' => 'importlisting', 'action' => 'manage'), $this->translate('Manage CSV Import Files'), array('class'=> 'buttonlink icon_sitepage_admin_import_manage')) ?>
<br /><br />

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {
    var el = document.getElementsByClassName('admin_logs')[0];
    if( el ) {
      window.scrollTo(0, el.scrollHeight);
    }

    if (document.getElementById('clear')) {
      document.getElementById('clear').addEventListener('click', function() {
        if( document.getElementById('file').value.trim() == '' ) {
          return;
        }
        var url = '<?php echo $this->url() ?>?clear=1';
        url += '&file=' + encodeURI(document.getElementById('file').value);
        document.getElementById('filter_form').action = url;
        document.getElementById('filter_form').method = 'POST';
        document.getElementById('filter_form').submit();
          ;
      });
    }

    if (document.getElementById('download')) {
      document.getElementById('download').addEventListener('click', function() {
        if( document.getElementById('file').value.trim() == '' ) {
          return;
        }
        var url = '<?php echo $this->url(array('action' => 'download')) ?>';
        url += '?file=' + encodeURI(document.getElementById('file').value);
        document.body = (new IFrame({
          src : url,

          styles : {
            display : 'none'
          }
        }));
      });
    }

  });
</script>

<?php if( !empty($this->formFilter) ): ?>
  <div class="admin_search">
    <div class="search">
      <?php echo $this->formFilter->render($this) ?>
    </div>
  </div>

  <br />
<?php endif; ?>

<?php if( $this->error ): ?>
  <ul class="form-notices">
    <li>
      <?php echo $this->error ?>
    </li>
  </ul>
<?php endif; ?>

<?php if( !empty($this->logText) ): ?>

  <div class="admin_logs_container">

    <div class="admin_logs_info">
      <?php echo $this->translate(
        'Showing the last %1$s lines, %2$s bytes from the end. The file\'s size is %3$s bytes.',
        $this->locale()->toNumber($this->logLength),
        $this->locale()->toNumber($this->logSize - $this->logOffset),
        $this->locale()->toNumber($this->logSize)
      ) ?>
    </div>
    <br />

    <div class="admin_logs">
      <pre><?php echo $this->logText ?></pre>
    </div>
    
  </div>
<?php endif; ?>
