<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<div id="image_view" class="document_cat_gd_wrap document_cat_grid_view clr">
    <ul class="document_cat_gd">
        <?php foreach ($this->categoryParams as $category): ?>  
            <li class="seao_cat_gd_col fleft o_hidden g_b" style="height: <?php echo $this->columnHeight; ?>px; width: <?php echo $this->columnWidth; ?>px;">
                <div class="seao_cat_gd_cnt">
                    <?php
                    $url = $this->url(array('category_id' => $category['category_id'], 'categoryname' => Engine_Api::_()->getItem('document_category', $category['category_id'])->getCategorySlug()), "document_general_category");
                    ?>  
                    <?php if (!empty($category['image_id'])): ?>
                    
                        <?php
                        if (Engine_Api::_()->getItemTable('storage_file')->getFile($category['image_id'])):
                            ?>
                            <a href="<?php echo $url; ?>" class="dblock seao_cat_gd_img" style="background-image: url(<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($category['image_id'])->map(); ?>);"></a> 
                            <?php
                        endif;
                    else:
                        ?>
                        <a href="<?php echo $url; ?>" class="dblock seao_cat_gd_img" style="background-image: url('<?php echo $this->layout()->staticBaseUrl ?>application/modules/Document/externals/images/nodocument_thumb_normal.png');"></a> 
                    <?php endif; ?>

                </div>  
                <div class="seao_cat_gd_title document_category_icon_text">
                    <div class="document_category_icon_text_inner">
                        <?php if (!empty($category['icon_id'])): ?>
                            <?php
                            
                            if (Engine_Api::_()->getItemTable('storage_file')->getFile($category['icon_id'])  && $this->showIcon):
                                ?>
                                <img src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($category['icon_id'])->map(); ?>" style="width:30px;height:30px;"/>

                                <?php
                            endif;
                        endif;
                        ?>
                        <?php echo $this->htmlLink($url, $this->translate($category['title'])); ?>
                    </div>
                </div>
            </li>
        <?php endforeach; ?>
    </ul>
</div>
<div class="clear">
</div>