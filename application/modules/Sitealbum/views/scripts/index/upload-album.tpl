<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
));
?>

<div class="o_hidden seao_add_photo_lightbox_header">
    <div class="fleft">
        <h3><?php echo $this->translate('Create Photo Album') ?></h3>
    </div>
    <div class="fright txt_right">


        <div class="seaocore_button fleft">
            <a class="buttonlink" href="javascript:void(0);" id="demo1-browse"><i class="seaocore_icon_add"></i><?php echo $this->translate('Add More Photos') ?></a>
        </div>
        <?php if (Engine_Api::_()->authorization()->isAllowed('album', $this->viewer(), 'create')) : ?>
            <div class="seaocore_button fleft">
                <a class="buttonlink" href="<?php echo $this->url(array('action' => 'manage'), 'sitealbum_general', true); ?>"><?php echo $this->translate('My Albums') ?></a>
            </div>
        <?php endif; ?>
        <div class="seaocore_button fleft">
            <a class="buttonlink" href="javascript:void(0);" id="demo1-clear" style='display: none;'><?php echo $this->translate('Clear List') ?></a>
        </div>
        <?php if (Engine_Api::_()->sitealbum()->openAddNewPhotosInLightbox()) : ?>
            <a class="bold" name="cancel" id="cancel" type="button" href="javascript:void(0)" onclick="openCancelSmoothbox();"></a>
        <?php endif; ?>
    </div>
</div>
<link rel="stylesheet" href="<?php echo $this->layout()->staticBaseUrl . 'externals/dropzone/css/dropzone.css' ?>">
<link rel="stylesheet" href="<?php echo $this->layout()->staticBaseUrl . 'externals/dropzone/css/style.css' ?>">
<script src="<?php echo $this->layout()->staticBaseUrl . 'externals/dropzone/js/dropzone.js'; ?>"></script>
<script type="text/javascript">
    isFlash = true;
    function openCancelSmoothbox() {

        var fileids = scriptJquery('#file');

        if (fileids.val() == '') {
            parent.SmoothboxSEAO.close()
        } else {
            Smoothbox.open('<div class="settings global_form_popup" style="width:96%;box-sizing:border-box;padding:2%;"><h3><?php echo $this->string()->escapeJavascript($this->translate("Cancel and Delete Photos?")) ?></h3><br /><div><?php echo $this->string()->escapeJavascript($this->translate("You have already added some photos to this album. Do you want to cancel and delete these photos?")) ?></div><br/><button onclick="deletePhotos();"><?php echo $this->string()->escapeJavascript($this->translate("Yes, Delete Photos")) ?></button> <?php echo $this->string()->escapeJavascript($this->translate("or")) ?> <a href="javascript:void(0);" onclick="albumSubmitForm();return false;"><?php echo $this->string()->escapeJavascript($this->translate("No, Finish Album")) ?></a></div>');
        }
    }

    function deletePhotos() {
        var fileids = scriptJquery('#file');
        if (fileids.val().trim()) {
            request = scriptJquery.ajax({
                'dataType': 'json',
                'url': en4.core.baseUrl + 'sitealbum/index/cancel-photos',
                'data': {
                    'photo_ids': fileids.val(),
                    'isAjax': 1
                },
                'success': function (responseJSON) {
                    SmoothboxSEAO.close();
                    window.location.reload();
                }
            });
        }
    }

    function albumSubmitForm() {
        scriptJquery('#form-upload').submit();
        return false;
    }
