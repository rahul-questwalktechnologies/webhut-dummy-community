<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<ul class="document_manage o_hidden seaocore_tooltip_hover">
    <?php
    foreach ($this->paginator as $document):
        echo $this->partial('partialloop_widget.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings));
    endforeach;
    ?>
</ul>
