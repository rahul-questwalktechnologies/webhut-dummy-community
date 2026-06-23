<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 6590 2016-07-07 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
  <?php echo $this->translate('GIF Player Plugin') ?>
</h2>

<?php if( engine_count($this->navigation) ): ?>
  <div class='tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>
<h3>
  <?php echo $this->translate("Manage GIF Images Collection"); ?>
</h3>
<p>
  <?php echo $this->translate('Below, you can manage GIF images imported from GIPHY or added by you. You can add single or multiple GIF images via ‘Add GIF Images’ or import multiple GIF images from GIPHY via ‘Import Multiple GIF Images’ or a single GIF image via ‘Import Single GIF Image’ link. Set the sequence of GIF images by drag-drop. Option to edit, delete the GIF image and modify associated keywords.
'); ?> 
</p>
<br />
<?php if( !$this->settings('sitegifplayer.giphy.apikey', '') ): ?>
  <div class="tip">
    <span>
      You have not enter the  GIPHY API KEY in GIPHY Integration sections. Please enter the key for import & search GIF images from GIPHY.
    </span>
  </div>
<?php endif; ?>
<div class="collection_info">
  <div>
    <?php if( $this->settings('sitegifplayer.giphy.apikey', '') ): ?>
      <a href="<?php echo $this->url(array('action' => 'add-giphy-images')) ?>" class="buttonlink sitegifplayer_icon_add smoothbox" title="<?php echo $this->translate('Import Multiple GIF Images'); ?>"><?php echo $this->translate('Import Multiple GIF Images'); ?></a>
      <a href="<?php echo $this->url(array('action' => 'upload-giphy-url')) ?>" class="buttonlink sitegifplayer_icon_add smoothbox" title="<?php echo $this->translate('Import Single GIF Image'); ?>"><?php echo $this->translate('Import Single GIF Image'); ?></a>
    <?php endif; ?>
    <a href="<?php echo $this->url(array('action' => 'add-more')) ?>" class="buttonlink sitegifplayer_icon_add" title="<?php echo $this->translate('Add GIF Images'); ?>"><?php echo $this->translate('Add GIF Images'); ?></a>
  </div>
</div>
<div class="clear"></div>
<br />

<div class='admin_search'>
  <?php echo $this->formFilter->render($this) ?>
</div>

<br />
<?php if( engine_count($this->paginator) ): ?>
  <div class='admin_results'>
    <div>
      <?php $count = $this->paginator->getTotalItemCount() ?>
      <?php echo $this->translate(array("%s GIF photo found.", "%s GIF photos found.", $count), $count) ?>
    </div>
  </div>
<?php endif; ?>
<?php if( engine_count($this->paginator) > 0 ): ?>
  <div class="sitegifplayer_collection">
    <form id='saveorder_form' method='post' action='<?php
    echo $this->url()
    ?>'>
      <input type='hidden'  name='order' id="order" value=''/>

      <div id='order-element'>
        <ul>
          <?php foreach( $this->paginator as $photo ): ?>
            <li class="<?php echo $photo->hasInProgress() ? 'giphy_import_progress' : ''; ?>">
              <div class="image">
                <?php
                echo $this->itemPhoto($photo, '', '', array(
                  'align' => 'center'))
                ?>
              </div>
              <div class="info">
                              
                <span class="searchtags"><?php echo $photo->getSearchKeywords() ?></span>
                <span style="float: right;"><?php echo ( $photo->enabled ? $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitegifplayer', 'controller' => 'gifphoto', 'action' => 'enabled', 'photo_id' => $photo->getIdentity()), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitegifplayer/externals/images/admin/enabled1.gif', '', array('title' => $this->translate('Hide in Box')))) : $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitegifplayer', 'controller' => 'gifphoto', 'action' => 'enabled', 'photo_id' => $photo->getIdentity()), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitegifplayer/externals/images/admin/enabled0.gif', '', array('title' => $this->translate('Show in Box')))) ) ?></span>
              </div>
              <div class="actions">
                                <span><input type='checkbox' class='checkbox' title='Select' name='delete_<?php echo $photo->getIdentity(); ?>' value="<?php echo $photo->getIdentity(); ?>" /></span>
               <input type='hidden'  name='order[]' value='<?php echo $photo->getIdentity(); ?>'> 
                              <a href="<?php
                echo $this->url(array('controller' => 'gifphoto', 'action' => 'edit',
                  'photo_id' => $photo->getIdentity()))
                ?>" class="buttonlink aaf_banner_icon_edit smoothbox" title="<?php echo $this->translate('Edit'); ?>"></a>

                <a href="<?php
                echo $this->url(array('controller' => 'gifphoto', 'action' => 'delete',
                  'photo_id' => $photo->getIdentity()))
                ?>" class="buttonlink aaf_banner_icon_delete smoothbox" title="<?php echo $this->translate('Delete Photo'); ?>"></a>
              </div>
            </li>
          <?php endforeach; ?>
        </ul>
      </div>
    </form>
    <br />
    <div style="clear: both;">
      <button onClick="javascript:saveOrder(true);" type='button'>
        <?php echo $this->translate("Save Order") ?>
      </button>
      <button onClick="javascript:multiDelete(true);" type='button'>
        <?php echo $this->translate("Delete Selected") ?>
      </button>
    </div>

  </div>
  <br/>
  <div>
    <?php
    echo $this->paginationControl($this->paginator, null, null, array(
      'query' => $this->filterValues,
      'groupAsQuery' => true,
    ));
    ?>
  </div>