<?php if (!Engine_Api::_()->seaocore()->isMobile()): ?>
<?php endif; ?>
    function openSmoothbox(photo_id) {
        Smoothbox.open('<div class="settings global_form_popup" style="width:96%;box-sizing:border-box;padding:2%;"><h3><?php echo $this->string()->escapeJavascript($this->translate("Make Album Main Photo")) ?></h3><br /><div><?php echo $this->string()->escapeJavascript($this->translate("Do you want to make this photo main photo of album?")) ?></div><br/><button onclick=setMainPhoto(' + photo_id + ');Smoothbox.close();><?php echo $this->string()->escapeJavascript($this->translate("Save")) ?></button> <?php echo $this->string()->escapeJavascript($this->translate("or")) ?> <a href="javascript:void(0);" onclick=closeSmoothbox(' + photo_id + ');><?php echo $this->string()->escapeJavascript($this->translate("Cancel")) ?></a></div>');
    }

    function closeSmoothbox(photo_id) {
        if (scriptJquery('.media_main_photo').length) {
            scriptJquery('.media_main_photo').remove();
        }
        Smoothbox.close();
    }

    var updateTextFields = function ()
    {
        var fieldToggleGroup = ['#title-wrapper', '#category_id-wrapper', '#description-wrapper', '#search-wrapper', '#sitealbum_location-wrapper',
            '#auth_view-wrapper', '#auth_comment-wrapper', '#auth_tag-wrapper', '#tags-wrapper'];
        fieldToggleGroup = scriptJquery(fieldToggleGroup.join(','))
        if (scriptJquery('#album').val() == 0) {
            fieldToggleGroup.show();
        } else {
            fieldToggleGroup.hide();
        }
    }
    en4.core.runonce.add(updateTextFields);

    // setTimeout(function () {


       en4.core.runonce.add(()=>{
            if (scriptJquery('#sitealbum_location').length && (('<?php echo!Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0); ?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0); ?>' && '<?php echo!Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
                var autocomplete = new google.maps.places.Autocomplete(document.getElementById('sitealbum_location'));
                google.maps.event.addListener(autocomplete, 'place_changed', function () {
                    var place = autocomplete.getPlace();
                    if (!place.geometry) {
                        return;
                    }

                    var address = '', country = '', state = '', zip_code = '', city = '';
                    var data = {};
                    if (place.address_components) {
                        var len_add = place.address_components.length;

                        for (var i = 0; i < len_add; i++) {
                            var types_location = place.address_components[i]['types'][0];
                            if (types_location === 'country') {
                                country = place.address_components[i]['long_name'];
                            } else if (types_location === 'administrative_area_level_1') {
                                state = place.address_components[i]['long_name'];
                            } else if (types_location === 'administrative_area_level_2') {
                                city = place.address_components[i]['long_name'];
                            } else if (types_location === 'zip_code') {
                                zip_code = place.address_components[i]['long_name'];
                            } else if (types_location === 'street_address') {
                                if (address === '')
                                    address = place.address_components[i]['long_name'];
                                else
                                    address = address + ',' + place.address_components[i]['long_name'];
                            } else if (types_location === 'locality') {
                                if (address === '')
                                    address = place.address_components[i]['long_name'];
                                else
                                    address = address + ',' + place.address_components[i]['long_name'];
                            } else if (types_location === 'route') {
                                if (address === '')
                                    address = place.address_components[i]['long_name'];
                                else
                                    address = address + ',' + place.address_components[i]['long_name'];
                            } else if (types_location === 'sublocality') {
                                if (address === '')
                                    address = place.address_components[i]['long_name'];
                                else
                                    address = address + ',' + place.address_components[i]['long_name'];
                            }
                        }
                    }
                    var locationParams = '{"location" :"' + document.getElementById('sitealbum_location').value + '","latitude" :"' + place.geometry.location.lat() + '","longitude":"' + place.geometry.location.lng() + '","formatted_address":"' + place.formatted_address + '","address":"' + address + '","country":"' + country + '","state":"' + state + '","zip_code":"' + zip_code + '","city":"' + city + '"}';
                    data.name = place.name;
                    data.google_id = place.id;
                    data.latitude = place.geometry.location.lat();
                    data.longitude = place.geometry.location.lng();
                    data.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
                    data.icon = place.icon;
                    data.types = place.types.join(',');
                    data.prefixadd = data.types.indexOf('establishment') > -1 ? en4.core.language.translate('at') : en4.core.language.translate('in');
                    data.resource_guid = 0;
                    data.type = 'place';
                    data.reference = place.reference;
                    dataHashStr = decodeURIComponent(scriptJquery.param(data));
                    document.getElementById('dataParams').value = dataHashStr;
                    document.getElementById('locationParams').value = locationParams;
                    var fileids = document.getElementById('file');
                    var vInputString = fileids.value;
                    var vArray = vInputString.split(" ");

                    if (vArray.length > 1) {
                        for (i = 0; i < (vArray.length - 1); i++) {
                            savePhotoLocationLink(vArray[i]);
                        }
                    }
                });
            }
        });
    // }, 100);

<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.tags.enabled', 1)): ?>
        en4.core.runonce.add(function()
        {
          scriptJquery('#tags').selectize({
            maxItems: 10,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: true,
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'album'), 'default', true) ?>',
                data: { text: query },
                success: function (transformed) {
                  callback(transformed);
                },
                error: function () {
                  callback([]);
                }
              });
            }
          });
        });
<?php endif; ?>

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitealbum')->getMapping(array('category_id', 'profile_type'))); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }
    en4.core.runonce.add(function () {
        var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
        if (scriptJquery.type(scriptJquery('#'+defaultProfileId)) && scriptJquery.type(scriptJquery('#'+defaultProfileId)) != 'undefined') {
            scriptJquery('#'+defaultProfileId).css('display', 'none');
        }
    });
</script>
<?php if (Engine_Api::_()->seaocore()->isMobile()): ?>
    <style type="text/css">
        #form-upload #submitForm-wrapper {
            display: block;
        }
    </style>
<?php endif; ?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitealbum/externals/styles/style_sitealbum.css')
?>

