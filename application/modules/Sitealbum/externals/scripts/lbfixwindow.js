var locationHref = window.location.href, defaultLoad = true, defaultLBAlbumPhotoContent = '', fullmode_photo = false, addAgainscrollFalg = true, rightSidePhotoContent, canClosePhotoLB = true, siteablum_loading_image = true, scrollPosition = {
  left: 0,
  top: 0
}, loadedAllPhotos = '', contentPhotoSize = {
  width: 0,
  height: 0
};
var createDefaultContentAdvLBSA = function(element) {

  scriptJquery.crtEle('input', {
    'id': 'canReloadSitealbum',
    'type': 'hidden',
    'value': 0
  }).appendTo(element);
  scriptJquery.crtEle('div', {
    'class': 'photo_lightbox_overlay'
  }).appendTo(element);
  scriptJquery.crtEle('div', {
    'id': 'photo_lightbox_close',
    'class': 'photo_lightbox_close',
    'onclick': "closeLightBoxAlbum()",
    'title': en4.core.language.translate("Press Esc to Close")
  }).appendTo(element);

  var photoContentDiv = scriptJquery.crtEle('div', {
    'id': 'white_content_default_album',
    'class': 'photo_lightbox_content_wrapper'
  });
  var photolbCont = scriptJquery.crtEle('div', {
    'class': 'photo_lightbox_cont'
  }).appendTo(photoContentDiv);

  if (en4.orientation == 'ltr') {
    var photolbLeft = scriptJquery.crtEle('div', {
      'id': 'photo_lightbox_left',
      'class': 'photo_lightbox_left',
      'styles': {
        'right': '1px'
      }
    }).appendTo(photolbCont);
  } else {
    var photolbLeft = scriptJquery.crtEle('div', {
      'id': 'photo_lightbox_left',
      'class': 'photo_lightbox_left',
      'styles': {
        'left': '1px'
      }
    }).appendTo(photolbCont);
  }

  var photolbLeftTable = scriptJquery.crtEle('table', {
    'width': '100%',
    'height': '100%'
  }).appendTo(photolbLeft);
  var photolbLeftTableTr = scriptJquery.crtEle('tr', {
  }).appendTo(photolbLeftTable);

  var photolbLeftTableTrTd = scriptJquery.crtEle('td', {
    'width': '100%',
    'height': '100%',
    'valign': 'middle'
  }).appendTo(photolbLeftTableTr);



  scriptJquery.crtEle('div', {
    'id': 'media_image_div_sitealbum',
    'class': 'photo_lightbox_image'
  }).appendTo(photolbLeftTableTrTd);
  scriptJquery.crtEle('div', {
    'class': 'lightbox_btm_bl'
  }).appendTo(photoContentDiv);
  photoContentDiv.appendTo(element);
  photoContentDiv.on('click', function(event) {
    event.stopPropagation();
  });

};


