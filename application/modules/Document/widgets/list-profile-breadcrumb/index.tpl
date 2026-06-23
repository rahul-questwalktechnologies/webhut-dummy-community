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
<div class="document_breadcrumb">
    <a href="<?php echo $this->url(array(), "document_home"); ?>"><?php echo $this->translate("Documents Home"); ?></a>
    <?php echo '<span class="brd-sep seaocore_txt_light">&raquo;</span>'; ?>
    <?php if ($this->category_name): ?>
        <a href="<?php echo $this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getItem('document_category', $this->document->category_id)->getCategorySlug()), 'document_browse'); ?>"><?php echo $this->translate($this->category_name); ?></a>
        <?php echo '<span class="brd-sep seaocore_txt_light">&raquo;</span>'; ?>
        <?php if (!empty($this->subcategory_name)): ?>
           <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getItem('document_category', $this->document->category_id)->getCategorySlug(), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => Engine_Api::_()->getItem('document_category', $this->document->subcategory_id)->getCategorySlug()), 'document_browse'), $this->translate($this->subcategory_name)) ?>
            <?php echo '<span class="brd-sep seaocore_txt_light">&raquo;</span>'; ?>
            <?php if (!empty($this->subsubcategory_name)): ?>
                <a href="<?php echo $this->url(array('category_id' => $this->document->category_id, 'categoryname' =>Engine_Api::_()->getItem('document_category', $this->document->category_id)->getCategorySlug(), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => Engine_Api::_()->getItem('document_category', $this->document->subcategory_id)->getCategorySlug(), 'subsubcategory_id' => $this->document->subsubcategory_id, 'subsubcategoryname' => Engine_Api::_()->getItem('document_category', $this->document->subsubcategory_id)->getCategorySlug()), "document_browse") ?>"><?php echo $this->translate($this->subsubcategory_name); ?></a>
                <?php echo '<span class="brd-sep seaocore_txt_light">&raquo;</span>'; ?>
            <?php endif; ?>
        <?php endif; ?>
    <?php endif; ?>
    <?php echo $this->document->getTitle(); ?>
</div>