<?php if (!Engine_Api::_()->seaocore()->isMobile()): ?>
    <div class="layout_left">
        <?php $fileElement = $this->form->file; ?>
        <?php $this->form->removeElement('file'); ?>
        <?php echo $this->form->render($this) ?>
    </div>
    <div class="layout_middle">
        <?php echo $fileElement; ?>
    </div>


    <?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitealbum/externals/scripts/core.js');
    ?>

    <script type="text/javascript">
        var uploadCount = 0;
        var extraData = <?php echo $this->jsonInline($this->data); ?>;

        function showMediaOptions(photo_id) {
            scriptJquery('#media_photo_options_' + photo_id).toggle();
        }

        function rotatePhoto(obj, photo_id) {
            scriptJquery('#'+obj).attr('class', 'buttonlink icon_loading');
            en4.sitealbum.rotate(photo_id, 90).complete( function () {
                obj.attr('class', 'buttonlink icon_photos_rotate_ccw')
            }.bind(obj));
        }

        function updateTextareaValue(photo_id) {

            if (scriptJquery('#media_photo_description_value_' + photo_id).val() == '')
                return;

            if (scriptJquery('#media_photo_description_' + photo_id).length) {
                scriptJquery('#media_photo_description_' + photo_id).remove();
            }

            var formObj = scriptJquery('#form-upload').find('submitForm-wrapper');
            var photoDescription = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_description_' + photo_id,
                'value': scriptJquery('#media_photo_description_value_' + photo_id).val(),
                'name': 'media_photo_description_' + photo_id
            });
            photoDescription.appendTo(formObj, 'after');
        }

        function updateTitleValue(photo_id) {

            if (scriptJquery('#media_photo_title_value_' + photo_id) == null)
                return;

            if (scriptJquery('#media_photo_title_value_' + photo_id).length && scriptJquery('#media_photo_title_value_' + photo_id).val() == '')
                return;

            if (scriptJquery('#media_photo_title_' + photo_id).length) {
                scriptJquery('#media_photo_title_' + photo_id).remove();
            }

            var formObj = scriptJquery('#form-upload').find('submitForm-wrapper');
            var photoTitle = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_title_' + photo_id,
                'value': scriptJquery('#media_photo_title_value_' + photo_id).val(),
                'name': 'media_photo_title_' + photo_id
            });
            photoTitle.appendTo(formObj, 'after');
        }

        function setMainPhoto(photo_id) {

            if (scriptJquery('.media_main_photo').length) {
                scriptJquery('.media_main_photo').remove();
            }

            var formObj = scriptJquery('#form-upload').find('submitForm-wrapper');
            var mainPhotoId = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'value': photo_id,
                'name': 'media_main_photo',
                'class': 'media_main_photo'
            });
            mainPhotoId.appendTo(formObj, 'after');
        }

        function cancelLocationLink(photo_id) {

            if (scriptJquery('#media_option_location_' + photo_id).length) {
                scriptJquery('#media_option_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_location_' + photo_id).length) {
                scriptJquery('#media_photo_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_save_location_' + photo_id).length) {
                scriptJquery('#media_photo_save_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_cancel_location_' + photo_id).length) {
                scriptJquery('#media_photo_cancel_location_' + photo_id).css('display','none');
            }

            document.getElementById('media_photo_location_temporary_data_params_' + photo_id).val('');
            document.getElementById('media_photo_location_temporary_params_' + photo_id).val('');

        }

        function savePhotoLocationLink(photo_id) {

            if (scriptJquery('#media_photo_location_' + photo_id).length) {
                scriptJquery('#media_photo_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_save_location_' + photo_id).length) {
                scriptJquery('#media_photo_save_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_cancel_location_' + photo_id).length) {
                scriptJquery('#media_photo_cancel_location_' + photo_id).css('display','none');
            }

            if (scriptJquery('#media_photo_location_temporary_data_params_' + photo_id).val()) {
                scriptJquery('#media_photo_location_data_params_' + photo_id).val(document.getElementById('dataParams').val());
            } else {
                scriptJquery('#media_photo_location_data_params_' + photo_id).val(document.getElementById('dataParams').val());
            }

            if (scriptJquery('#media_photo_location_temporary_params_' + photo_id).val()) {
                scriptJquery('#media_photo_location_params_' + photo_id).val(document.getElementById('locationParams').val());
            } else {
                scriptJquery('#media_photo_location_params_' + photo_id).val(document.getElementById('locationParams').val());
            }

            scriptJquery('#media_photo_location_temporary_data_params_' + photo_id).val('');
            scriptJquery('#media_photo_location_temporary_params_' + photo_id).val('');

            if (scriptJquery('#media_location_information_' + photo_id).length && scriptJquery('#media_photo_location_' + photo_id).val()) {
                scriptJquery('#media_location_information_' + photo_id).css('display','block');
                scriptJquery('#media_location_information_' + photo_id).html('<div>' + scriptJquery('#media_photo_location_' + photo_id).val() + '</div>' + '<a href="javascript:void(0);" onclick="deleteLocationMedia(' + photo_id + ')">X</a>');
            } else if (scriptJquery('#sitealbum_location').val()) {
                scriptJquery('#media_location_information_' + photo_id).css('display','block');
                scriptJquery('#media_location_information_' + photo_id).html('<div>' + scriptJquery('#sitealbum_location').value + '</div>' + '<a href="javascript:void(0);" onclick="deleteLocationMedia(' + photo_id + ')">X</a>');
                scriptJquery('#media_photo_location_' + photo_id).val(scriptJquery('#sitealbum_location').val());
            }

            if (scriptJquery('#media_photo_location_value_' + photo_id).length) {
                scriptJquery('#media_photo_location_value_' + photo_id).remove();
            }
            var value = '';
            if (scriptJquery('#media_photo_location_' + photo_id).length && scriptJquery('#media_photo_location_' + photo_id).val()) {
                value = scriptJquery('#media_photo_location_' + photo_id).val();
            } else if (scriptJquery('#sitealbum_location').val()) {
                value = scriptJquery('#sitealbum_location').val();
            }

            var formObj = scriptJquery('#form-upload').find('submitForm-wrapper');
            var photoLocationValue = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_location_value_' + photo_id,
                'value': value,
                'name': 'media_photo_location_value_' + photo_id
            });
            photoLocationValue.appendTo(formObj, 'after');
        }

        function deleteLocationMedia(photo_id) {
            scriptJquery('#media_location_information_' + photo_id).css('display','none');
            scriptJquery('#media_location_information_' + photo_id).html('');
            scriptJquery('#media_photo_location_' + photo_id).val('');
        }

        function makeLocationAsInput(photo_id) {

            if (scriptJquery('#media_option_location_' + photo_id).length) {
                scriptJquery('#media_option_location_' + photo_id).css("display","block");
            }

            if (scriptJquery('#media_photo_location_' + photo_id).length) {
                scriptJquery('#media_photo_location_' + photo_id).css("display","block");
            }

            if (scriptJquery('#media_photo_save_location_' + photo_id).length) {
                scriptJquery('#media_photo_save_location_' + photo_id).css("display","block");
            }

            if (scriptJquery('#media_photo_cancel_location_' + photo_id).length) {
                scriptJquery('#media_photo_cancel_location_' + photo_id).css("display","block");
            }
            setTimeout(function () {
                window.addEventListener('DOMContentLoaded', function(){
                    if (scriptJquery('#media_photo_location_' + photo_id).length && (('<?php echo!Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0); ?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0); ?>' && '<?php echo!Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
                        var autocomplete = new google.maps.places.Autocomplete(document.getElementById('media_photo_location_' + photo_id));
                        google.maps.event.addListener(autocomplete, 'place_changed', function () {
                            var place = autocomplete.getPlace();
                            if (!place.geometry) {
                                return;
                            }

                            var address = '', country = '', state = '', zip_code = '', city = '';
                            var data = {};
                            if (place.address_components) {
                                var len_add = place.address_components.length;

                                for (var i = 0; i < len_add; i++) {
                                    var types_location = place.address_components[i]['types'][0];
                                    if (types_location === 'country') {
                                        country = place.address_components[i]['long_name'];
                                    } else if (types_location === 'administrative_area_level_1') {
                                        state = place.address_components[i]['long_name'];
                                    } else if (types_location === 'administrative_area_level_2') {
                                        city = place.address_components[i]['long_name'];
                                    } else if (types_location === 'zip_code') {
                                        zip_code = place.address_components[i]['long_name'];
                                    } else if (types_location === 'street_address') {
                                        if (address === '')
                                            address = place.address_components[i]['long_name'];
                                        else
                                            address = address + ',' + place.address_components[i]['long_name'];
                                    } else if (types_location === 'locality') {
                                        if (address === '')
                                            address = place.address_components[i]['long_name'];
                                        else
                                            address = address + ',' + place.address_components[i]['long_name'];
                                    } else if (types_location === 'route') {
                                        if (address === '')
                                            address = place.address_components[i]['long_name'];
                                        else
                                            address = address + ',' + place.address_components[i]['long_name'];
                                    } else if (types_location === 'sublocality') {
                                        if (address === '')
                                            address = place.address_components[i]['long_name'];
                                        else
                                            address = address + ',' + place.address_components[i]['long_name'];
                                    }
                                }
                            }
                            var locationParams = '{"location" :"' + document.getElementById('media_photo_location_' + photo_id).value + '","latitude" :"' + place.geometry.location.lat() + '","longitude":"' + place.geometry.location.lng() + '","formatted_address":"' + place.formatted_address + '","address":"' + address + '","country":"' + country + '","state":"' + state + '","zip_code":"' + zip_code + '","city":"' + city + '"}';
                            data.name = place.name;
                            data.google_id = place.id;
                            data.latitude = place.geometry.location.lat();
                            data.longitude = place.geometry.location.lng();
                            data.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
                            data.icon = place.icon;
                            data.types = place.types.join(',');
                            data.prefixadd = data.types.indexOf('establishment') > -1 ? en4.core.language.translate('at') : en4.core.language.translate('in');
                            data.resource_guid = 0;
                            data.type = 'place';
                            data.reference = place.reference;
                            //var dataHash = new Hash(data);
                            dataHashStr = scriptJquery.param( data );
                            document.getElementById('media_photo_location_temporary_data_params_' + photo_id).value = dataHashStr;
                            document.getElementById('media_photo_location_temporary_params_' + photo_id).value = locationParams;
                        });
                    }
                });
            }, 100);
        }

        function SortablesInstance() {
            return false;
            var SortablesInstance;
            scriptJquery('.demo-list > li').addClass('sortable');
            SortablesInstance = new Sortables(scriptJquery('.demo-list'), {
                clone: true,
                constrain: true,
                //handle: 'span',
                success: function (e) {
                    var ids = [];
                    scriptJquery('.demo-list > li').each(function (el) {
                        //if(el.attr('id'))
                        ids.push(el.attr('id').match(/\d+/)[0]);
                    });
                    var vArray = ids;
                    var photo_ids = '';
                    for (i = 0; i < (vArray.length); i++) {
                        photo_ids = photo_ids + vArray[i] + " ";
                    }
                    fileids = document.getElementById('file');
                    fileids.value = photo_ids;
                }
            });
        }

        function setPhotosDate(obj) {
            var fileids = document.getElementById('file');
            var vInputString = fileids.value;
            if (vInputString == "")
                return false;
            var vArray = vInputString.split(" ");
            if (obj.value == 1) {
                scriptJquery('#photo-add-date').css('display','none');
                for (i = 0; i < (vArray.length - 1); i++) {
                    setUseDateFromPhotos(vArray[i]);
                }
            } else if (obj.value == 2) {
                scriptJquery('#photo-add-date').css('display','none');
                for (i = 0; i < (vArray.length - 1); i++) {
                    setPickupdateValue(vArray[i]);
                }
            }
        }

        function setPickupdateValue(photo_id) {

            var photoDate = scriptJquery('#day-album').val();
            var photoMonth = scriptJquery('#month-album').val();
            var photoYear = scriptJquery('#year-album').val();
            var photoAddDateBlock = scriptJquery('#photo-add-date-block-' + photo_id);
            var monthNames = ["January", "February", "March", "April", "May", "June",
                "July", "August", "September", "October", "November", "December"];
            if (photoAddDateBlock) {
                if (photoAddDateBlock.getElementById("year-" + photo_id)) {
                    photoAddDateBlock.getElementById("year-" + photo_id).value = parseInt(photoYear);
                    photoAddDateBlock.getElementById("year-" + photo_id).text = parseInt(photoYear);
                }

                if (photoAddDateBlock.getElementById("month-" + photo_id)) {
                    showMonth(parseInt(photoMonth), photo_id);
                    photoAddDateBlock.getElementById("month-" + photo_id).value = parseInt(photoMonth);
                    photoAddDateBlock.getElementById("month-" + photo_id).options[parseInt(photoMonth)].text = monthNames[parseInt(photoMonth)];
                }

                if (photoAddDateBlock.getElementById("day-" + photo_id)) {
                    showDay(parseInt(photoDate), photo_id);
                    photoAddDateBlock.getElementById("day-" + photo_id).value = parseInt(photoDate);
                }
            }
        }

        function setUseDateFromPhotos(photo_id) {

            var photoDateValue = scriptJquery('#media_photo_previous_date_' + photo_id).value;
            var photoDateArray = photoDateValue.split("-");
            var photoDate = photoDateArray[2];
            var photoMonth = photoDateArray[1];
            var photoYear = photoDateArray[0];
            if (scriptJquery('#photo-add-date-block-' + photo_id).length) {
                var photoAddDateBlock = scriptJquery('#photo-add-date-block-' + photo_id);
                if (photoAddDateBlock.getElementById("year-" + photo_id)) {
                    photoAddDateBlock.getElementById("year-" + photo_id).value = parseInt(photoYear);
                    photoAddDateBlock.getElementById("year-" + photo_id).text = parseInt(photoYear);
                }
                var monthNames = ["January", "February", "March", "April", "May", "June",
                    "July", "August", "September", "October", "November", "December"];
                if (photoAddDateBlock.getElementById("month-" + photo_id)) {
                    showMonth(parseInt(photoMonth), photo_id);
                    photoAddDateBlock.getElementById("month-" + photo_id).value = parseInt(photoMonth);
                    photoAddDateBlock.getElementById("month-" + photo_id).options[parseInt(photoMonth)].text = monthNames[parseInt(photoMonth)];
                }

                if (photoAddDateBlock.getElementById("day-" + photo_id)) {
                    showDay(parseInt(photoDate), photo_id);
                    photoAddDateBlock.getElementById("day-" + photo_id).value = parseInt(photoDate);
                }
            }
        }
    </script>

    <div style="display:none;" id="photo-add-date" >
        <select id="year-album" name="year">
            <option label="Year" value="Year" disabled="disabled"><?php echo $this->translate('Year'); ?></option>
            <?php $curYear = date('Y'); ?>
            <?php for ($i = 0; $i <= 110; $i++) : ?>
                <option label="<?php echo $curYear; ?>" value="<?php echo $curYear; ?>" <?php if ($i == 0): ?> selected="selected" <?php endif; ?>><?php echo $curYear; ?></option>
                <?php $curYear--; ?>
            <?php endfor; ?>
        </select>
        <a style="display:none;" id="addday-album"  onclick="showDay(0, 'album');" href="javascript:void(0);"><?php echo $this->translate('+ Add Day'); ?></a>
        <select id="day-album" name="day" style="display:block;"></select>
        <a onclick="showMonth(0, 'album');" href="javascript:void(0);" id="addmonth-album" style="display:none;"><?php echo $this->translate('+ Add Month'); ?></a>
        <select id="month-album" name="month" onblur="showAddmonth(2, 'album')" onclick="showMonth(1, 'album')" onchange="showAddday(2, 'album')" style="display:block;">
            <option label="Month" value="0"><?php echo $this->translate('Month'); ?></option>
            <?php $curMonth = (int) date('m'); ?>
            <?php for ($k = 1; $k <= 12; $k++): ?>
                <?php $month = date('F', mktime(0, 0, 0, $k, 1)); ?>
                <option label="<?php echo $month; ?>" value="<?php echo $k; ?>" <?php if ($k == $curMonth): ?> selected="selected" <?php endif; ?>><?php echo $this->translate($month); ?></option>
            <?php endfor; ?>
        </select>
        <button id="photo-add-date-save" onclick="savePhotoDate('album');"><?php echo $this->translate('Save'); ?></button><button id="photo-add-date-cancel" onclick="cancelPhotoDate('album');"><?php echo $this->translate('Cancel'); ?></button>
    </div>

    <script type="text/javascript">

        function savePhotoDate(ele) {
            if (scriptJquery('#photo-add-date-block-' + ele).getElementById("month-" + ele).value == 0 || scriptJquery('#photo-add-date-block-' + ele).getElementById("day-" + ele).value == 0)
                return false;
            if (ele == 'album') {
                var fullDate = scriptJquery('#photo-add-date-' + ele).getElementById("year-" + ele).value + '-' + scriptJquery('#photo-add-date-' + ele).getElementById("month-" + ele).value + '-' + scriptJquery('#photo-add-date-' + ele).getElementById("day-" + ele).value;
                scriptJquery('#photo-add-date').css('display','none');
            } else {
                var fullDate = scriptJquery('#photo-add-date-block-' + ele).getElementById("year-" + ele).value + '-' + scriptJquery('#photo-add-date-block-' + ele).getElementById("month-" + ele).value + '-' + scriptJquery('#photo-add-date-block-' + ele).getElementById("day-" + ele).value;
                scriptJquery('#photo-add-date-block-' + ele).css('display','none');
            }

            if (scriptJquery('#media_photo_previous_date_' + ele).length) {
                scriptJquery('#media_photo_previous_date_' + ele).remove();
            }
            var photoCurrentDateValue = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_previous_date_' + ele,
                'value': fullDate,
                'name': 'media_photo_previous_date_' + ele
            });
            photoCurrentDateValue.injectSeaoCustom(scriptJquery('#form-upload').getElementById('submitForm-wrapper'), 'after');
        }

        function cancelPhotoDate(ele) {
            if (ele == 'album') {
                scriptJquery('#photo-add-date').css('display','none');
            } else {
                scriptJquery('#photo-add-date-block-' + ele).css('display','none');
            }
        }

        var addDay = 0;
        var addMonth = 0;
        function showMonth(month, ele) {
            addMonth = month;
            document.getElementById('month-' + ele).style.display = 'block';
            var sel = document.getElementById("month-" + ele);
            var year = document.getElementById("year-" + ele);
            var selectedTextYear = year.options[year.selectedIndex].text;
            var selectedValueYear = year.options[year.selectedIndex].value;
            var currentYear = '<?php echo (int) date("Y"); ?>';
            //get the selected option
            var selectedTextMonth = sel.options[sel.selectedIndex].text;
            var selectedValueMonth = sel.options[sel.selectedIndex].value;

            var selday = document.getElementById("day-" + ele);
            //get the selected option
            selday.options[selday.selectedIndex].text = 0;
            selday.options[selday.selectedIndex].value = 0;

            if (selectedTextMonth != 'Month') {
                if (parseInt(selectedValueMonth) > '<?php echo (int) date("m"); ?>' && (currentYear == parseInt(selectedTextYear))) {
                    sel.selectedIndex = "Month";
                    document.getElementById('addday-' + ele).style.display = 'none';
                    document.getElementById('day-' + ele).style.display = 'none';
                    document.getElementById('day-' + ele).value = 0;
                }
                else {
                    document.getElementById('addday-' + ele).style.display = 'block';
                    document.getElementById('day-' + ele).style.display = 'none';
                    document.getElementById('day-' + ele).value = 0;
                }
            } else {
                document.getElementById('addday-' + ele).style.display = 'none';
                document.getElementById('day-' + ele).style.display = 'none';
            }
        }

        function showAddmonth(month, ele) {
            if (addMonth == 0 || month == 2) {
                addMonth = 0;
                var sel = document.getElementById("month-" + ele);
                //get the selected option
                var selectedText = sel.options[sel.selectedIndex].text;
                if (selectedText == 'Month') {
                    document.getElementById('month-' + ele).style.display = 'none';
                    document.getElementById('addday-' + ele).style.display = 'none';
                    document.getElementById('day-' + ele).style.display = 'none';
                    document.getElementById('day-' + ele).value = 0;
                }
            }
        }

        function showDay(day, ele) {
            addDay = day;
            clear('day-' + ele);
            if (document.getElementById('addday-' + ele))
                document.getElementById('addday-' + ele).style.display = 'none';
            if (document.getElementById('day-' + ele))
                document.getElementById('day-' + ele).style.display = 'block';
            if (document.getElementById('day-' + ele))
                addOptionDate(scriptJquery('#day-' + ele), '<?php echo $this->translate("Day"); ?>', 0);
            if (document.getElementById('month-' + ele))
                var month_day = document.getElementById('month-' + ele).value;
            if (document.getElementById('year-' + ele))
                var year_day = document.getElementById('year-' + ele).value;
            var num = new Date(year_day, month_day, 0).getDate();
    <?php $curMonth = (int) date('m'); ?>
            var currentDate = '<?php echo (int) date('d'); ?>';
            if (month_day == '<?php echo (int) date("m"); ?>') {
                for (j = 1; j <= currentDate; j++) {
                    if (document.getElementById('day-' + ele))
                        addOptionDate(scriptJquery('#day-' + ele), j, j);
                }
            } else {
                for (j = 1; j <= num; j++) {
                    if (document.getElementById('day-' + ele))
                        addOptionDate(scriptJquery('#day-' + ele), j, j);
                }
            }
        }

        if (scriptJquery('#day-album').length) {
            scriptJquery('#day-album').off().on('blur', function (event) {
                showAddday(2, 'album');
            });
            scriptJquery('#day-album').off().on('click', function (event) {
                showDay(1, 'album');
            });
            scriptJquery('#day-album').off().on('change', function (event) {
                showAddday(2, 'album');
            });
        }

        function addOptionDate(selectbox, text, value)
        {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;
            selectbox.options.add(optn);
        }

        function clear(ddName)
        {
            for (var k = (document.getElementById(ddName).options.length - 1); k >= 0; k--)
            {
                document.getElementById(ddName).options[ k ] = null;
            }
        }

        function showAddday(day, ele) {
            var sel = document.getElementById("day-" + ele);
            if (addDay == 0 || day == 2) {
                addDay = 0;
                //get the selected option
                var selectedText = sel.options[sel.selectedIndex].text;
                var selectedValue = sel.options[sel.selectedIndex].value;
                var selYear = document.getElementById("year-" + ele);
                var currentYear = '<?php echo (int) date("Y"); ?>';
                var selectedTextYear = selYear.options[selYear.selectedIndex].text;
                var selectedYearValue = selYear.options[selYear.selectedIndex].value;
                var selMonth = document.getElementById("month-" + ele);
                var currentMonth = selMonth.options[selMonth.selectedIndex].text;
                var selectedMonthValue = selMonth.options[selMonth.selectedIndex].value;
                if (selectedText == 'Day') {
                    document.getElementById('addday-' + ele).style.display = 'block';
                    document.getElementById('day-' + ele).style.display = 'none';
                }
                else {
                    if (parseInt(selectedValue) > '<?php echo (int) date("d"); ?>' && (currentYear == parseInt(selectedTextYear)) && parseInt(selectedMonthValue) == '<?php echo (int) date("m"); ?>') {
                        sel.selectedIndex = "Day";
                        sel.value = 0;
                    }
                    else {
                        document.getElementById('addday-' + ele).style.display = 'none';
                        document.getElementById('day-' + ele).style.display = 'block';
                    }
                }
            }
        }

        setTimeout(function () {
            window.addEventListener('DOMContentLoaded', function(){
                showDay(0, 'album');
                var sel = document.getElementById("day-album");
                var currentDate = '<?php echo (int) date("d"); ?>';
                sel.value = currentDate;
            });

        }, 100);

        function changeDateOptions(photo_id) {
            scriptJquery('#photo-add-date-block-' + photo_id).css('display' ,'block');
        }


    </script>