// Open the Advanced light Box
var openLightBoxAlbum = function(imagepath, url) {
  if (!scriptJquery("#white_content_default_album").length) {
    createDefaultContentAdvLBSA(scriptJquery("#album_light"));
  }
  //scriptJquery("#photo_lightbox_close").title="";
  scrollPosition['top'] = scriptJquery(window).scrollTop();
  scrollPosition['left'] = scriptJquery(window).scrollLeft();

  if(scriptJquery('.layout_page_sitealbum_album_view').length) { 
      scriptJquery('.layout_page_sitealbum_album_view').each(function(index,ele) { 
       scriptJquery('#album_light').appendTo(ele,'top'); 
      })
  }
  scriptJquery('#album_light').css("display","block"); 
  var loading_image_path = en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/icons/loader-large.gif';

  if (siteablum_loading_image == 0) {
   scriptJquery('#media_image_div_sitealbum').html("&nbsp;<img class='photo_lightbox_loader' src='" + loading_image_path + "'  />");
  } else {
    var remove_extra = 0;
    contentPhotoSize['height'] = scriptJquery("#photo_lightbox_left").size().height - remove_extra;
    remove_extra = remove_extra + 289;
    contentPhotoSize['width'] = scriptJquery("#photo_lightbox_left").size().width - remove_extra;
    document.getElementById('media_image_div_sitealbum').innerHTML = "&nbsp;<img class='lightbox_photo' src=" + imagepath + " style='max-width: " + contentPhotoSize['width'] + "px; max-height: " + contentPhotoSize['height'] + "px;'  />";
    scriptJquery(".lightbox_btm_bl").each(function(index,el) {
      scriptJquery(this).html("<center><img src='" + loading_image_path + "' style='height:30px;' /> </center>");
    });
  }
  if (scriptJquery('#arrowchat_base').length)
    scriptJquery('#arrowchat_base').css("display","none");
  if (scriptJquery('#wibiyaToolbar').length)
    scriptJquery('#wibiyaToolbar').css("display","none");
  setHtmlScroll("hidden");
  getSitealbumPhoto(url, 0, imagepath);
},
// Cloase the Advanced Light Box
        closeLightBoxAlbum = function()
{
  if (fullScreenApi.isFullScreen()) {
    fullScreenApi.cancelFullScreen()
  } else {
    defaultLoad = true;
    scriptJquery('#album_light').css("display","none");
    setHtmlScroll("auto");
    if (scriptJquery('#arrowchat_base').length)
      scriptJquery('#arrowchat_base').css("display","block");
    if (scriptJquery('#wibiyaToolbar').length)
      scriptJquery('#wibiyaToolbar').css("display","block");
    window.scroll(scrollPosition['left'], scrollPosition['top']); // horizontal and vertical scroll targets

    if (history.replaceState)
      history.replaceState({}, document.title, locationHref);
    else {
      window.location.hash = "";
    }
    if ($type(keyDownEventsSitealbumPhoto))
      document.onkeydown = null;
    if ($type(keyUpLikeEventSitealbumPhoto))
      document.onkeyup = null;
    if (document.getElementById('canReloadSitealbum').value == 1) {
      window.location.reload(true);
    }
    scriptJquery('#album_light').empty();
    loadedAllPhotos = '';
    //   scriptJquery("#white_content_default_album").innerHTML = defaultLBAlbumPhotoContent;
    fullmode_photo = false;
    getTaggerInstanceSitealbum();
  }
};

