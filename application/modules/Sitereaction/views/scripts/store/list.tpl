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
<div class="add-from-store">
  <div id="sitereaction_store_list">
    <div class="store-top">
        <h1><i class="fa fa-cart-arrow-down" aria-hidden="true"></i><?php echo $this->translate("Sticker Store") ?> </h1>
        <p><?php echo $this->translate("Add these new stickers to make your comments interesting.") ?></p>
         <button  onclick="javascript:parent.Smoothbox.close()
"><?php echo $this->translate("x"); ?></button>
    </div>
    <div class="store-bottom">
      <?php $page = 1 ?>
      <?php foreach ($this->paginator as $item): ?>
        <div class="store_collection_row">
          <div class="store_collection_thumb">
            <?php echo $this->itemPhoto($item, '', '', array('class' => 'sitereaction_store_colleaction_preview_action', 'data-page'=> $page)) ?>
             <div class="store_collection_stickers">
              <?php $count = 0; ?>
              <?php foreach ($item->getStickers() as $sticker): ?>
                <span class="sitereaction_store_icon sitereaction_store_colleaction_preview_action" data-page="<?php echo $page ?>" >
                  <i style="background-image: url('<?php echo $sticker->getPhotoUrl() ?>')"> </i>
                </span>
                <?php if (++$count === 8): break;
                endif;
                ?>
  <?php endforeach; ?>
            </div>
          </div>
          <div class="store_collection_info">
            <div class="store_collection_info_title">
              <?php echo $item->getTitle() ?>
            </div>
            
            <?php if (!$item->include): ?>
              <div class='store_collection_action'>
                <button class="sitereaction_store_colleaction_preview sitereaction_store_colleaction_preview_action" data-page="<?php echo $page++ ?>"> <?php echo $this->translate("Preview"); ?></button>
                <button id="sitereaction_add_remove_<?php echo $item->getGuid() ?>" class="sitereaction_store_add_remove" data-collection-id="<?php echo $item->getIdentity() ?>" data-action-remove="<?php echo $this->translate("Remove") ?>" data-action-add="<?php echo $this->translate("Add") ?>" data-added="<?php echo (int) engine_in_array($item->getIdentity(), $this->collectionIds) ?>">
                  <?php echo engine_in_array($item->getIdentity(), $this->collectionIds) ? $this->translate("Remove") : $this->translate("Add"); ?>
                </button>
              </div>
            <?php endif; ?>
           
          </div>
        </div>
<?php endforeach; ?>
    </div>
  </div>
  <div id="sitereaction_store_content_block" class="dnone">
    <div id="sitereaction_store_back_link">
        <?php echo $this->translate("Stickers Store"); ?>
    </div>
    <div id="sitereaction_store_list_loader" class="dnone">
      <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/loading.gif' alt="Loading" />
    </div>
    <div id="sitereaction_store_content">
    </div>

  </div>
</div>
<script>
  en4.core.runonce.add(function () {
      var anchor = scriptJquery('#sitereaction_store_content');
      scriptJquery('#sitereaction_store_back_link').off('click').on('click', function () {
          scriptJquery('#sitereaction_store_list').removeClass('dnone');
          scriptJquery('#sitereaction_store_content_block').addClass('dnone');
          scriptJquery('#sitereaction_store_list_loader').addClass('dnone');
      });

      scriptJquery('.sitereaction_store_colleaction_preview_action').off('click').on('click', function () {
          scriptJquery('#sitereaction_store_list').addClass('dnone');
          anchor.empty();
          scriptJquery('#sitereaction_store_content_block').removeClass('dnone');
          scriptJquery('#sitereaction_store_list_loader').removeClass('dnone');
          var req = scriptJquery.ajax({
              dataType:'html',
              method:'post',
              url: en4.core.baseUrl + 'sitereaction/store',
              data: {
                  format: 'html',
                  page: scriptJquery(this).attr('data-page')
              }
          });
          req.success(function () {
              scriptJquery('#sitereaction_store_list_loader').addClass('dnone');
          });
          en4.core.request.send(req, {
              'element': anchor,
              'force': true,
          })
      });
      scriptJquery('.sitereaction_store_add_remove').off('click').on('click', function () {
          var urlAdd = '<?php echo $this->url(array('action' => 'add')) ?>';
          var urlRemove = '<?php echo $this->url(array('action' => 'remove')) ?>';
          var self = scriptJquery(this);

          if (self.attr('data-added') == 1) {
              self.html(self.attr('data-action-add'));
          } else {
              self.html(self.attr('data-action-remove'));
          }
          var req = scriptJquery.ajax({
              dataType:'json',
              method:'post',
              url: self.attr('data-added') == 1 ? urlRemove : urlAdd,
              data: {
                  format: 'json',
                  collection_id: self.attr('data-collection-id'),
              }
          });
          req.success(function (response) {
              self.removeClass('dnone');
              if (scriptJquery('#stickers_layer_dummy').length) {
                  var el = scriptJquery.crtEle('div', {
                      // html: response.collectionBody
                  }).html(response.collectionBody);
                  scriptJquery('#stickers_layer_dummy').html(el.find('.stickers_layer').html());
              }
          });
          self.attr('data-added', self.attr('data-added') == 1 ? 0 : 1);
          en4.core.request.send(req, {
              'force': true
          })
      });
  });

</script>