<?php else : ?>
    <div class="sitealbum_add_photo_content" id="sitealbum_add_photo_content">
        <?php echo $this->form->render($this); ?>
        <div  class="layout_middle" id="photo_upload_form_right">
            <div class="form-elements" id="photo_upload_form_right_content"></div>
        </div>
    </div>
    <script type="text/javascript">
        setTimeout(function () {
            scriptJquery('#sitealbum_add_photo_content').getElementById('form-upload').firstChild.id = "video_upload_form_left";
            scriptJquery('#photo_upload_form_right').appendTo(scriptJquery('#sitealbum_add_photo_content').getElementById('form-upload'));
            injectInRightWrapper(rightWrapperItems);
        }, 100);
        var rightWrapperItems = ["file"];
        function injectInRightWrapper(items) {
            items.each(function (value) {
                //scriptJquery('#sitealbum_add_photo_content').getElementById('form-upload').getElementById(value + '-wrapper').injectSeaoCustom(scriptJquery('#photo_upload_form_right_content'));
                //   scriptJquery('#video_upload_form_left').addClass("layout_left");
                scriptJquery('#file-label').hide();
                scriptJquery('.swiff-uploader-box').hide();
                scriptJquery('.demo-status').hide();
            });
        }
    </script>
<?php endif; ?>
<script type="text/javascript">
    en4.sitealbum.onPhotoUpload = function (file, response) {
        if (response.status == '1') {
            //SortablesInstance();
            var formObj = scriptJquery('#form-upload').find('#submitForm-wrapper');
            var datePhoto = response.currentDate;
            if (scriptJquery('#form-upload').find("sitealbum_photo_date_method") && scriptJquery('#form-upload').find("sitealbum_photo_date_method").val() == 1) {
                datePhoto = response.datePhoto;
            }
            var photo_id = response.photo_id;
            file.attr('class','file-success');
            file.id = 'thumbs-photo-' + photo_id;
            file.find('.file-size').empty();
            file.find('.file-name').empty();
            var el = file.find('.file-remove');
            el.html("");
            el.appendTo(file.find('.file-info'), 'before');
            var mediaPhotoDetails = "<a class='buttonlink icon_photos_rotate_ccw' href='javascript:void(0)' onclick='rotatePhoto(this, " + response.photo_id + ")' title='<?php echo $this->translate("Rotate This Photo"); ?>'>&nbsp;</a><img id='media_photo_" + response.photo_id + "' style=''src=" + response.src + " />";
            var photoLocation = '';

            <?php if (SEA_PHOTOLIGHTBOX_EDITLOCATION && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.location', 1)): ?>

            var editLocationLink = "makeLocationAsInput(" + response.photo_id + ");return false;";
            var saveLocationLink = "savePhotoLocationLink(" + response.photo_id + ");return false;";
            var cancelLocationLink = "cancelLocationLink(" + response.photo_id + ");return false;";
            photoLocation = "<div><a href='javascript:void(0);' onclick='" + editLocationLink + "'><?php echo $this->translate("Edit Location") ?></a><div class='media_option_location' id='media_option_location_" + response.photo_id + "' style='display:none;'><ul><input type='text' id='media_photo_location_" + response.photo_id + "'  /></ul><button  onclick='" + saveLocationLink + "' id='media_photo_save_location_" + response.photo_id + "'><?php echo $this->translate("Save") ?></button><button id='media_photo_cancel_location_" + response.photo_id + "' onclick='" + cancelLocationLink + "' ><?php echo $this->translate("Cancel") ?></button></div></div>";
            if (scriptJquery('#media_photo_location_' + photo_id).length) {
                scriptJquery('#media_photo_location_' + photo_id).css('display','block');
            }

            if (scriptJquery('#media_photo_location_params_' + photo_id).length) {
                scriptJquery('#media_photo_location_params_' + photo_id).empty();
            }

            if (scriptJquery('#media_photo_location_data_params_' + photo_id).length) {
                scriptJquery('#media_photo_location_data_params_' + photo_id).empty();
            }


            var photoLocationParams = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_location_params_' + photo_id,
                'name': 'media_photo_location_params_' + photo_id
            });
            photoLocationParams.appendTo(formObj, 'after');

            var photoDataLocation = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_location_data_params_' + photo_id,
                'name': 'media_photo_location_data_params_' + photo_id
            });
            photoDataLocation.appendTo(formObj, 'after');

            if (scriptJquery('#media_photo_location_temporary_params_' + photo_id).length) {
                scriptJquery('#media_photo_location_temporary_params_' + photo_id).remove();
            }

            if (scriptJquery('#media_photo_location_temporary_data_params_' + photo_id).length) {
                scriptJquery('#media_photo_location_temporary_data_params_' + photo_id).remove();
            }

            var photoLocationTempParams = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_location_temporary_params_' + photo_id,
                'name': 'media_photo_location_temporary_params_' + photo_id
            });
            photoLocationTempParams.appendTo(formObj, 'after');

            var photoDataLocationTemp = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_location_temporary_data_params_' + photo_id,
                'name': 'media_photo_location_temporary_data_params_' + photo_id
            });
            photoDataLocationTemp.appendTo(formObj, 'after');

            <?php endif; ?>

            if (scriptJquery('#photo-add-date-block-' + response.photo_id).length) {
                scriptJquery('#photo-add-date-block-' + response.photo_id).remove();
            }

            var photoAddDateBlock = scriptJquery.crtEle('div', {
                'id': 'photo-add-date-block-' + photo_id,
                'class': 'media_option_add_date'
            });
            photoAddDateBlock.appendTo(file.find('.file-info'), 'after');
            photoAddDateBlock.html(scriptJquery('#photo-add-date').html());
            photoAddDateBlock.css('display','none');
            photoAddDateBlock.find('#year-album').attr('id','year-' + photo_id);
            photoAddDateBlock.find('#addmonth-album').attr('id','addmonth-' + photo_id);
            photoAddDateBlock.find('#addmonth-' + photo_id).attr('onclick', "showMonth(0, " + photo_id + ")");
            photoAddDateBlock.find('#month-album').attr('id','month-' + photo_id);
            photoAddDateBlock.find('#month-' + photo_id).attr('onblur', "showAddmonth(2, " + photo_id + ")");
            photoAddDateBlock.find('#month-' + photo_id).attr('onclick', "showMonth(1, " + photo_id + ")");
            photoAddDateBlock.find('#month-' + photo_id).attr('onchange', "showAddday(2, " + photo_id + ")");
            photoAddDateBlock.find('#addday-album').attr('id','addday-' + photo_id);
            photoAddDateBlock.find('#addday-' + photo_id).attr('onclick', "showDay(0, " + photo_id + ")");
            photoAddDateBlock.find('#day-album').attr('id','day-' + photo_id);

            photoAddDateBlock.find('#photo-add-date-save').attr('id','photo-add-date-save-' + photo_id);
            photoAddDateBlock.find('#photo-add-date-save-' + photo_id).attr('onclick', "savePhotoDate(" + photo_id + ")");

            photoAddDateBlock.find('#photo-add-date-cancel').attr('id','photo-add-date-cancel-' + photo_id);
            photoAddDateBlock.find('#photo-add-date-cancel-' + photo_id).attr('onclick', "cancelPhotoDate(" + photo_id + ")");

            if (photoAddDateBlock.find('#day-' + photo_id)) {

                photoAddDateBlock.find('#day-' + photo_id).off().on('blur', function (event) {
                    showAddday(2, photo_id);
                });

                photoAddDateBlock.find('#day-' + photo_id).off().on('click', function (event) {
                    showDay(1, photo_id);
                });

                photoAddDateBlock.find('#day-' + photo_id).off().on('change', function (event) {
                    showAddday(2, photo_id);
                });
            }
            var photoDateArray = datePhoto.split("-");
            var photoDate = photoDateArray[2];
            var photoMonth = photoDateArray[1];
            var photoYear = photoDateArray[0];

            if (photoAddDateBlock.find("#year-" + photo_id)) {
                photoAddDateBlock.find("#year-" + photo_id).val(parseInt(photoYear));
                photoAddDateBlock.find("#year-" + photo_id).attr('text',parseInt(photoYear));
            }
            var monthNames = ["January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December"];
            if (photoAddDateBlock.find("#month-" + photo_id)) {
                showMonth(parseInt(photoMonth), photo_id);
                photoAddDateBlock.find("#month-" + photo_id).val(parseInt(photoMonth));
                photoAddDateBlock.find("#month-" + photo_id).options[parseInt(photoMonth)].text = monthNames[parseInt(photoMonth)];
            }

            if (photoAddDateBlock.find("#day-" + photo_id)) {
                showDay(parseInt(photoDate), photo_id);
                photoAddDateBlock.find("#day-" + photo_id).val(parseInt(photoDate));
            }

            var albumMainLink = "<div><a href='javascript:void(0);' onclick='openSmoothbox(" + photo_id + ");'><?php echo $this->translate("Make Album Main Photo") ?></a></div>";

            var changeDateLink = "<div><a href='javascript:void(0);' onclick='changeDateOptions(" + photo_id + ");'><?php echo $this->translate("Change Date") ?></a></div>";

            file.find('.file-info').html(mediaPhotoDetails);

            if (scriptJquery('#media_information_description_' + response.photo_id).length) {
                scriptJquery('#media_information_description_' + response.photo_id).remove();
            }
            var mediaDescInformation = scriptJquery.crtEle('div', {
                'id': 'media_information_description_' + response.photo_id
            });
            mediaDescInformation.appendTo(file.find('.file-info'), 'after');


            if (scriptJquery('#media_photo_options_' + response.photo_id).length) {
                scriptJquery('#media_photo_options_' + response.photo_id).remove();
            }

            var mediaPhotoOptions = scriptJquery.crtEle('div', {
                'id': 'media_photo_options_' + photo_id,
                'style': 'display:none',
                'class': 'media_photo_options',
                'html': photoLocation + albumMainLink + changeDateLink
            });
            mediaPhotoOptions.appendTo(file.find('.file-info'), 'after');
            if (scriptJquery('#media_settings_options_' + response.photo_id).length) {
                scriptJquery('#media_settings_options_' + response.photo_id).remove();
            }

            var mediaSettings = scriptJquery.crtEle('a', {
                'href': 'javascript:void(0);',
                'id': 'media_settings_options_' + photo_id,
                'class': 'media_settings_options',
            });

            mediaSettings.on({
                click: function () {
                    showMediaOptions(photo_id);
                    return false;
                }
            });

            mediaSettings.appendTo(file.find('.file-info'), 'after');


            if (mediaDescInformation) {
                var mediaDescInformationInput = scriptJquery.crtEle('textarea', {
                    placeholder: '<?php echo $this->translate("Say something about this photo...") ?>',
                    id: 'media_photo_description_value_' + response.photo_id
                });

                mediaDescInformationInput.appendTo(mediaDescInformation);

                mediaDescInformationInput.on('blur', function () {
                    updateTextareaValue(response.photo_id);
                });
            }

            if (scriptJquery('#sitealbum_location').length && scriptJquery('#sitealbum_location').val()) {
                if (scriptJquery('#media_location_information_' + response.photo_id).length) {
                    scriptJquery('#media_location_information_' + response.photo_id).remove();
                }
                var mediaLocationInformation = scriptJquery.crtEle('div', {
                    'id': 'media_location_information_' + response.photo_id
                });
                mediaLocationInformation.appendTo(mediaDescInformation, 'after');
                savePhotoLocationLink(photo_id);
            }

            if (scriptJquery('#media_photo_previous_date_' + photo_id).length) {
                scriptJquery('#media_photo_previous_date_' + photo_id).remove();
            }

            var photoPreviousDateValue = scriptJquery.crtEle('input', {
                'type': 'hidden',
                'id': 'media_photo_previous_date_' + photo_id,
                'value': response.datePhoto,
                'name': 'media_photo_previous_date_' + photo_id
            });
            photoPreviousDateValue.appendTo(formObj, 'after');
        } else {
            file.addClass('file-failed');
            file.find('.file-info').html('<span><?php echo $this->string()->escapeJavascript($this->translate('An error occurred:')) ?></span> ' + (json.error ? (json.error) : response));
        }

        file.find('.demo-status-progress .demo-status-overall').each(function (item, inex)
        {
            scriptJquery(this).css('display','none');
        });
    }
</script>