var adsinnerCommHTML = "";
// Get the photo Content
var getSitealbumPhoto = function(url, isajax, imagepath) {
  var photoUrl = url.replace("/sitealbums/", "/albums/");
  photoUrl = photoUrl.replace("/light-box-view/album_id/", "/view/album_id/");
  if (history.replaceState) {
    history.replaceState({}, document.title, photoUrl);
  } else {
    window.location.hash = photoUrl;
  }
  scriptJquery(".lightbox_btm_bl").each(function( index,el ) {
    if (isajax)
      el.innerHTML = "<center><img src='" + en4.core.staticBaseUrl + "application/modules/Seaocore/externals/images/icons/loader-large.gif' style='height:30px;' /> </center>";
  });
  
  if (isajax)
  document.getElementById('media_image_div_sitealbum').innerHTML = "&nbsp;<img class='lightbox_photo' src=" + imagepath + " style='max-width: " + contentPhotoSize['width'] + "px; max-height: " + contentPhotoSize['height'] + "px;'  />";

  var remove_extra = 0;
  contentPhotoSize['height'] = scriptJquery("#photo_lightbox_left").size().height - remove_extra;
  if (isajax == 0)
    remove_extra = remove_extra + 289;
  contentPhotoSize['width'] = scriptJquery("#photo_lightbox_left").size().width - remove_extra;

  addAgainscrollFalg = true;
  en4.core.request.send(scriptJquery.ajax({
    dataType: 'html',
    url: url,
    data: {
      format: 'html',
      isajax: isajax
    },
    success: function( responseHTML ) {
      if (scriptJquery('#white_content_default_album').length) {
        scriptJquery('#white_content_default_album').html(responseHTML);
        switchFullModePhoto(fullmode_photo);
      }
    }
  }), true);
},
        setHtmlScroll = function(cssCode) {
  scriptJquery('#html').css('overflow', cssCode);

},
// Close the All Photo Contener
        closeAllPhotoContener = function() {
  scriptJquery("#all_photos").css( 'height', "0px" );
  scriptJquery("#close_all_photos").css( 'height', "0px" );
  scriptJquery("#close_all_photos_btm").css( 'height', "0px" );
},
// View all photos of the album in bottom
        showAllPhotoContener = function(album_id, photo_id, count_photo) {
  var onePhotoSizeW = 144, onePhotoSizeH = 112;
  heightContent = onePhotoSizeH + 60;
  var inOneRow = Math.ceil((window.seaogetSize().x / (onePhotoSizeW + 40)));
  if (count_photo > inOneRow) {
    heightContent = heightContent + onePhotoSizeH - 2;
  }

  scriptJquery("#all_photos").css('height',heightContent + "px");
  scriptJquery("#close_all_photos").css('height',"100%");
  scriptJquery("#close_all_photos_btm").css("height","60px");
  scriptJquery("#photos_contener").css("max-height", (heightContent - 40) + "px")
  if (loadedAllPhotos != '') {
    scriptJquery("#photos_contener").empty();
    scriptJquery(loadedAllPhotos).appendTo(scriptJquery("#photos_contener"));
    onclickPhotoThumb(scriptJquery("#lb-all-thumbs-photo-" + photo_id));
    if (addAgainscrollFalg) {
      SEAOMooVerticalScroll('main_photos_contener', 'photos_contener', {});
      addAgainscrollFalg = false;
    }
  } else {
    en4.core.request.send(scriptJquery.ajax({
      dataType: 'html',
      url: en4.core.baseUrl + 'sitealbum/photo/get-all-photos',
      data: {
        format: 'html',
        album_id: album_id,
        photo_id: photo_id
      },
      success: function(responseHTML) {
        scriptJquery("#photos_contener").empty();
        loadedAllPhotos = responseHTML;
        scriptJquery(responseHTML).appendTo(scriptJquery("#photos_contener"));
        onclickPhotoThumb(scriptJquery("#lb-all-thumbs-photo-" + photo_id));
        SEAOMooVerticalScroll('main_photos_contener', 'photos_contener', {});
        addAgainscrollFalg = false;
      }
    }), {
      "force": true
    });
  }
},
// Selected the Thumb
onclickPhotoThumb = function(element) {
  if (element.prop('tagName').toLowerCase() == 'a') {
    element = element.parent('li');
  }
  var myContainer = element.parent('.lb_photos_contener').parent();
  myContainer.find('ul > li').removeClass('sea_val_photos_thumbs_selected');
  element.addClass('sea_val_photos_thumbs_selected');

},
showPhotoToggleContent = function(element_id) {
  var el = scriptJquery( '#' + element_id);
  el.toggleClass('sea_photo_box_open');
  el.toggleClass('sea_photo_box_closed');
},
// Hide and Show Right Side Box
switchFullModePhoto = function(fullmode) {
  if (!scriptJquery("#full_screen_display_captions_on_image").length)
    return;
  if (fullmode) {
    fullScreenApi.requestFullScreen(document.body);
    if (scriptJquery("#photo_owner_lb_fullscreen").length)
      scriptJquery("#photo_owner_lb_fullscreen").css("display","block");
    if (scriptJquery("#photo_owner_titile_lb_fullscreen").length)
      scriptJquery("#photo_owner_titile_lb_fullscreen").css("display","block");
    if (scriptJquery("#photo_owner_titile_lb_fullscreen_sep").length)
      scriptJquery("#photo_owner_titile_lb_fullscreen_sep").css("display","block");
    if (scriptJquery("#full_screen_display_captions_on_image").length)
      scriptJquery("#full_screen_display_captions_on_image").css("display","block");
    scriptJquery("#photo_lightbox_right_content").css('width','1px');
    scriptJquery("#photo_lightbox_right_content").css('visibility','hidden');
    if (en4.orientation == 'ltr') {
      scriptJquery("#photo_lightbox_left").css('right', '1px');
    } else {
      scriptJquery("#photo_lightbox_left").css('left','1px');
    }
    scriptJquery("#full_mode_photo_button").css("display","none");
    scriptJquery("#comment_count_photo_button").css("display","block");
    if (scriptJquery("#full_screen_display_captions_on_image_dis").length) {
      setTimeout(function() {
        if (!scriptJquery("#media_photo").length)
          return;
        var width_ln = scriptJquery("#media_photo").getCoordinates().width;
        var total_char = 2 * (width_ln / 6).toInt();
        if (total_char <= 100)
          total_char = 100;
        var str = scriptJquery("#full_screen_display_captions_on_image_dis").html();
        if (str.length > total_char) {
          scriptJquery("#full_screen_display_captions_on_image_dis").html(str.substr(0, (total_char - 3)) + "...");
        }
      }, 50);
    }
  } else {
    if (scriptJquery("#photo_owner_lb_fullscreen").length)
      scriptJquery("#photo_owner_lb_fullscreen").css("display","none");
    if (scriptJquery("#photo_owner_titile_lb_fullscreen").length)
      scriptJquery("#photo_owner_titile_lb_fullscreen").css("display","none");
    if (scriptJquery("#photo_owner_titile_lb_fullscreen_sep").length)
      scriptJquery("#photo_owner_titile_lb_fullscreen_sep").css("display","none");
    if (scriptJquery("#full_screen_display_captions_on_image").length)
      scriptJquery("#full_screen_display_captions_on_image").css("display","none");
    scriptJquery("#photo_lightbox_right_content").css('width','300px');
    scriptJquery("#photo_lightbox_right_content").css('visibility','visible');
    if (en4.orientation == 'ltr') {
      scriptJquery("#photo_lightbox_left").css('right','300px');
    } else {
      scriptJquery("#photo_lightbox_left").css('left','300px');
    }
    scriptJquery("#full_mode_photo_button").css("display","block");
    scriptJquery("#comment_count_photo_button").css("display","none");
  }

  fullmode_photo = fullmode;
  contentPhotoSize['height'] = scriptJquery("#photo_lightbox_left").size().height;
  contentPhotoSize['width'] = scriptJquery("#photo_lightbox_left").size().width;
  setPhotoContent();
},
        setPhotoContent = function() {
  if (scriptJquery("#media_photo").length) {

    scriptJquery("#media_photo").css("max-width", contentPhotoSize['width'] + "px");
    scriptJquery("#media_photo").css("max-height", contentPhotoSize['height'] + "px");
    scriptJquery("#media_photo_next").css("max-width", contentPhotoSize['width'] + "px");
    scriptJquery("#media_photo_next").css("max-height", contentPhotoSize['height'] + "px");
    setTimeout("getTaggerInstanceSitealbum()", 1250);
  }
};
// ADD Fullscreen api
(function() {
  var api = {
    supportsFullScreen: false,
    isFullScreen: function() {
      return false;
    },
    requestFullScreen: function() {
    },
    cancelFullScreen: function() {
    },
    fullScreenEventName: '',
    prefix: ''
  },
  browserPrefixes = 'webkit moz o ms khtml'.split(' ');

  // Check for native support.  
  if (typeof document.cancelFullScreen != 'undefined') {
    api.supportsFullScreen = true;
  } else {
    // Check for fullscreen support by browser prefix.  
    for (var i = 0, il = browserPrefixes.length; i < il; i++) {
      api.prefix = browserPrefixes[i];
      functionName = api.prefix + 'CancelFullScreen';

      if (typeof document[functionName] != 'undefined') {
        api.supportsFullScreen = true;
        break;
      }
    }
  }

  // Update methods.  
  if (api.supportsFullScreen) {
    api.fullScreenEventName = api.prefix + 'fullscreenchange';

    api.isFullScreen = function() {
      switch (this.prefix) {
        case '':
          return document.fullScreen;
        case 'webkit':
          return document.webkitIsFullScreen;
        default:
          return document[this.prefix + 'FullScreen'];
      }
    }
    api.requestFullScreen = function(el) {
      switch (this.prefix) {
        case '':
          return el.requestFullScreen();
        case 'webkit':
          /* @TODO:: INPUT KEYS (A-I) NOT WORKING*/
          return /*el.webkitRequestFullScreen(Element.ALLOW_KEYBOARD_INPUT)*/;
        default:
          return el[this.prefix + 'RequestFullScreen']();
      }

    }
    api.cancelFullScreen = function(el) {
      if (this.prefix === '') {
        return document.cancelFullScreen();
      } else {
        return document[this.prefix + 'CancelFullScreen']();
      }
    }
  }

  // Export api.  
  window.fullScreenApi = api;
})();

