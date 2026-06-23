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
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>

<?php
    $image_var = '';
    $image_text_var = '';
    $pane_var = '';
    $pagination_var = '';
    $thumbnail_var = '';
    $thumb_span_var = '';
    $title_link_var = '';

    $title_link_var = "scriptJquery.crtEle('h4').set('html',";
    if ($this->show_link == 'true')
        $title_link_var .= "'<a href=" . '"' . "'+currentItem.link+'" . '"' . ">link</a>'";
    if ($this->title == 'true')
        $title_link_var .= "+currentItem.title";
    $title_link_var .= ").inject(im_info);";

    $image_count = 1;
    $active_count = 0;

    foreach ($this->show_slideshow_object as $type => $item) {

        $active_count = $active_count + 1;
        if (!empty($item->photo_id)) {
            $itemPhoto = $this->htmlLink($item->getHref(), $this->itemPhoto($item), array('title' => $item->document_title));
        } elseif (!empty($item->thumbnail)) {
            $itemPhoto = $this->htmlLink($item->getHref(), '<img src="' . $item->thumbnail . '" />', array('title' => $item->document_title));
        } else {
            $itemPhoto = $this->htmlLink($item->getHref(), '<img src="application/modules/Document/externals/images/document_thumb.png" />', array('title' => $item->document_title));
        }

        $content_info = $this->timestamp(strtotime($item->creation_date), array('class' => 'seaocore_icon_date')) . $this->translate(' Created by ') . $this->htmlLink($item->getOwner()->getHref(), $item->getOwner()->getTitle());
        
        if ($item->category_id): 
            $category = Engine_Api::_()->getDbtable('categories', 'document')->getCategory($item->category_id);
        $content_info .= ' ';
            $content_info .= $this->translate('Category:'); 
            $content_info .= ' ' . $this->htmlLink($this->url(array('category_id' => $item->category_id, 'categoryname' => Engine_Api::_()->getDbtable('categories', 'document')->getCategorySlug($category->category_name)), 'document_browse'), $this->translate($category->category_name));
        endif;
             
        $count = $this->locale()->toNumber($item->comment_count);
        $countText = $this->translate(array('%s comment', '%s comments', $item->comment_count), $count);
        $content_info.='<span class="seaocore_icon_comment title=' . $countText . ' ">';
        $content_info.= $count;
        $content_info.='</span>';

        $count = $this->locale()->toNumber($item->views);
        $countText = $this->translate(array('%s view', '%s views', $item->comment_count), $count);

        $content_info.='<span class="seaocore_icon_view title=' . $countText . ' ">';
        $content_info.= $count;

        $content_info.='</span>';

        $count = $this->locale()->toNumber($item->like_count);
        $countText = $this->translate(array('%s like', '%s likes', $item->like_count), $count);
        $content_info.='<span class="seaocore_icon_like title=' . $countText . ' ">';
        $content_info.= $count;
        $content_info.='</span>';

        $description = strip_tags($item->document_description);

        $content_link = $this->htmlLink($item->getHref(), $this->translate('View Document &raquo;'), array('class' => 'featured_slideshow_view_link'));

        $image_var .= '<span>' . $itemPhoto . '</span>';

        $pane_var .= "<span>Pane " . ($image_count + 1) . "</span>";
        $pagination_var .= "<span>" . ($image_count + 1) . "</span>";

        if (!empty($item->photo_id)) {
            $thumbnail_var .= "<div>" . $this->itemPhoto($item) . "</div>";
        } else {
            $thumbnail_var .= "<div>" . '<img src="' . $item->thumbnail . '" class="thumb.icon" />' . "</div>";
        }


        $thumb_span_var .= "<span></span>";
        $link = '<a href="'.$item->getHref().'">';
        if ($active_count == 1) {
            $image_text_var .= "<div class='carousel-item active'>";
        } else {
            $image_text_var .= "<div class='carousel-item'>";
        }
        $image_text_var .= "<div class='document_slidshow_img'>" . $itemPhoto .  '<div class="document_icon">'. $link . $item->getDocumentExtThumbnailUrl() .'</a></div>' . "</div>";

        if (!empty($content_info)) {
            $image_text_var .= "<div class='featured_slidshow_content'>";
        }

        if (!empty($item->document_title)) {

            $tmpBody = strip_tags($item->document_title);
            $item->document_title = ( Engine_String::strlen($tmpBody) > 45 ? Engine_String::substr($tmpBody, 0, 45) . '..' : $tmpBody );
            $image_text_var .= '<div class="document_featured_title">';
            $image_text_var .='<h5>' . $this->htmlLink($item->getHref(), $item->document_title, array('title' => $item->document_title)) . '</h5>';

            $image_text_var .= '<div class="document_featured_rating"><div class="document_ratings">';
            $image_text_var .= $this->documentRatingInfo($item, array('widget_id' => $identity . '_s_b'));
            $image_text_var .= '</div></div>';
            $image_text_var .= '</div>';
        }

        if (!empty($content_link)) {
            $image_text_var .= "<h3 style='display:none'><span>" . $image_count++ . '_caption_title:' . $item->document_title . '_caption_link:' . $content_link . '</span>' . "</h3>";
        }

        if (!empty($content_info)) {
            $image_text_var .= "<span class='featured_slidshow_info'>" . $content_info . "</span>";
        }
        if (!empty($description)) {
            $truncate_description = Engine_Api::_()->document()->truncateText($description, $this->widgetSettings['descriptionTruncation']);
            $image_text_var .= "<p>" . $truncate_description . " " . $this->htmlLink($item->getHref(), $this->translate('More &raquo;'), array('title' => $item->document_title)) . "</p>";
        }

        $image_text_var .= "</div></div>";
    }
?>

<div id="slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-inner">

        <?php echo $image_text_var ?>

        <button class="carousel-control-prev" type="button" data-bs-target="#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
</div>

<script type="text/javascript">
   en4.core.runonce.add(function (){
        scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item')[0].classList.add('active');
        let totalCount = scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item').length;

        if (totalCount > 1) {
            scriptJquery('.carousel-control-next').on('click',function (){
                let current =  scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item.active');
                if(!(current.is(scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item').last()))){
                    current.removeClass('active');
                    current.next().addClass('active');
                } else {
                    scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item').first().addClass('active')
                    current.removeClass('active');
                }
            })
            scriptJquery('.carousel-control-prev').on('click',function (){
                let current = scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item.active');
                if(!(current.is(scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item').first()))){
                    current.removeClass('active');
                    current.prev().addClass('active');
                }else {
                    scriptJquery('#slideshow_featured_carouselExampleControls_<?php echo $this->identity;?>.carousel-item').last().addClass('active')
                    current.removeClass('active');
                }
            })
        }
    });
</script>