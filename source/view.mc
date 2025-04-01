using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.System;
using Toybox.Lang;
using Toybox.Time.Gregorian;

class View extends WatchUi.View
{
	var train;
	var backdrop;
	var revision;
	var rbbslogo;

	function initialize()
	{
		View.initialize();
		train = new Rez.Drawables.train();
		backdrop = new Rez.Drawables.backdrop();
		revision = new WatchUi.Bitmap({:rezId=>Rez.Drawables.revision,:locX=>10,:locY=>30});
		rbbslogo = new WatchUi.Bitmap({:rezId=>Rez.Drawables.rbbslogo,:locX=>0,:locY=>0});
	}

	// Load your resources here
	function onLayout(dc)
	{
		WatchUi.animate(revision, :locX, WatchUi.ANIM_TYPE_LINEAR, 10, dc.getWidth() + 50, 10, null);
	}

	function onShow()
	{
	}

	// Update the view
	function onUpdate(dc)
	{
		dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
		dc.fillRectangle(0, 0, dc.getWidth(), dc.getHeight());
		backdrop.draw(dc);
		train.draw(dc);
		revision.draw(dc);
		rbbslogo.draw(dc);
		dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_BLACK);
		dc.drawText(dc.getWidth() / 2, dc.getHeight() / 2, Graphics.FONT_LARGE, "Hello World", Graphics.TEXT_JUSTIFY_CENTER);
	}
}