if (fullScreenApi.supportsFullScreen === true) {
  document.addEventListener(fullScreenApi.fullScreenEventName, function(e) {
    if (document.getElementById('album_light').css('display') != 'block')
      return;
    switchFullModePhoto(fullScreenApi.isFullScreen());
    var html_titile = en4.core.language.translate("Press Esc to Close");
    if (fullScreenApi.isFullScreen()) {
      html_titile = en4.core.language.translate("Press Esc to exit Full-screen");
    }
    scriptJquery("#photo_lightbox_close").title = html_titile;
    resetPhotoContent();
    if (typeof rightSidePhotoContent != 'undefined')
      rightSidePhotoContent.update();
  }, true);
}

var resetPhotoContent = function() {
  if (scriptJquery('#ads').length) {
    if (scriptJquery('#ads_hidden').length) {
      if (scriptJquery('#ads').getCoordinates().height < 30) {
        scriptJquery('#ads').empty();
      }
      adsinnerHTML = scriptJquery('#ads').html();
    } else {
      scriptJquery('#ads').html(adsinnerHTML);
    }
    setTimeout(function() {
      if (!scriptJquery('#ads').length)
        return;
      scriptJquery('#ads').css('bottom','0px');
      if (scriptJquery('#photo_lightbox_right_content').getCoordinates().height < (scriptJquery('#photo_right_content').getCoordinates().height + scriptJquery('#ads').getCoordinates().height + 10)) {
        scriptJquery('#ads').empty();
        scriptJquery('#main_right_content_area').css('height',scriptJquery('#photo_lightbox_right_content').getCoordinates().height - 2 + "px");
        scriptJquery('#main_right_content').css('height',scriptJquery('#photo_lightbox_right_content').getCoordinates().height - 2 + "px");
      } else {
        scriptJquery('#main_right_content_area').css('height',scriptJquery('#photo_lightbox_right_content').getCoordinates().height - (scriptJquery('#ads').getCoordinates().height + 10) + "px");
        scriptJquery('#main_right_content').css('height',scriptJquery('#photo_lightbox_right_content').getCoordinates().height - (scriptJquery('#ads').getCoordinates().height + 10) + "px");
      }
    }, 1000 );
  }
};

