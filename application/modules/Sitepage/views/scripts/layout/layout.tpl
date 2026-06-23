<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: layout.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headScript()
  ->prependFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/admin/layoutchoo.js')
  ->prependFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/admin/layout.js')
  ->prependFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/admin/adminlayout.js');
?>

<?php 
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/pagelayout.css'); 
?> 
<script type="text/javascript">
	var hideWidgetIds=new Array();
  window.addEvent ('domready', function () {
    var globalContentElement = en4.seaocore.getDomElements('content');
		if (scriptJquery('.pagelayout_layoutbox_header')) {
      <?php $var = $this->translate('Global Header'); ?>
			layoutAdmin(globalContentElement).find('.pagelayout_layoutbox_header').innerHTML = '<span><?php echo $var ?></span>'

    }
   
		if (scriptJquery('.pagelayout_layoutbox_footer')) {
      <?php $var1 = $this->translate('Global Footer'); ?>
			layoutAdmin(globalContentElement).find('.pagelayout_layoutbox_footer').innerHTML = '<span><?php echo $var1 ?></span>'

    }	
  });
  var Drag = function(){



      this.options: {/*
          onBeforeStart: $empty(thisElement),
          onStart: $empty(thisElement, event),
          onSnap: $empty(thisElement)
          onDrag: $empty(thisElement, event),
          onCancel: $empty(thisElement),
          onComplete: $empty(thisElement, event),*/
          snap: 6,
          unit: 'px',
          grid: false,
          style: true,
          limit: false,
          handle: false,
          invert: false,
          preventDefault: false,
          stopPropagation: false,
          modifiers: {x: 'left', y: 'top'}
      }

      this.initialize = function(){
          var params = Array.link(arguments, {'options': Object.type, 'element': $defined});
          this.element = document.id(params.element);
          this.document = this.element.getDocument();
          this.options = scriptJquery.extend(this.options,params.options || {});
          var htype = $type(this.options.handle);
          this.handles = ((htype == 'array' || htype == 'collection') ? scriptJquery(this.options.handle) : document.id(this.options.handle)) || this.element;
          this.mouse = {'now': {}, 'pos': {}};
          this.value = {'start': {}, 'now': {}};

          this.selection = (Browser.Engine.trident) ? 'selectstart' : 'mousedown';

          this.bound = {
              start: this.start.bind(this),
              check: this.check.bind(this),
              drag: this.drag.bind(this),
              stop: this.stop.bind(this),
              cancel: this.cancel.bind(this),
              eventStop: $lambda(false)
          };
          this.attach();
      }

      this.attach = function(){
          this.handles.on('mousedown', this.bound.start);
          return this;
      }

      this.detach = function(){
          this.handles.off('mousedown', this.bound.start);
          return this;
      }

      this.start = function(event){
          if (event.rightClick) return;
          if (this.options.preventDefault) event.preventDefault();
          if (this.options.stopPropagation) event.stopPropagation();
          this.mouse.start = event.page;
          // this.trigger('beforeStart', this.element);
          var limit = this.options.limit;
          this.limit = {x: [], y: []};
          var styles = this.element.getStyles('left', 'right', 'top', 'bottom');
          this._invert = {
              x: this.options.modifiers.x == 'left' && styles.left == 'auto' &&
                !isNaN(styles.right.toInt()) && (this.options.modifiers.x = 'right'),
              y: this.options.modifiers.y == 'top' && styles.top == 'auto' &&
                !isNaN(styles.bottom.toInt()) && (this.options.modifiers.y = 'bottom')
          };

          var z, coordinates;
          for (z in this.options.modifiers){
              if (!this.options.modifiers[z]) continue;

              var style = this.element.getStyle(this.options.modifiers[z]);

              // Some browsers (IE and Opera) don't always return pixels.
              if (style && !style.match(/px$/)){
                  if (!coordinates) coordinates = this.element.getCoordinates(this.element.getOffsetParent());
                  style = coordinates[this.options.modifiers[z]];
              }

              if (this.options.style) this.value.now[z] = (style || 0).toInt();
              else this.value.now[z] = this.element[this.options.modifiers[z]];

              if (this.options.invert) this.value.now[z] *= -1;
              if (this._invert[z]) this.value.now[z] *= -1;

              this.mouse.pos[z] = event.page[z] - this.value.now[z];

              if (limit && limit[z]){
                  for (var i = 2; i--; i){
                      if ($chk(limit[z][i])) this.limit[z][i] = $lambda(limit[z][i])();
                  }
              }
          }

          if ($type(this.options.grid) == 'number') this.options.grid = {x: this.options.grid, y: this.options.grid};
          this.document.addEventListeners({mousemove: this.bound.check, mouseup: this.bound.cancel});
          this.document.addEventListener(this.selection, this.bound.eventStop);
      }

      this.check = function(event){
          if (this.options.preventDefault) event.preventDefault();
          var distance = Math.round(Math.sqrt(Math.pow(event.page.x - this.mouse.start.x, 2) + Math.pow(event.page.y - this.mouse.start.y, 2)));
          if (distance > this.options.snap){
              this.cancel();
              this.document.addEventListeners({
                  mousemove: this.bound.drag,
                  mouseup: this.bound.stop
              });
              // this.trigger('start', [this.element, event]).trigger('snap', this.element);
          }
      }

      this.drag = function(event){
          if (this.options.preventDefault) event.preventDefault();
          this.mouse.now = event.page;
          for (var z in this.options.modifiers){
              if (!this.options.modifiers[z]) continue;
              this.value.now[z] = this.mouse.now[z] - this.mouse.pos[z];
              if (this.options.invert) this.value.now[z] *= -1;
              if (this._invert[z]) this.value.now[z] *= -1;
              if (this.options.limit && this.limit[z]){
                  if ($chk(this.limit[z][1]) && (this.value.now[z] > this.limit[z][1])){
                      this.value.now[z] = this.limit[z][1];
                  } else if ($chk(this.limit[z][0]) && (this.value.now[z] < this.limit[z][0])){
                      this.value.now[z] = this.limit[z][0];
                  }
              }
              if (this.options.grid[z]) this.value.now[z] -= ((this.value.now[z] - (this.limit[z][0]||0)) % this.options.grid[z]);
              if (this.options.style) {
                  this.element.css(this.options.modifiers[z], this.value.now[z] + this.options.unit);
              } else {
                  this.element[this.options.modifiers[z]] = this.value.now[z];
              }
          }
          this.trigger('drag', [this.element, event]);
      }

      this.cancel= function(event){
          this.document.off('mousemove', this.bound.check);
          this.document.off('mouseup', this.bound.cancel);
          if (event){
              this.document.off(this.selection, this.bound.eventStop);
              // this.trigger('cancel', this.element);
          }
      }

      this.stop = function(event){
          this.document.off(this.selection, this.bound.eventStop);
          this.document.off('mousemove', this.bound.drag);
          this.document.off('mouseup', this.bound.stop);
          // if (event) this.trigger('complete', [this.element, event]);
      }
      this.initialize();

  };

  Drag.Move = function(element, options){

  this.__proto__ = new Drag();

      this.options: {/*
          onEnter: $empty(thisElement, overed),
          onLeave: $empty(thisElement, overed),
          onDrop: $empty(thisElement, overed, event),*/
          droppables: [],
          container: false,
          precalculate: false,
          includeMargins: true,
          checkDroppables: true
      }

      this.initialize = function(element, options){
        this.__proto__.initialize.call(element,scriptJquery.extend(options,this.__proto__.options));
          // this.parent(element, options);
          element = this.element;

          this.droppables = scriptJquery(this.options.droppables);
          this.container = document.id(this.options.container);

          if (this.container && $type(this.container) != 'element')
              this.container = document.id(this.container.getDocument().body);

          if (this.options.style){
              if (this.options.modifiers.x == "left" && this.options.modifiers.y == "top"){
                  var .parentstyles,
                      parent = document.id(element.getOffsetParent());
                  if (parent) .parentstyles = parent.getStyles('border-top-width', 'border-left-width');

                  var styles = element.getStyles('left', 'top');
                  if (parent && (styles.left == 'auto' || styles.top == 'auto')){
                      var parentPosition = element.getPosition(parent);
                      parentPosition.x = parentPosition.x - (.parentstyles['border-left-width'] ? .parentstyles['border-left-width'].toInt() : 0);
                      parentPosition.y = parentPosition.y - (.parentstyles['border-top-width'] ? .parentstyles['border-top-width'].toInt() : 0);
                      element.setPosition(parentPosition);
                  }
              }
              if (element.css('position') == 'static') element.css('position', 'absolute');
          }

          this.addEventListener('start', this.checkDroppables, true);

          this.overed = null;
      }

      this.start = function(event){
          if (this.container) this.options.limit = this.calculateLimit();

          if (this.options.precalculate){
              this.positions = this.droppables.map(function(el){
                  return el.getCoordinates();
              });
          }

          this.__proto__.start.call(event);
      }

      this.calculateLimit = function(){
          var offsetParent = document.id(this.element.getOffsetParent()) || document.body,
              containerCoordinates = this.container.getCoordinates(offsetParent),
              containerBorder = {},
              elementMargin = {},
              elementBorder = {},
              containerMargin = {},
              offsetParentBorder = {},
              offsetParentPadding = {};

          ['top', 'right', 'bottom', 'left'].each(function(pad){
              containerBorder[pad] = this.container.getStyle('border-' + pad).toInt();
              elementBorder[pad] = this.element.getStyle('border-' + pad).toInt();
              elementMargin[pad] = this.element.getStyle('margin-' + pad).toInt();
              containerMargin[pad] = this.container.getStyle('margin-' + pad).toInt();
              offsetParentPadding[pad] = offsetParent?offsetParent.getStyle('padding-' + pad).toInt():0;
                          offsetParentBorder[pad] = offsetParent?offsetParent.getStyle('border-' + pad).toInt():0;
          }, this);

          var width = this.element.offsetWidth + elementMargin.left + elementMargin.right,
              height = this.element.offsetHeight + elementMargin.top + elementMargin.bottom,
              left = 0,
              top = 0,
              right = containerCoordinates.right - containerBorder.right - width,
              bottom = containerCoordinates.bottom - containerBorder.bottom - height;

          if (this.options.includeMargins){
              left += elementMargin.left;
              top += elementMargin.top;
          } else {
              right += elementMargin.right;
              bottom += elementMargin.bottom;
          }

          if (this.element.getStyle('position') == 'relative'){
              var coords = this.element.getCoordinates(offsetParent);
              coords.left -= this.element.getStyle('left').toInt();
              coords.top -= this.element.getStyle('top').toInt();

              left += containerBorder.left - coords.left;
              top += containerBorder.top - coords.top;
              right += elementMargin.left - coords.left;
              bottom += elementMargin.top - coords.top;

              if (this.container != offsetParent){
                  left += containerMargin.left + offsetParentPadding.left;
                  top += (Browser.Engine.trident4 ? 0 : containerMargin.top) + offsetParentPadding.top;
              }
          } else {
              left -= elementMargin.left;
              top -= elementMargin.top;
              if (this.container == offsetParent){
                  right -= containerBorder.left;
                  bottom -= containerBorder.top;
              } else {
                  left += containerCoordinates.left + containerBorder.left - offsetParentBorder.left;
                  top += containerCoordinates.top + containerBorder.top - offsetParentBorder.top;
                  right -= offsetParentBorder.left;
                  bottom -= offsetParentBorder.top;
              }
          }

          return {
              x: [left, right],
              y: [top, bottom]
          };
      }

      this.checkAgainst = function(el, i){
          el = (this.positions) ? this.positions[i] : el.getCoordinates();
          var now = this.mouse.now;
          return (now.x > el.left && now.x < el.right && now.y < el.bottom && now.y > el.top);
      }

      this.checkDroppables = function(){
          var overed = this.droppables.filter(this.checkAgainst, this).getLast();
          if (this.overed != overed){
              // if (this.overed) this.trigger('leave', [this.element, this.overed]);
              // if (overed) this.trigger('enter', [this.element, overed]);
              this.overed = overed;
          }
      }

      this.drag = function(event){
          this.__proto__.drag.call(event);
          if (this.options.checkDroppables && this.droppables.length) this.checkDroppables();
      }

      this.stop = function(event){
          this.checkDroppables();
          // this.trigger('drop', [this.element, this.overed, event]);
          this.overed = null;
          return this.__proto__.stop.call(this);
      }

      this.initialize(element, options);

  };

  var Sortables = function(lists, options){



      this.options: {/*
          onSort: $empty(element, clone),
          onStart: $empty(element, clone),
          onComplete: $empty(element),*/
          snap: 4,
          opacity: 1,
          clone: false,
          revert: false,
          handle: false,
          constrain: false,
          preventDefault: false
      }

      this.initialize = function(lists, options){
          this.options = scriptJquery.extend(this.options,options);
          this.elements = [];
          this.lists = [];
          this.idle = true;

          this.addLists(scriptJquery(document.id(lists) || lists));
          if (!this.options.clone) this.options.revert = false;
          if (this.options.revert) this.effect = new Fx.Morph(null, $merge({duration: 250, link: 'cancel'}, this.options.revert));
      }

      this.attach= function(){
          this.addLists(this.lists);
          return this;
      }

      this.detach = function(){
          this.lists = this.removeLists(this.lists);
          return this;
      }

      this.addItems = function(){
          Array.flatten(arguments).each(function(element){
              this.elements.push(element);
              var start = element.retrieve('sortables:start', this.start.bindWithEvent(this, element));
              (this.options.handle ? element.find(this.options.handle) || element : element).on('mousedown', start);
          }, this);
          return this;
      }

      this.addLists = function(){
          Array.flatten(arguments).each(function(list){
              this.lists.push(list);
              this.addItems(list.getChildren());
          }, this);
          return this;
      }

      this.removeItems = function(){
          return scriptJquery(Array.flatten(arguments).map(function(element){
              this.elements.erase(element);
              var start = element.data('sortables:start');
              (this.options.handle ? element.find(this.options.handle) || element : element).off('mousedown', start);

              return element;
          }, this));
      }

      this.removeLists = function(){
          return scriptJquery(Array.flatten(arguments).map(function(list){
              this.lists.erase(list);
              this.removeItems(list.getChildren());

              return list;
          }, this));
      }

      this.getClone = function(event, element){
          if (!this.options.clone) return scriptJquery.crtEle(element.tagName).appendTo(document.body);
          if ($type(this.options.clone) == 'function') return this.options.clone.call(this, event, element, this.list);
          var clone = element.clone(true).css({
              margin: '0px',
              position: 'absolute',
              visibility: 'hidden',
              'width': element.getStyle('width')
          });
          //prevent the duplicated radio inputs from unchecking the real one
          if (clone.html().test('radio')) {
              clone.find('input[type=radio]').each(function(input, i) {
                  input.attr('name', 'clone_' + i);
                  if (input.attr('checked')) element.find('input[type=radio]')[i].attr('checked', true);
              });
          }

          return clone.appendTo(this.list).position(element.position(element.getOffsetParent()));
      }

      this.getDroppables = function(){
          var droppables = this.list.getChildren();
          if (!this.options.constrain) droppables = this.lists.concat(droppables).erase(this.list);
          return droppables.erase(this.clone).erase(this.element);
      }

      this.insert = function(dragging, element){
          var where = 'inside';
          if (this.lists.contains(element)){
              this.list = element;
              this.drag.droppables = this.getDroppables();
          } else {
              where = this.element.getAllPrevious().contains(element) ? 'before' : 'after';
          }
          this.element.appendTo(element, where);
          // this.trigger('sort', [this.element, this.clone]);
      }

      this.start = function(event, element){
          if (
              !this.idle ||
              event.rightClick ||
              ['button', 'input'].contains(document.id(event.target).get('tag'))
          ) return;

          this.idle = false;
          this.element = element;
          this.opacity = element.get('opacity');
          this.list = element.parent();
          this.clone = this.getClone(event, element);

          this.drag = new Drag.Move(this.clone, {
              preventDefault: this.options.preventDefault,
              snap: this.options.snap,
              container: this.options.constrain && this.element.parent(),
              droppables: this.getDroppables(),
              onSnap: function(){
                  event.stop();
                  this.clone.css('visibility', 'visible');
                  this.element.attr('opacity', this.options.opacity || 0);
                  this.trigger('start', [this.element, this.clone]);
              }.bind(this),
              onEnter: this.insert.bind(this),
              onCancel: this.reset.bind(this),
              onComplete: this.end.bind(this)
          });

          this.clone.appendTo(this.element, 'before');
          this.drag.start(event);
      }

      this.end = function(){
          this.drag.detach();
          this.element.attr('opacity', this.opacity);
          if (this.effect){
              var dim = this.element.getStyles('width', 'height');
              var pos = this.clone.computePosition(this.element.getPosition(this.clone.getOffsetParent()));
              this.effect.element = this.clone;
              this.effect.start({
                  top: pos.top,
                  left: pos.left,
                  width: dim.width,
                  height: dim.height,
                  opacity: 0.25
              }).chain(this.reset.bind(this));
          } else {
              this.reset();
          }
      }

      this.reset = function(){
          this.idle = true;
          this.clone.remove();
          this.trigger('complete', this.element);
      }

      this.serialize = function(){
          var params = Array.link(arguments, {modifier: Function.type, index: $defined});
          var serial = this.lists.map(function(list){
              return list.getChildren().map(params.modifier || function(element){
                  return element.attr('id');
              }, this);
          }, this);

          var index = params.index;
          if (this.lists.length == 1) index = 0;
          return $chk(index) && index >= 0 && index < this.lists.length ? serial[index] : serial;
      }

  };

  var NestedDragMove = function(){

      this.__proto__ = new Drag.Move();

    
    this.checkDroppables = function(){
      //var overed = this.droppables.filter(this.checkAgainst, this).getLast();
      var overedMulti = this.droppables.filter(this.checkAgainst, this);
      
      // Pick the smallest one
      var overed;
      var smallestOvered = false;
      var overedSizes = [];
      overedMulti.each(function(currentOvered, index) {
        var overedSize = currentOvered.getSize().x * currentOvered.getSize().y;
        if( smallestOvered === false || overedSize < smallestOvered ) {
          overed = currentOvered;
          smallestOvered = overedSize;
        }
      });

      if (this.overed != overed){
        if (this.overed) {
          // this.trigger('leave', [this.element, this.overed]);
        }
        if (overed) {
          // this.trigger('enter', [this.element, overed]);
        }
        this.overed = overed;
      }
    }
  };
  
  var NestedSortables = function(){

    this.__proto__ = new Sortables();


    this.getDroppables = function(){
            var droppables = this.list.getChildren('ul, li');
//            var droppables = new Elements();
//            scriptJquery(this.lists).each(function(el) {
//              droppables.combine(el);
//              droppables.combine(el.getChildren('ul, li'));
//            });
            droppables = droppables.filter(function(el) {
              return el && 'get' in el && 
                (el.get('tag') == 'ul' || el.get('tag') == 'li') &&
                el != this.element && el != this.clone;
            }.bind(this));
            if (!this.options.constrain) {
              droppables = this.lists.concat(droppables);
              if( !this.list.hasClass('sortablesForceInclude') ) droppables.erase(this.list);
            }
            return droppables.erase(this.clone).erase(this.element);
    }
    
    
    this.start = function(event, element){
            if (!this.idle) return;
            for(var i=0; i< hideWidgetIds.length;i++){
             if(element.attr('id') ==hideWidgetIds[i]){
                return;
             }
           }
            this.idle = false;
            this.element = element;
            this.opacity = element.attr('opacity');
            this.list = elementparent();
            this.clone = this.getClone(event, element);

            this.drag = new NestedDragMove(this.clone, {
                    snap: this.options.snap,
                    container: this.options.constrain && this.element.parent(),
                    droppables: this.getDroppables(),
                    onSnap: function(){
                            event.stop();
                            this.clone.css('visibility', 'visible');
                            this.element.attr('opacity', this.options.opacity || 0);
                            this.trigger('start', [this.element, this.clone]);
                    }.bind(this),
                    onEnter: this.insert.bind(this),
                    onCancel: this.reset.bind(this),
                    onComplete: this.end.bind(this)
            });

            this.clone.appendTo(this.element, 'before');
            this.drag.start(event);
    }

    this.insert = function(dragging, element) {
      if( this.element.hasChild(element) ) return;
      //this.parent(dragging, element);
      
      //insert: function(dragging, element){
      var where = 'inside';
      if (this.lists.contains(element)){
        if( element.hasClass('sortablesForceInclude') && element == this.list ) return;
        this.list = element;
        this.drag.droppables = this.getDroppables();
      } else {
              where = this.element.getAllPrevious().contains(element) ? 'before' : 'after';
      }
      this.element.appendTo(element, where);
      // this.trigger('sort', [this.element, this.clone]);
      //},
    }
  }
