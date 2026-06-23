<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _ratingInfo.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div id="document_rating_<?php echo $this->resource_id ?>" class="rating" title="<?php echo $this->subject->rating; ?> ratings">
    <span id="rate_<?php echo $this->resource_id ?>_1" class="seao_rating_star_generic" ></span>
    <span id="rate_<?php echo $this->resource_id ?>_2" class="seao_rating_star_generic"></span>
    <span id="rate_<?php echo $this->resource_id ?>_3" class="seao_rating_star_generic"></span>
    <span id="rate_<?php echo $this->resource_id ?>_4" class="seao_rating_star_generic"  ></span>
    <span id="rate_<?php echo $this->resource_id ?>_5" class="seao_rating_star_generic"></span>
</div>
<script type="text/javascript">
    en4.core.runonce.add(function () {
        var subject_pre_rate = <?php echo $this->subject->rating; ?>;
        en4.documentplugin.ratings.setRating(subject_pre_rate, '<?php echo $this->resource_id ?>');
    });
</script>