/* Photo/light-box-view-fix-window */
var showeditDescriptionSitealbum = function() {
  if (document.getElementById('edit_sitealbum_description')) {
    if (scriptJquery('#link_sitealbum_description').css('display') == "block") {
      scriptJquery('#link_sitealbum_description').css("display","none");
      scriptJquery('#edit_sitealbum_description').css("display","block");
      scriptJquery('#editor_sitealbum_description').focus();
    } else {
      scriptJquery('#link_sitealbum_description').css("display","block");
      scriptJquery('#edit_sitealbum_description').css("display","none");
    }

    if (scriptJquery('#sitealbum_description_loading').length)
      scriptJquery('#sitealbum_description_loading').css("display","none");
  }
};

var featuredPhoto = function(subject_guid)
{
  en4.core.request.send(scriptJquery.ajax({
    method: 'post',
    'url': en4.core.baseUrl + 'sitealbum/photo/featured',
    'data': {
      format: 'html',
      'subject': subject_guid
    },
    success: function(responseHTML) {
      if (scriptJquery('#featured_sitealbum_photo').css('display') == 'none') {
        scriptJquery('#featured_sitealbum_photo').css('display','');
        scriptJquery('#un_featured_sitealbum_photo').css("display","none");
      } else {
        scriptJquery('#un_featured_sitealbum_photo').css('display','');
        scriptJquery('#featured_sitealbum_photo').css("display","none");
      }
    }
  }), {
    "force": true
  });
  return false;

};
function saveeditPhotoDescriptionSA(photo_id)
{
  // var photo_id = '<?php echo $this->photo->getIdentity(); ?>';
  var str = document.getElementById('editor_sitealbum_description').value.replace('/\n/g', '<br />');
  var str_temp = document.getElementById('editor_sitealbum_description').value;

  if (document.getElementById('sitealbum_description_loading'))
    document.getElementById('sitealbum_description_loading').style.display = "";

  document.getElementById('edit_sitealbum_description').style.display = "none";
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    url: en4.core.baseUrl + 'sitealbum/photo/edit-description',
    data: {
      format: 'html',
      text_string: str_temp,
      photo_id: photo_id
    },
    success: function(responseHTML) {

      if (str == '')
        str_temp = en4.core.language.translate('Add a caption');
      document.getElementById('sitealbum_description').innerHTML = str_temp.replace(/\n/gi, "<br /> \n");
      showeditDescriptionSitealbum();
      var descEls = scriptJquery('.lightbox_photo_description');
      if (descEls.length > 0) {
        descEls.enableLinks();
      }
    }
  }), {
    "force": true
  });

}