</script>

<script type="text/javascript">
  var currentPage = '<?php echo $this->page ?>';
  var newContentIndex = 1;
  var currentParent;
  var currentNextSibling;
  var contentByName = <?php echo Zend_Json::encode($this->contentByName) ?>;
  var currentModifications = [];
  var currentLayout = '<?php echo $this->pageObject->layout ?>';
  var ContentSortables;
  var ContentTooltips;

  <?php if(!$this->adminDriven):?>
		window.onbeforeunload = function(event) {
			if( currentModifications.length > 0 ) {
				return '<?php echo $this->string()->escapeJavascript($this->translate(' - All unsaved changes to pages or widgets will be lost - ')) ?>'
				//return 'I\'m sorry Dave, I can\'t do that.';
			}
		}
  <?php endif;?>
  /* modifications */
  var pushModification = function(type) {
    if( !currentModifications.contains(type) ) {
      currentModifications.push(type);

      // Add CSS class for save button while active modifications
      if( type == 'info' ) {
        layoutAdmin('pagelayout_layoutbox_menu_pageinfo').addClass('pagelayout_content_modifications_active');
      } else if( type == 'main' ) {
        layoutAdmin('pagelayout_layoutbox_menu_savechanges').addClass('pagelayout_content_modifications_active');
      }
    }
  }

  var eraseModification = function(type) {
    currentModifications.erase(type);
    // Remove active notifications CSS class
      if( type == 'info' ) {
        layoutAdmin('pagelayout_layoutbox_menu_pageinfo').removeClass('pagelayout_content_modifications_active');
      } else if( type == 'main' ) {
        layoutAdmin('pagelayout_layoutbox_menu_savechanges').removeClass('pagelayout_content_modifications_active');
      }
  }
  /* Attach javascript to existing elements */
  window.on('load', function() {
    // Add info
    scriptJquery('li.pagelayout_content_draggable').each(function(element) {
      var elClass = element.get('class');
      var matches = elClass.match(/pagelayout_content_widget_([^ ]+)/i);
      if( !$type(matches) || !$type(matches[1])) return;
      var name = matches[1];
      var info = contentByName[name] || {};

      element.store('contentInfo', info);

      // Add info for tooltips
      element.store('tip:title', info.title || 'Missing widget: ' + matches[1]);
      element.store('tip:text', info.description || 'Missing widget: ' + matches[1]);
    });

    // Monitor form inputs for changes
    scriptJquery('#pagelayout_layoutbox_menu_pageinfo input').on('change', function(event) {
      if( event.target.get('tag') != 'input' ) return;
      pushModification('info');
    });

    // Add tooltips
    ContentTooltips = new Tips(scriptJquery('ul#column_stock li.pagelayout_content_draggable'), {
      
    });

    // Make sortable
    ContentSortables = new NestedSortables(scriptJquery('ul.pagelayout_content_sortable'), {
      constrain : false,
      clone: function(event, element, list) {
        var tmp = element.clone(true).csss({
          margin: '0px',
          position: 'absolute',
          visibility: 'hidden',
          zIndex: 9000,
          'width': element.getStyle('width')
        }).injectSeaoCustom(this.list).setPosition(element.getPosition(element.getOffsetParent()));
        return tmp;
      },
      onStart : function(element, clone) {
        element.addClass('pagelayout_content_dragging');
        currentParent = element.parent();
        currentNextSibling = element.getNext();
      },
      onComplete : function(element, clone) {
        element.removeClass('pagelayout_content_dragging');
        if( !currentParent ) {
          //alert('missing parent error');
          return;
        }
        
        // If it's coming from stock and going into stock, destroy and insert back into original location
        if( currentParent.hasClass('pagelayout_content_stock_sortable') && element.parent().hasClass('pagelayout_content_stock_sortable') ) {
          if( currentNextSibling ) {
            element.injectSeaoCustom(currentNextSibling, 'before');
          } else {
            element.injectSeaoCustom(currentParent);
          }
        }

        // If it's not coming from stock, and going into stock, just destroy it
        else if( element.parent().hasClass('pagelayout_content_stock_sortable') ) {
          element.remove();

          // Signal modification
          pushModification('main');
        }

        // If it's coming from stock, and not going into stock, put back into stock, clone, and insert
        else if( currentParent.hasClass('pagelayout_content_stock_sortable') && !element.parent().hasClass('pagelayout_content_stock_sortable') ) {
          var elClone = element.clone();

          // Make it buildable, add info, and give it a temp id
          elClone.injectSeaoCustom(element, 'after');
          elClone.addClass('pagelayout_content_buildable');
          elClone.addClass('pagelayout_content_cell');
          elClone.removeClass('pagelayout_content_stock_draggable');
          elClone.find('span').css('display', '');
          // @todo
          elClone.attr('id', 'pagelayout_content_new_' + (newContentIndex++));

          // Make it draggable
          ContentSortables.addItems(elClone);

          // Remove tips
          ContentTooltips.detach(elClone);

          // Put original back
          if( currentNextSibling ) {
            element.injectSeaoCustom(currentNextSibling, 'before');
          } else {
            element.injectSeaoCustom(currentParent);
          }

          // Try to expand special blocks
          expandSpecialBlock(elClone);

          // Check for autoEdit
          checkForAutoEdit(elClone);

          // Signal modification
          pushModification('main');
        }

        // It's coming from cms to cms
        else if( !currentParent.hasClass('pagelayout_content_stock_sortable') && !element.parent().hasClass('pagelayout_content_stock_sortable') ) {
          // Signal modification
          pushModification('main');
        }
        
        // Something strange happened
        else {
          alert('error in widget placement');
        }

        currentParent = false;
        currentNextSibling = false;
      }
    });

    // Remove disabled stock items
    ContentSortables.removeItems(scriptJquery('#column_stock li.disabled'));
  });

  /* Lazy confirm box */
  var confirmPageChangeLoss = function() {
    if( currentModifications.length == 0 ) return true; // Don't ask if nothing to lose
    // @todo check if there are any changes that would be lost
    return confirm("<?php echo $this->string()->escapeJavascript($this->translate("Any unsaved changes will be lost. Are you sure you want to leave this page?")); ?>");
  }

  /* Remove widget */
  var removeWidget = function(element) {

    if( !element.hasClass('pagelayout_content_buildable') ) {
      element = element.getParent('.pagelayout_content_buildable');
    }
    element.remove();

    // Signal modification
    pushModification('main');
  }

  /* Switch the active menu item */
   var switchPageMenu = function(event, activator) {

    var element = activator.getParent('li');
    scriptJquery('.pagelayout_layoutbox_menu_generic').each(function(otherElement) {
      var otherWrapper = otherElement.find('.pagelayout_layoutbox_menu_wrapper_generic');
      if( otherElement.get('id') == element.get('id') && !otherElement.hasClass('active') ) {
        otherElement.addClass('active');
        otherWrapper.css('display', 'block');
        var firstInput = otherElement.find('input');
        if( firstInput ) {
          firstInput.focus();
        }
      } else {
        otherElement.removeClass('active');
        otherWrapper.css('display', 'none');
      }
    });
  }

  /* Load a different page */
  var loadPage = function(page_id) {
    if( confirmPageChangeLoss() ) {
      window.location.search = '?page=' + page_id;
      //window.location = window.location.href
    }
  }

  /* Save current page changes */
  var saveChanges = function()
  {
    
    <?php if($this->adminDriven):?>
      Smoothbox.open(layoutAdmin('admin_driven_tip'));
      return false;
    <?php endif;?>
    var data = [];
    scriptJquery('.pagelayout_content_buildable').each(function(element) {
      var parent = element.getParent('.pagelayout_content_buildable');

      var elData = {
        'element' : {},
        'parent' : {},
        'info' : {},
        'params' : {}
      };

      // Get element identity
      elData.element.id = element.get('id');
      if( elData.element.id.indexOf('pagelayout_content_new_') === 0 ) {
        elData.tmp_identity = elData.element.id.replace('pagelayout_content_new_', '');
      } else {
        elData.identity = elData.element.id.replace('pagelayout_content_', '');
      }

      // Get element class
      elData.element.className = element.get('class');

      // Get element type and name
      if( element.hasClass('pagelayout_content_cell') ) {
        var m = element.get('class').match(/pagelayout_content_widget_([^ ]+)/i);
        if( $type(m) && $type(m[1]) ) {
          elData.type = 'widget';
          elData.name = m[1];
        }
      } else if( element.hasClass('pagelayout_content_block') ) {
        var m = element.get('class').match(/pagelayout_content_container_([^ ]+)/i);
        if( $type(m) && $type(m[1]) ) {
          elData.type = 'container';
          elData.name = m[1];
        }
      } else if( element.hasClass('pagelayout_content_column') ) {
        var m = element.get('class').match(/pagelayout_content_container_([^ ]+)/i);
        if( $type(m) && $type(m[1]) ) {
          elData.type = 'container';
          elData.name = m[1];
        }
      } else {
        
      }


      if( parent ) {
        // Get parent identity
        elData.parent.id = parent.get('id');
        if( elData.parent.id.indexOf('pagelayout_content_new_') === 0 ) {
          elData.parent_tmp_identity = elData.parent.id.replace('pagelayout_content_new_', '');
        } else {
          elData.parent_identity = elData.parent.id.replace('pagelayout_content_', '');
        }
      }

      elData.info = element.retrieve('contentInfo');
      elData.params = (element.retrieve('contentParams') || {params:{}}).params;

      // Merge with defaults
      if( $type(contentByName[elData.name]) && $type(contentByName[elData.name].defaultParams) ) {
        elData.params = $merge(contentByName[elData.name].defaultParams, elData.params);
      }
      
      data.push(elData);
    });

    var url = '<?php echo $this->url(array('action' => 'update', 'controller' => 'layout', 'module' => 'sitepage'), 'default', true)?>';
    var request = scriptJquery.ajax({
      'url' : url,
      'dataType' : 'html',
      'data' : {
        'format' : 'html',
        'page' : currentPage,
        'structure' : JSON.stringify(data),
        'layout' : currentLayout
      },
      //responseTree, responseElements, responseHTML, responseJavaScript
      complete : function(responseTree, responseElements, responseHTML, responseJavaScript) {
        $H(responseHTML.newIds).each(function(data, index) {
          var newContentEl = layoutAdmin('pagelayout_content_new_' + index);
          if( !newContentEl ) throw "missing new content el";
          newContentEl.attr('id', 'pagelayout_content_' + data.identity);
          newContentEl.store('contentParams', data);
        });
        eraseModification('main');
        alert('<?php echo $this->string()->escapeJavascript($this->translate("Your changes to this page have been saved.")) ?>');
        //window.location.reload(true);
      }
    });

    request.send();
  }

  /* Open the edit page for a widget */
  var currentEditingElement;
  var openWidgetParamEdit = function(name, element) {
    //event.stop();

    currentEditingElement = scriptJquery('#' + element);
    var content_id;
    if( element.get('id').indexOf('pagelayout_content_new_') !== 0 && element.get('id').indexOf('pagelayout_content_') === 0 ) {
      content_id = element.get('id').replace('pagelayout_content_', '');
    }
    <?php $page_id = '';?>
    <?php if(isset($this->sitepage) && !empty($this->sitepage->page_id)):?>
      <?php $page_id = $this->sitepage->page_id; ?>
    <?php endif;?>
    var url = '<?php echo $this->url(array('action' => 'widget', 'controller' => 'layout', 'module' => 'sitepage', 'page_id'=> $page_id), 'default', true)?>';
    var urlObject = new URI(url);

    var fullParams = element.retrieve('contentParams');
    if( $type(fullParams) && $type(fullParams.params) ) {
      //urlObject.setData(fullParams.params);
    }

    urlObject.setData({'name' : name}, true);

    Smoothbox.open(urlObject.toString());
  }

  var pullWidgetParams = function() {
    if( currentEditingElement ) {
      var fullParams = currentEditingElement.retrieve('contentParams');
      if( $type(fullParams) && $type(fullParams.params) ) {
        return fullParams.params;
      }
    }
    return {};
  }

  var pullWidgetTypeInfo = function() {
    if( currentEditingElement ) {
      var info = currentEditingElement.retrieve('contentInfo');
      if( $type(info) ) {
        return info;
      }
    }
    return {};
  }

  /* Set the params in the widget */
  var setWidgetParams = function(params) {
    if( !currentEditingElement ) return;
    var oldParams = currentEditingElement.retrieve('contentParams') || {};
    oldParams.params = params
    currentEditingElement.store('contentParams', oldParams);
    currentEditingElement = false;

    // Signal modification
    pushModification('main');
  }

  /* Save the page info */
  var saveCurrentPageInfo = function(formElement) {
    <?php if($this->adminDriven):?>
      Smoothbox.open(layoutAdmin('admin_driven_tip'));
      return false;
    <?php endif;?>
    var url = '<?php echo $this->url(array('action' => 'save', 'controller' => 'layout', 'module' => 'sitepage'), 'default', true)?>';
    var request = new Form.Request(formElement, formElement.parent(), {
      requestOptions : {
        url : url
      },
      onComplete: function() {
        eraseModification('info');
      }
    });

    request.send();
  }

  /* Change the layout */
  var changeCurrentLayoutType = function(type) {
    var availableAreas = ['top', 'bottom', 'left', 'middle', 'right'];
    var types = type.split(',');


    // Build negative areas
    var negativeAreas = [];
    availableAreas.each(function(currentAvailableArea) {
      if( !types.contains(currentAvailableArea) ) {
        negativeAreas.push(currentAvailableArea);
      }
    });

    // Build positive areas
    var positiveAreas = [];
    types.each(function(currentType) {
      var el = document.find('.pagelayout_content_container_'+currentType);
      if( !el ) {
        positiveAreas.push(currentType);
      }
    });
    
    // Check to see if any columns containing widgets are going to be destroyed
    var contentLossCount = 0;
    negativeAreas.each(function(currentType) {
      var el = document.find('.pagelayout_content_container_'+currentType);
      if( el && el.getChildren().length > 0 ) {
        contentLossCount++;
      }
    });

    // Notify user of potential data loss
    if( contentLossCount > 0 ) {
      <?php $replace = $this->translate("Changing to this layout will cause %s area(s) containing widgets to be destroyed. Are you sure you want to continue?", "' + contentLossCount + '") ?>
      if( !confirm('<?php echo $this->string()->escapeJavascript($replace) ?>') ) {
        return false;
      }
    }

    // Destroy areas
    negativeAreas.each(function(currentType) {
      var el = document.find('.pagelayout_content_container_'+currentType);
      if( el ) {
        el.remove();
      }
    });

    // Create areas
    var levelOneReference = document.find('.pagelayout_layoutbox table.pagelayout_content_container_main');
    
    // Create level one areas
    $H({'top' : 'before', 'bottom' : 'after'}).each(function(placement, currentType) {
      if( !positiveAreas.contains(currentType) ) return;

      var newTable = scriptJquery.crtEle('table', {
        'id' : 'pagelayout_content_new_' + (newContentIndex++),
        'class' : 'pagelayout_content_block pagelayout_content_buildable pagelayout_content_container_' + currentType
      }).injectSeaoCustom(levelOneReference, placement);

      var newTbody = scriptJquery.crtEle('tbody', {
      }).injectSeaoCustom(newTable);

      var newTr = scriptJquery.crtEle('tr', {
      }).injectSeaoCustom(newTbody);

      // L2
      var newTdContainer = scriptJquery.crtEle('td', {
        'id' : 'pagelayout_content_new_' + (newContentIndex++),
        'class' : 'pagelayout_content_column pagelayout_content_buildable pagelayout_content_container_middle'
      }).injectSeaoCustom(newTr);

      // L3
      var newUlContainer = scriptJquery.crtEle('ul', {
        'class' : 'pagelayout_content_sortable'
      }).injectSeaoCustom(newTdContainer);

      ContentSortables.addLists(newUlContainer);
    });

    // Create level two areas
    var mainParent = document.find('.pagelayout_layoutbox .pagelayout_content_container_main tr');
    $H({'left' : 'top', 'right' : 'bottom'}).each(function(placement, currentType) {
      if( !positiveAreas.contains(currentType) ) return;
      
      // L2
      var newTdContainer = scriptJquery.crtEle('td', {
        'id' : 'pagelayout_content_new_' + (newContentIndex++),
        'class' : 'pagelayout_content_column pagelayout_content_buildable pagelayout_content_container_' + currentType
      }).injectSeaoCustom(mainParent, placement);

      // L3
      var newUlContainer = scriptJquery.crtEle('ul', {
        'class' : 'pagelayout_content_sortable'
      }).injectSeaoCustom(newTdContainer);

      ContentSortables.addLists(newUlContainer);
    });

    // Signal modification
    pushModification('main');
  }

  /* Tab container and other special block handling */
  var expandSpecialBlock = function(element)
  {
    if( element.hasClass('pagelayout_content_widget_core.container-tabs') ) {
      element.addClass('pagelayout_layoutbox_widget_tabbed_wrapper');
      // Empty
      element.empty();
      // Title/edit
      scriptJquery.crtEle('span', {
        'class' : 'pagelayout_layoutbox_widget_tabbed_top',
        'html' : '<?php echo $this->string()->escapeJavascript($this->translate("Tab Container")) ?><span class="open"> | <a href=\'javascript:void(0);\' onclick="openWidgetParamEdit(\'core.container-tabs\', scriptJquery('#' + this).getParent(\'li.pagelayout_content_cell\')); (new Event(event).stop()); return false;"><?php echo $this->string()->escapeJavascript($this->translate("edit")) ?></a></span> <span class="remove"><a href="javascript:void(0)" onclick="removeWidget(scriptJquery('#' + this));">x</a></span>'
      }).injectSeaoCustom(element);
      // Desc
      scriptJquery.crtEle('span', {
        'class' : 'pagelayout_layoutbox_widget_tabbed_overtext',
        'html' : contentByName["core.container-tabs"].childAreaDescription
      }).injectSeaoCustom(element);
      // Edit area
      var tmpDivContainer = scriptJquery.crtEle('div', {
        'class' : 'pagelayout_layoutbox_widget_tabbed'
      }).injectSeaoCustom(element);
      var list = scriptJquery.crtEle('ul', {
        'class' : 'sortablesForceInclude pagelayout_content_sortable pagelayout_layoutbox_widget_tabbed_contents'
      }).injectSeaoCustom(tmpDivContainer);
      
      ContentSortables.addLists(list);
    }
  }

  /* Checks for autoEdit */
  var checkForAutoEdit = function(element) {
    var m = element.get('class').match(/pagelayout_content_widget_([^ ]+)/i);
    if( $type(m) && $type(m[1]) ) {
      //console.log(m[1], contentByName[m[1]]);
      if( $type(contentByName[m[1]].autoEdit) && contentByName[m[1]].autoEdit ) {
        openWidgetParamEdit(m[1], element);
      }
    }
  }

  /* This will hide (or show) the global layout for this page */
  var toggleGlobalLayout = function(element) {
    pushModification('main');

    var headerContainer = scriptJquery('div.pagelayout_layoutbox_header');
    var footerContainer = scriptJquery('div.pagelayout_layoutbox_footer');

    // Hide
    if( currentLayout == 'default' || currentLayout == '' ) {
      headerContainer.addClass('pagelayout_layoutbox_header_hidden');
      footerContainer.addClass('pagelayout_layoutbox_footer_hidden');
      headerContainer.find('a').attr('html', '(<?php echo $this->string()->escapeJavascript($this->translate("show on this page")) ?>)');
      footerContainer.find('a').attr('html', '(<?php echo $this->string()->escapeJavascript($this->translate("show on this page")) ?>)');
      currentLayout = 'default-simple';
    }

    // Show
    else
    {
      headerContainer.removeClass('pagelayout_layoutbox_header_hidden');
      footerContainer.removeClass('pagelayout_layoutbox_footer_hidden');
      headerContainer.find('a').attr('html', '(<?php echo $this->string()->escapeJavascript($this->translate("hide on this page")) ?>)');
      footerContainer.find('a').attr('html', '(<?php echo $this->string()->escapeJavascript($this->translate('hide on this page')) ?>)');
      currentLayout = 'default';
    }
  }

  /* Delete the current page */
  var deleteCurrentPage = function() {
     
    if( !confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this page?")) ?>') ) {
      return false;
    }

    var redirectUrl = '<?php echo $this->url(array()) ?>';
    var url = '<?php echo $this->url(array('action' => 'delete', 'controller' => 'layout', 'module' => 'sitepage'), 'default', true)?>';
    var request = scriptJquery.ajax({
      'url' : url,
      'dataType' : 'json',
      'data' : {
        'format' : 'json',
        'page' : currentPage
      },
      complete : function(responseJSON) {
        window.location.href = redirectUrl;
      }
    });

    request.send();
  }


