/* $Id: reset_row_height.js 9572 2018-01-05 23:41:06Z john $ */

en4.core.runonce.add(function () {
  scriptJquery('#signup').find('.compareField').each(function(i, element) {
    scriptJquery(element).attr('class').split(' ').forEach(function(className) {
      className = className.trim();
      if( className.match(/^details_row_[0-9]+$/) ) {
        var MaxHeight = 0;
        Array.from(document.getElementsByClassName(className)).forEach(function(el) {
          if(MaxHeight < el.offsetHeight)
            MaxHeight = el.offsetHeight;
        });

        if( MaxHeight > 50 ) {
          MaxHeight = MaxHeight- 45;
        } else {
          MaxHeight= MaxHeight;
        }

        scriptJquery('.'+className).css('min-height',MaxHeight+'px');
      }
    });
  });
});