/*  
 EDIT THE TITLE
 */
var showeditPhotoTitleSA = function() {
  if (document.getElementById('edit_seaocore_title')) {
    if (document.getElementById('link_seaocore_title').style.display == "block") {
      document.getElementById('link_seaocore_title').style.display = "none";
      document.getElementById('edit_seaocore_title').style.display = "block";
      scriptJquery('#editor_seaocore_title').focus();
    } else {
      document.getElementById('link_seaocore_title').style.display = "block";
      document.getElementById('edit_seaocore_title').style.display = "none";
    }

    if (document.getElementById('seaocore_title_loading'))
      document.getElementById('seaocore_title_loading').style.display = "none";
  }
};

var saveeditPhotoTitleSA = function(photo_id, resourcetype)
{

  var str = document.getElementById('editor_seaocore_title').value.replace('/\n/g', '<br />');
  var str_temp = document.getElementById('editor_seaocore_title').value;

  if (document.getElementById('seaocore_title_loading'))
    document.getElementById('seaocore_title_loading').style.display = "";
  document.getElementById('edit_seaocore_title').style.display = "none";
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    url: en4.core.baseUrl + 'sitealbum/photo/edit-title',
    data: {
      format: 'html',
      text_string: str_temp,
      photo_id: photo_id,
      resource_type: resourcetype
    },
    success: function(responseHTML) {
      if (str == '')
        str_temp = en4.core.language.translate('Add a title');
      document.getElementById('seaocore_title').innerHTML = str_temp;
      showeditPhotoTitleSA();
    }
  }), {
    "force": true
  });
};
  