</script>
<div class="generic_layout_container layout_middle">
<div class="generic_layout_container layout_core_content">
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
<div class="layout_middle">
<h2>
  <?php echo $this->sitepage->__toString(); ?>
  <?php echo $this->translate('&raquo; Edit Layout');?>
</h2>

<?php if(Engine_Api::_()->sitepage()->checkEnableForMobile('sitepage')):?>
	<div class='tabs'>
		<ul class="navigation">
			<li class="active">
				<?php echo $this->htmlLink(array('route'=>'default','module'=>'sitepage','controller'=>'layout','action'=>'layout', 'page_id' => $this->sitepage->page_id), $this->translate('Edit Page Profile Layout'), array())
				?>
			</li>
			
			<li>
				<?php
				echo $this->htmlLink(array('route'=>'default','module'=>'sitepage','controller'=>'mobile-layout','action'=>'layout', 'page_id' => $this->sitepage->page_id), $this->translate('Edit Page Profile Layout for Mobile / Tablet'), array())
				?>
			</li>
		</ul>
	</div><br />
<?php endif;?>

<p>
	<?php echo $this->translate('Use the layout editor given below to configure the content which appears on main profile of your Page. You can drag and drop the colored "blocks" to arrange the content in the way you want them to appear at profile page. Drag blocks from or to the "Available Blocks" area to add or remove them from your page. Use "HTML Block" if you want to drop in raw HTML or other content.'); ?>
	<?php if (Engine_Api::_()->sitepage()->hasPackageEnable()) : ?>
		<?php echo $this->translate('Note: Some blocks won\'t appear if their corresponding apps or features are not available in your page\'s package.'); ?>
	<?php else : ?>
		<?php echo $this->translate('Note: Some blocks won\'t appear if their corresponding apps or features are not available to your member level.'); ?>
	<?php endif; ?>