<?php else: ?>
  <div class="tip">
    <span>
      <?php echo "There are no GIF images added with this criteria."; ?>
    </span>
  </div>
<?php endif; ?>

<script type="text/javascript">

  function multiDelete()
  {
    var confirmFalg = confirm("<?php echo $this->translate('Are you sure you want to delete the selected photos?'); ?>");
    if (confirmFalg) {
      scriptJquery('#saveorder_form').attr('action', '<?php
echo $this->url(array('controller' => 'gifphoto',
  'action' => 'multi-delete'))
?>');
      scriptJquery('#saveorder_form').submit();
    }
  }

//  function selectAll()
//  {
//    var i;
//    var multidelete_form = scriptJquery('#multidelete_form');
//    var inputs = multidelete_form.elements;
//    for (i = 1; i < inputs.length; i++) {
//      if (!inputs[i].disabled) {
//        inputs[i].checked = inputs[0].checked;
//      }
//    }
//  }
</script>
<script type="text/javascript">

  var saveFlag = false;
  var origOrder;
  var changeOptionsFlag = false;

  function saveOrder(value) {
    saveFlag = value;
    var finalOrder = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      finalOrder.push(li[i]);
    scriptJquery("#order").val(finalOrder);
    scriptJquery('#saveorder_form').attr('action', '<?php
echo $this->url(array('controller' => 'gifphoto',
  'action' => 'update-order'))
?>');
    scriptJquery('#saveorder_form').submit();
  }
  window.addEventListener('DOMContentLoaded', function () {
    //         We autogenerate a list on the fly
    var initList = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      initList.push(li[i]);
    origOrder = initList;

    scriptJquery('#order-element').find('ul').sortable({
      stop: function( event, ui ) {
        saveOrder(event);
      }
    });
  });

  window.onbeforeunload = function (event) {
    var finalOrder = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      finalOrder.push(li[i]);



    for (i = 0; i <= li.length; i++) {
      if (finalOrder[i] != origOrder[i])
      {
        changeOptionsFlag = true;
        break;
      }
    }

    if (changeOptionsFlag == true && !saveFlag) {
      var answer = confirm("<?php echo $this->string()->escapeJavascript($this->translate("A change in the order of the tabs has been detected. If you click Cancel, all unsaved changes will be lost. Click OK to save change and proceed.")); ?>");
      if (answer) {
        scriptJquery('#saveorder_form').attr('action', '<?php
echo $this->url(array('controller' => 'gifphoto',
  'action' => 'update-order'))
?>');
        scriptJquery('#order').val(finalOrder);
        scriptJquery('#saveorder_form').submit();

      }
    }
  }
</script>