</p>

<div id='pagelayout_cms_wrapper'>
		
		<?php if($this->adminDriven):?>
			<div class="tip" id="admin_driven_tip"><span><?php echo $this->translate('Below is the default layout which has been set by the site admin for all the pages. If you want to modify anything in this layout or want to add / remove any blocks on your page, then please %1$sClick here%2$s.', "<a href='javascript:void(0);' onclick='OpenSmoothbox();'>", "</a>");?></span></div>
		<?php endif;?>
		<div class="pagelayout_layoutbox_menu">
			<ul>
				<li id="pagelayout_layoutbox_menu_savechanges">
					<a href="javascript:void(0);" onClick="saveChanges()">
						<?php echo $this->translate("Save Changes") ?>
					</a>
				</li>
				<li id="pagelayout_layoutbox_menu_viewpage">
					<?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage->page_id, $this->sitepage->owner_id ,$this->sitepage->getSlug()), $this->translate("View Page"));?>
				</li>
				<li id="pagelayout_layoutbox_menu_backeditpage">
					<?php echo $this->htmlLink(array('route' => 'sitepage_edit', 'page_id' => $this->sitepage->page_id), $this->translate('Back to Page Dashboard'))
					?>
				</li>
			</ul>
		</div>
  <div class="pagelayout_layoutbox_wrapper">
    <div class="pagelayout_layoutbox_sub_menu">
      <h3>
        <?php echo $this->translate('Page Profile Block Placement') ?>
      </h3>
      <ul>
        
        <?php if( $this->pageObject->name !== 'header' && $this->pageObject->name !== 'footer'): ?>
          <li class="pagelayout_layoutbox_menu_generic" id="pagelayout_layoutbox_menu_pageinfo">
          <div class="pagelayout_layoutbox_menu_wrapper_generic pagelayout_layoutbox_menu_editinfo_wrapper" id="pagelayout_layoutbox_menu_editinfo_wrapper">
            <div class="pagelayout_layoutbox_menu_editinfo">
              <span>
                <?php echo $this->pageForm->render($this) ?>
              </span>
              <div class="pagelayout_layoutbox_menu_editinfo_submit">
                <button onclick="saveCurrentPageInfo(layoutAdmin('pagelayout_content_pageinfo')); return false;"><?php echo $this->translate("Save Changes") ?></button> or <a href="javascript:void(0);" onClick="switchPageMenu(new Event(event), scriptJquery('#' + this));"><?php echo $this->translate("cancel") ?></a>
              </div>
            </div>
          </div>
          <a href="javascript:void(0);" onClick="switchPageMenu(new Event(event), scriptJquery('#' + this));"><?php echo $this->translate("Edit Page Info") ?></a>
        </li>
        <?php endif ;?>
      </ul>
    </div>

    <?php // Normal editing ?>
    <?php if( $this->pageObject->name != 'header' && $this->pageObject->name != 'footer' ): ?>

      <div class='pagelayout_layoutbox'>
        <div class='pagelayout_layoutbox_header<?php echo ( empty($this->pageObject->layout) || $this->pageObject->layout == 'default' ? '' : ' pagelayout_layoutbox_header_hidden' ) ?>'>
          <span>
            <?php echo $this->translate("Global Header") ?>
            <span>
              <a href="javascript:void(0);" onclick="toggleGlobalLayout(scriptJquery('#' + this).getParent('div.pagelayout_layoutbox_header'));">
                <?php echo ( empty($this->pageObject->layout) || $this->pageObject->layout == 'default' ? "({$this->translate('hide on this page')})" : "({$this->translate('show on this page')})" ) ?>
              </a>
            </span>
          </span>
        </div>

        <?php // LEVEL 0 - START (SANITY) ?>
        <?php
          ob_start();
          try {
        ?>

          <?php
            // LEVEL 1 - START (TOP, MAIN, BOTTOM)
            foreach( (array) @$this->contentStructure as $structOne ):
              $structOneNE = $structOne;
              unset($structOneNE['elements']);
          ?>
            <table id="pagelayout_content_<?php echo $structOne['identity'] ?>" class="pagelayout_content_block pagelayout_content_buildable pagelayout_content_<?php echo $structOne['type'] . '_' . $structOne['name'] ?>">
              <tbody>
                <tr>
                  <script type="text/javascript">
                    window.on('domready', function() {
                      layoutAdmin("pagelayout_content_<?php echo $structOne['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structOneNE) ?>);
                    });
                  </script>
                  <?php
                    // LEVEL 2 - START (LEFT, MIDDLE, RIGHT)
                    foreach( (array) @$structOne['elements'] as $structTwo ):
                      $structTwoNE = $structTwo;
                      unset($structTwoNE['elements']);
                  ?>
                    <td id="pagelayout_content_<?php echo $structTwo['identity'] ?>" class="pagelayout_content_column pagelayout_content_buildable pagelayout_content_<?php echo $structTwo['type'] . '_' . $structTwo['name'] ?>">
                      <script type="text/javascript">
                        window.on('domready', function() {
                          layoutAdmin("pagelayout_content_<?php echo $structTwo['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structTwoNE) ?>);
                        });
                      </script>
                      <ul class="pagelayout_content_sortable">
                        <?php
                          // LEVEL 3 - START (WIDGETS)
                          foreach( (array) $structTwo['elements'] as $structThree ):
                            $structThreeNE = $structThree;
                            $structThreeInfo = @$this->contentByName[$structThree['name']];
                            unset($structThreeNE['elements']);
                        ?>
                          <script type="text/javascript">
                            window.on('domready', function() {
                              layoutAdmin("pagelayout_content_<?php echo $structThree['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structThreeNE) ?>);
                            });
                          </script>
                          <?php if( empty($structThreeInfo) ): // Missing widget ?>
                            <li id="pagelayout_content_<?php echo $structThree['identity'] ?>" class="disabled pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structThree['type'] . '_' . $structThree['name'] ?><?php if( !empty($structThreeInfo['special']) ) echo ' htmlblock' ?>">
                              <?php
                              if($structThree['name'] == 'seaocore.feed' || $structThree['name'] == 'advancedactivity.home-feeds'){
                                echo $this->translate('activity.feed');
                              } else {
                                echo $this->translate($structThree['name']);
                              }
                              ?>

                                <script type="text/javascript">
                                   hideWidgetIds.push("pagelayout_content_<?php echo $structThree['identity'] ?>");
                                  </script>
                              <span class="open"></span>
                              <span class="remove"><b><?php echo $this->translate("Locked"); ?></b></span>
                            </li>
                          <?php elseif( empty($structThreeInfo['canHaveChildren']) ): ?>
                            <li id="pagelayout_content_<?php echo $structThree['identity'] ?>" class="pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structThree['type'] . '_' . $structThree['name'] ?><?php if( !empty($structThreeInfo['special']) ) echo ' htmlblock' ?>  <?php if(engine_in_array($structThree['name'], $this->hideWidgets)) echo  " disabled" ?> ">
                              <?php echo $this->translate($this->contentByName[$structThree['name']]['title']) ?>
                                <?php if((engine_in_array($structThree['name'], $this->showeditinwidget) && !engine_in_array($structThree['name'], $this->hideWidgets)) &&  ($structThree['name'] != 'core.ad-campaign' &&  $structThree['name'] != 'core.html-block')) :?>
                                <span class="open">
                                | 
                                  <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structThree['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;">
                                     <?php echo $this->translate('edit') ?>
                                  </a>
                                </span>
                              <?php elseif(empty($structThree['widget_admin'])):?>
                                <span class="open">
                                  | 
                                  <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structThree['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;">
                                     <?php echo $this->translate('edit') ?>
                                  </a>
                                </span>
                              <?php endif;?>
                              <?php if(!engine_in_array($structThree['name'], $this->hideWidgets)):?>
                              	<span class="remove"><a href='javascript:void(0)' onclick="removeWidget(scriptJquery('#' + this));">x</a></span>
                              <?php else: ?>
                               <span class="remove"><b><?php echo $this->translate("Locked"); ?></b></span>
                                <script type="text/javascript">
                                   hideWidgetIds.push("pagelayout_content_<?php echo $structThree['identity'] ?>"); 
                                  </script>
                               <?php endif;?>
                            </li>
                          <?php else: ?>
                            <!-- tabbed widgets -->
                            <li id="pagelayout_content_<?php echo $structThree['identity'] ?>" class="pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_layoutbox_widget_tabbed_wrapper pagelayout_content_<?php echo $structThree['type'] . '_' . $structThree['name'] ?>">
                              <span class="pagelayout_layoutbox_widget_tabbed_top">
                                <?php echo $this->translate('Tab Container') ?>
                                <span class="open">
                                  <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structThree['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;">
                                    <?php echo $this->translate('edit') ?>
                                  </a>
                                </span>
                              </span>
                              <span class="pagelayout_layoutbox_widget_tabbed_overtext">
                                <?php echo $this->translate($structThreeInfo['childAreaDescription']) ?>
                              </span>
                              <div class="pagelayout_layoutbox_widget_tabbed">
                                <ul class="sortablesForceInclude pagelayout_content_sortable pagelayout_layoutbox_widget_tabbed_contents">
                                  <?php
                                    // LEVEL 4 - START (WIDGETS)
                                    foreach( (array) $structThree['elements'] as $structFour ):
                                      $structFourNE = $structFour;
                                      $structFourInfo = @$this->contentByName[$structFour['name']];
                                      unset($structFourNE['elements']);
                                  ?>
                                    <script type="text/javascript">
                                      window.on('domready', function() {
                                        layoutAdmin("pagelayout_content_<?php echo $structFour['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structFourNE) ?>);
                                      });
                                    </script>
                                    <?php if( empty($structFourInfo) ): ?>
                                      <li id="pagelayout_content_<?php echo $structFour['identity'] ?>" class="disabled pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structFour['type'] . '_' . $structFour['name'] ?>">
                                        <?php
                                         if($structThree['name'] == 'seaocore.feed' || $structThree['name'] == 'advancedactivity.home-feeds'){
                                           $structFour['name'] = 'activity.feed';
                                           echo $this->translate( $structFour['name']);
                                         } else {
                                           echo $this->translate( $structFour['name']);
                                         }
                                         ?>
                                        <span></span>
                                      <script type="text/javascript">
                                         hideWidgetIds.push("pagelayout_content_<?php echo $structFour['identity'] ?>");
                                        </script>
                                         <span class="remove"><b><?php echo $this->translate("Locked"); ?></b></span>
                                      </li>
                                    <?php else: ?>
                                      <li id="pagelayout_content_<?php echo $structFour['identity'] ?>" class="pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structFour['type'] . '_' . $structFour['name'] ?> <?php if(engine_in_array($structFour['name'], $this->hideWidgets)) echo  " disabled" ?>">
                                        <?php echo $this->translate($this->contentByName[$structFour['name']]['title']) ?>
                                        <?php if(!engine_in_array($structFour['name'], $this->hideWidgets)):?>
                                        <?php if(!empty($structFour['widget_admin']) && ($structFour['name'] != 'core.html-block' && $structFour['name'] != 'core.ad-campaign')):?>
                                        <span class="open"> | <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structFour['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;"><?php echo $this->translate('edit') ?></a></span>                                        
                                        <?php elseif(empty($structFour['widget_admin'])):?>
                                          <span class="open"> | <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structFour['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;"><?php echo $this->translate('edit') ?></a></span>
                                        <?php endif;?>
                                        <span class="remove"><a href='javascript:void(0)' onclick="removeWidget(scriptJquery('#' + this));">x</a></span>
                                         <?php else: ?>
                                         <span class="remove"><b><?php echo $this->translate("Locked"); ?></b></span>
                                              <script type="text/javascript">
                                                 hideWidgetIds.push("pagelayout_content_<?php echo $structFour['identity'] ?>");
                                                </script>
                                        <?php endif; ?>
                                      </li>
                                    <?php endif; ?>
                                  <?php
                                    endforeach;
                                    // LEVEL 4 - END
                                  ?>
                                </ul>
                              </div>
                            </li>
                            <!-- end tabbed widgets -->
                          <?php endif; ?>

                        <?php
                          endforeach;
                          // LEVEL 3 - END
                        ?>

                      </ul>
                    </td>
                  <?php
                    endforeach;
                    // LEVEL 2 - END
                  ?>

                </tr>
              </tbody>
            </table>
          <?php
            endforeach;
            // LEVEL 1 - END
          ?>

        <?php // LEVEL 0 - END (SANITY) ?>
        <?php
            ob_end_flush();
          } catch( Exception $e ) {
            ob_end_clean();
            echo "An error has occurred.";
          }
        ?>

        <div class='pagelayout_layoutbox_footer<?php echo ( empty($this->pageObject->layout) || $this->pageObject->layout == 'default' ? '' : ' pagelayout_layoutbox_footer_hidden' ) ?>'>
          <span>
            <?php echo $this->translate('Global Footer') ?>
            <span>
              <a href="javascript:void(0);" onclick="toggleGlobalLayout(scriptJquery('#' + this).getParent('div.pagelayout_layoutbox_footer'));">
                <?php echo ( empty($this->pageObject->layout) || $this->pageObject->layout == 'default' ? "({$this->translate('hide on this page')})" : "({$this->translate('show on this page')})" ) ?>
              </a>
            </span>
          </span>
        </div>
      </div>

    <?php // Header/Footer editing ?>
    <?php else: ?>

      <div class='pagelayout_layoutbox'>
        <?php if( $this->pageObject->name == 'footer' ): ?>
          <div class='pagelayout_layoutbox_header'>
            <span>Global Header</span>
          </div>
        <?php else: ?>
          <?php
            // LEVEL 1 - START (TOP, MAIN, BOTTOM)
            foreach( (array) @$this->contentStructure as $structOne ):
              $structOneNE = $structOne;
              unset($structOneNE['elements']);
          ?>
            <table id="pagelayout_content_<?php echo $structOne['identity'] ?>" class="pagelayout_content_block pagelayout_content_block_headerfooter pagelayout_content_buildable pagelayout_content_<?php echo $structOne['type'] . '_' . $structOne['name'] ?>">
              <tbody>
                <tr>
                  <td class="pagelayout_content_column_headerfooter">
                    <span class="pagelayout_layoutbox_note">
                      Drop things here to add them to the global header.
                    </span>
                    <script type="text/javascript">
                      window.on('domready', function() {
                        layoutAdmin("pagelayout_content_<?php echo $structOne['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structOneNE) ?>);
                      });
                    </script>
                    <ul class="pagelayout_content_sortable">
                      <?php
                        // LEVEL 3 - START (WIDGETS)
                        foreach( (array) $structOne['elements'] as $structThree ):
                          $structThreeNE = $structThree;
                          $structThreeInfo = $this->contentByName[$structThree['name']];
                          unset($structThreeNE['elements']);
                      ?>
                        <script type="text/javascript">
                          window.on('domready', function() {
                            layoutAdmin("pagelayout_content_<?php echo $structThree['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structThreeNE) ?>);
                          });
                        </script>
                        <li id="pagelayout_content_<?php echo $structThree['identity'] ?>" class="pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structThree['type'] . '_' . $structThree['name'] ?><?php if( !empty($structThreeInfo['special']) ) echo ' htmlblock' ?>">
                          <?php echo $this->translate($this->contentByName[$structThree['name']]['title']) ?>
                          <span class="open"> | <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structThree['name'] ?>', scriptJquery('#' + this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;">edit</a></span>
                          <span class="remove"><a href='javascript:void(0)' onclick="removeWidget(scriptJquery('#' + this));">x</a></span>
                        </li>
                      <?php endforeach; ?>
                    </ul>
                  </td>
                </tr>
              </tbody>
            </table>
          <?php
            endforeach;
            // LEVEL 1 - END
          ?>
        <?php endif; ?>

        <div class='pagelayout_layoutbox_center_placeholder'>
          <span><?php echo $this->translate("Main Content Area") ?></span>
        </div>

        <?php if( $this->pageObject->name == 'header' ): ?>
        <div class='pagelayout_layoutbox_footer'>
          <span><?php echo $this->translate("Global Footer") ?></span>
        </div>
        <?php else: ?>
          <?php
            // LEVEL 1 - START (TOP, MAIN, BOTTOM)
            foreach( (array) @$this->contentStructure as $structOne ):
              $structOneNE = $structOne;
              unset($structOneNE['elements']);
          ?>
            <table id="pagelayout_content_<?php echo $structOne['identity'] ?>" class="pagelayout_content_block pagelayout_content_block_headerfooter pagelayout_content_buildable pagelayout_content_<?php echo $structOne['type'] . '_' . $structOne['name'] ?>">
              <tbody>
                <tr>
                  <td class="pagelayout_content_column_headerfooter">
                    <span class="pagelayout_layoutbox_note">
                      <?php echo $this->translate("Drop things here to add them to the global footer.") ?>
                    </span>
                    <script type="text/javascript">
                      window.on('domready', function() {
                        layoutAdmin("pagelayout_content_<?php echo $structOne['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structOneNE) ?>);
                      });
                    </script>
                    <ul class="pagelayout_content_sortable">
                      <?php
                        // LEVEL 3 - START (WIDGETS)
                        foreach( (array) $structOne['elements'] as $structThree ):
                          $structThreeNE = $structThree;
                          $structThreeInfo = $this->contentByName[$structThree['name']];
                          unset($structThreeNE['elements']);
                      ?>
                        <script type="text/javascript">
                          window.on('domready', function() {
                           layoutAdmin("pagelayout_content_<?php echo $structThree['identity'] ?>").store('contentParams', <?php echo Zend_Json::encode($structThreeNE) ?>);
                          });
                        </script>
                        <li id="pagelayout_content_<?php echo $structThree['identity'] ?>" class="pagelayout_content_cell pagelayout_content_buildable pagelayout_content_draggable pagelayout_content_<?php echo $structThree['type'] . '_' . $structThree['name'] ?><?php if( !empty($structThreeInfo['special']) ) echo ' htmlblock' ?>">
                          <?php echo $this->translate($this->contentByName[$structThree['name']]['title']) ?>
                          <span class="open"> | <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $structThree['name'] ?>', layoutAdmin(this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;"><?php echo $this->translate("edit") ?></a></span>
                          <span class="remove"><a href='javascript:void(0)' onclick="removeWidget(layoutAdmin(this));">x</a></span>
                        </li>
                      <?php endforeach; ?>
                    </ul>
                  </td>
                </tr>
              </tbody>
            </table>
          <?php
            endforeach;
            // LEVEL 1 - END
          ?>
        <?php endif; ?>
      </div>

    <?php endif; ?>

    <!--<div class="pagelayout_layoutbox_footnotes">
      <?php //echo $this->translate("Note: Some blocks won't appear if you're not signed-in or if they don't belong on this page."); ?>
    </div>-->
  </div>


  <div class="pagelayout_layoutbox_pool_wrapper">
    <h3><?php echo $this->translate("Available Blocks") ?></h3>
    <div class='pagelayout_layoutbox_pool'>
      <div id='stock_div'></div>
      <ul id='column_stock'>
      	<?php if(isset($this->contentAreas['Uncategorized']))?>
        <?php unset($this->contentAreas['Uncategorized']);?>
        <?php foreach( $this->contentAreas as $category => $categoryAreas ): ?>
          <li>
              <div class="pagelayout_layoutbox_pool_category_wrapper" onclick="layoutAdmin(this); layoutAdmin(this).find('.pagelayout_layoutbox_pool_category_show').toggle(); layoutAdmin(this).find('.pagelayout_layoutbox_pool_category_hide').toggle(); this.getParent('li').find('ul').style.display = ( this.getParent('li').find('ul').style.display == 'none' ? '' : 'none' );">
              <div class="pagelayout_layoutbox_pool_category">
                <div class="pagelayout_layoutbox_pool_category_hide">
                  &nbsp;
                </div>
                <div class="pagelayout_layoutbox_pool_category_show">
                  &nbsp;
                </div>
                <div class="pagelayout_layoutbox_pool_category_label">
                  <?php echo $this->translate($category) ?>
                </div>
              </div>
            </div>
            <ul class='pagelayout_content_sortable pagelayout_content_stock_sortable'>
            <?php $pagelayout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.layout.setting', 1); ?>
              <?php foreach( $categoryAreas as $info ):
               if($info['name']=='core.container-tabs')
                 continue;
               if($info['name']=='activity.feed')
                 continue;
               if($info['name']=='sitepage.widgetlinks-sitepage' && $pagelayout)
                 continue;
                $class = 'pagelayout_content_widget_' . $info['name'];
                $class .= ' pagelayout_content_draggable pagelayout_content_stock_draggable';
                $onmousedown = false;
                if( !empty($info['disabled']) ) {
                  $class .= ' disabled';
                  if( !empty($info['requireItemType']) ) {
                    $onmousedown = 'alert(\'Disabled due to missing item type(s): '.join(', ', (array)$info['requireItemType']) . '\'); return false;';
                  } else {
                    $onmousedown = 'alert(\'Disabled due to missing dependency.\'); return false;';
                  }
                }
                if( !empty($info['special']) ) {
                  $class .= ' htmlblock special';
                }
                if( !empty($info['pagelayoutCssClass']) ) {
                  $class .= ' ' . $info['pagelayoutCssClass'];
                }

                ?>
                <?php //if( empty($info['canHaveChildren']) ): ?>
                <?php if(!engine_in_array($info['name'], $this->hideWidgets)):?>
                  <li class="<?php echo $class ?>" title="<?php echo $this->escape($info['description']) ?>"<?php if( $onmousedown ): ?> onmousedown="<?php echo $onmousedown ?>"<?php endif; ?>>
                    
                      <?php echo $this->translate($info['title']) ?>
                    
                    <span class="open"> | <a href='javascript:void(0);' onclick="openWidgetParamEdit('<?php echo $info['name'] ?>', layoutAdmin(this).getParent('li.pagelayout_content_cell')); (new Event(event).stop()); return false;"><?php echo $this->translate("edit") ?></a></span>
                    <span class="remove"><a href='javascript:void(0);' onclick="removeWidget(layoutAdmin(this));">x</a></span>
                  </li>                  
                  <?php endif;?>  
                <?php /* //else: ?>
                  <li class="pagelayout_layoutbox_widget_tabbed_wrapper">
                    <span class="pagelayout_layoutbox_widget_tabbed_top">
                      Tabbed Blocks <a href="#">(edit)</a>
                    </span>
                    <div class="pagelayout_layoutbox_widget_tabbed">
                      <ul class="pagelayout_layoutbox_widget_tabbed_contents">
                        <?php echo $structThreeInfo['childAreaDescription'] ?>
                      </ul>
                    </div>
                  </li>
                <?php //endif; */ ?>
              <?php endforeach; ?>
            </ul>
          </li>
        <?php endforeach; ?>
      </ul>
    </div>
  </div>
  <div class="sitepagelayoutnote">
  	<?php echo $this->translate("Note: Some blocks won't appear if you're not signed-in or if they don't belong on this page."); ?>
  </div>
</div>
 </div>  
</div>
    </div>
<script type="text/javascript">
<?php $url = $this->url(array('action' => 'set-user-driven-layout', 'controller' => 'layout', 'module' => 'sitepage', 'page_id' => $this->sitepage->page_id), 'default', true)?>
function OpenSmoothbox(url) {
  Smoothbox.close();
  Smoothbox.open('<?php echo $url;?>');
}

</script>

<style type="text/css">
div.pagelayout_layoutbox_menu li#pagelayout_layoutbox_menu_openpage.active > a span.more
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/more_active.png);
  border-color: transparent;
}
#pagelayout_layoutbox_menu_pageinfo > a
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/editinfo.png);
}
#pagelayout_layoutbox_menu_savechanges > a
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/savechanges.png);
}
#pagelayout_layoutbox_menu_editcolumns > a
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/editcolumns.png);
}
#pagelayout_layoutbox_menu_deletepage > a
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/deletepage.png);
}
div.pagelayout_layoutbox_header,
div.pagelayout_layoutbox_footer{ background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/placeholder.png);}
ul.pagelayout_content_sortable li.pagelayout_content_draggable,
ul.pagelayout_content_sortable li.special{ background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/static.png);}
ul.pagelayout_content_sortable li.special{ border: 1px solid #dccca0;background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/dynamic.png);}
ul.pagelayout_content_sortable li.disabled{border: 1px solid #dcdcdc;background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/disabled.png);}
div.pagelayout_layoutbox_pool_category_hide
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/blocks_hide.png);
}
div.pagelayout_layoutbox_pool_category_show
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/blocks_show.png);
}
div.pagelayout_layoutbox_center_placeholder
{
  background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/placeholder.png);
}
div.pagelayout_layoutbox li.pagelayout_layoutbox_widget_tabbed_wrapper
{
 background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/dynamic.png);
}
#pagelayout_layoutbox_menu_savechanges > a {
	background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/savechanges.png);
}
#pagelayout_layoutbox_menu_viewpage > a{
 background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/viewpage.png);
}
#pagelayout_layoutbox_menu_pageinfo > a{
 background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/editpage.png);
}
#pagelayout_layoutbox_menu_backeditpage > a{
 background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/dashboard.png);
}
#pagelayout_layoutbox_menu_editcolumns > a{
 background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/layout/editcolumns.png);
}
</style>
