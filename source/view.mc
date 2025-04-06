using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.System;
using Toybox.Lang;
using Toybox.Time.Gregorian;
using Toybox.Timer;
using Toybox.Math;

class View extends WatchUi.View
{
	var train;
	var backdrop;
	var revision;
	var rbbslogo;
	var count = 0;
	var badMs = 0;
	/*
	  +4--------+7
	 /|        /|
	+0--------+3|
	| |       | |
	|5+-------|-+6
	|/        |/
	+1--------+2
	*/
	var points = [
		-10.0, 10.0, 10.0,
		-10.0, 10.0, -10.0,
		10.0, 10.0, -10.0,
		10.0, 10.0, 10.0,
		-10.0, -10.0, 10.0,
		-10.0, -10.0, -10.0,
		10.0, -10.0, -10.0,
		10.0, -10.0, 10.0
	];
	var campos = [0.0, -100.0, 0.0];
	var target = [0.0, 0.0, 0.0, 	0.0, 0.0, 0.0,	0.0, 0.0, 0.0,	0.0, 0.0, 0.0];
	var tmpquat = [0.0, 0.0, 0.0, 0.0];

	function initialize()
	{
		View.initialize();
		train = new Rez.Drawables.train();
		backdrop = new Rez.Drawables.backdrop();
		revision = new WatchUi.Bitmap({:rezId=>Rez.Drawables.revision,:locX=>10,:locY=>30});
		rbbslogo = new WatchUi.Bitmap({:rezId=>Rez.Drawables.rbbslogo,:locX=>0,:locY=>0});
	}

	function timerTick() as Void
	{
		badMs += 50;
		WatchUi.requestUpdate();
	}

	// Load your resources here
	function onLayout(dc)
	{
		//WatchUi.animate(revision, :locX, WatchUi.ANIM_TYPE_LINEAR, 10, dc.getWidth() + 50, 10, null);
		new Timer.Timer().start(method(:timerTick), 50, true);
	}

	function onShow()
	{
	}

	// Update the view
	function onUpdate(dc)
	{
		count++;
		dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
		dc.fillRectangle(0, 0, dc.getWidth(), dc.getHeight());
	/*
		backdrop.draw(dc);
		train.draw(dc);
		revision.draw(dc);
		rbbslogo.draw(dc);
		dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_BLACK);
		dc.fillRectangle(dc.getWidth() / 2 + Math.cos(count) * 10, dc.getHeight() / 4 + Math.sin(count) * 10, 10, 10);
		dc.drawText(dc.getWidth() / 2, dc.getHeight() / 2, Graphics.FONT_LARGE, "Hello World" + count, Graphics.TEXT_JUSTIFY_CENTER);
		*/
		rbbslogo.draw(dc);
		revision.draw(dc);

/*
		project(points, 0, target, 0);
		project(points, 3, target, 3);
		project(points, 6, target, 6);
		project(points, 9, target, 9);
		dc.fillCircle(target[0], target[1], 3.0);
		dc.fillCircle(target[3], target[4], 3.0);
		dc.fillCircle(target[6], target[7], 3.0);

		project(points, 12, target, 0);
		project(points, 15, target, 3);
		project(points, 18, target, 6);
		project(points, 21, target, 9);
		dc.fillCircle(target[0], target[1], 3.0);
		dc.fillCircle(target[3], target[4], 3.0);
		dc.fillCircle(target[6], target[7], 3.0);
		dc.fillCircle(target[9], target[10], 3.0);
		dc.fillCircle(target[9], target[10], 3.0);
*/

		var newpoints = points.slice(null, null);
		quat(0.0, Math.toRadians(badMs/30.0), Math.toRadians(badMs/10.0), tmpquat);
		turnbatch(newpoints, 0, 8, tmpquat);
		drawrect(dc, newpoints, 0, 3, 2, 1);
		drawrect(dc, newpoints, 3, 7, 6, 2);
		drawrect(dc, newpoints, 7, 4, 5, 6);
		drawrect(dc, newpoints, 4, 0, 1, 5);
		drawrect(dc, newpoints, 1, 2, 6, 5);
		drawrect(dc, newpoints, 4, 7, 3, 0);

		//dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_BLACK);
		//dc.fillPolygon([[10, 10], [50, 50], [100, 200], [25, 180]]);

		dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_BLACK);
		for (var i = 0; i <= 21; i += 3) {
			copyturn(points, i, target, 0, badMs / 10.0, badMs / 30.0);
			project(target, 0, target, 0);
			dc.fillCircle(target[0], target[1], 3.0);
		}
	}

	function drawrect(dc, points as Lang.Array<Lang.Float>, a, b, c, d)
	{
		var ax = points[a*3];
		var ay = points[a*3+1];
		var az = points[a*3+2];
		var bmax = points[b*3] - ax;
		var bmay = points[b*3+1] - ay;
		var bmaz = points[b*3+2] - az;
		var cmax = points[c*3] - ax;
		var cmay = points[c*3+1] - ay;
		var cmaz = points[c*3+2] - az;
		var normx = bmay * cmaz - bmaz * cmay;
		var normy = bmaz * cmax - bmax * cmaz;
		var normz = bmax * cmay - bmay * cmax;
		var normd = Math.sqrt(normx * normx + normy * normy + normz * normz);
		normx /= normd;
		normy /= normd;
		normz /= normd;
		var rayvecx = ax - campos[0];
		var rayvecy = ay - campos[1];
		var rayvecz = az - campos[2];
		var rayvecd = Math.sqrt(rayvecx * rayvecx + rayvecy * rayvecy + rayvecz * rayvecz);
		rayvecx /= rayvecd;
		rayvecy /= rayvecd;
		rayvecz /= rayvecd;
		var dot = normx * rayvecx + normy * rayvecy + normz * rayvecz;
		dot = -dot;
		if (dot > 0.0) {
			project(points, a*3, target, 0);
			project(points, b*3, target, 3);
			project(points, c*3, target, 6);
			project(points, d*3, target, 9);
			if (target[2] > 1.0 && target[5] > 1.0 && target[8] > 1.0 && target[11] > 1.0) {
				var col = dot;
				if (col > 1.0) {
					col = 1.0;
				}
				dc.setColor((0.3 + 0.7 * col) * 0xFF0000, Graphics.COLOR_BLACK);
				dc.fillPolygon([[target[0], target[1]], [target[3], target[4]], [target[6], target[7]], [target[9], target[10]]]);
			}
		}
	}

	function project(points, a, out, at)
	{
		/*
		var x = 49.999996 + points[a+1] * .5 + points[a] * .714074;
		var y = 176.946487 + points[a+2] * -1.269465 + points[a+1] * .5;
		var z = 100.0 + points[a+1];
		*/
/*
0.7140740156 0.000000002 0.000000004 0.0
0.4999999702 0.5 1.0 0.0
0.0 -1.26946485 0.0 0.0
49.99999619 50.0 100.0 0.0
*/
		var x = 0.4999999702 * points[a+1] + 0.7140740156 * points[a] + 49.99999619;
		var y = -1.26946485 * points[a+2] + 0.5 * points[a+1] + 50.0;
		var z = points[a+1] + 100.0;
		if (z < 0.1) {
			out[at+2] = -1.0;
		} else {
			var f = 1.0 / z;
			out[at+0] = x * f * 240.0; //640.0;
			out[at+1] = y * f * 168.0 + 36.0; //448.0;
			out[at+2] = z;
		}
	}

	function turnbatch(points, at, num, quat)
	{
		var n1 = tmpquat[0] * 2.0;
		var n2 = tmpquat[1] * 2.0;
		var n3 = tmpquat[2] * 2.0;
		var n4 = tmpquat[0] * n1;
		var n5 = tmpquat[1] * n2;
		var n6 = tmpquat[2] * n3;
		var n7 = tmpquat[0] * n2;
		var n8 = tmpquat[0] * n3;
		var n9 = tmpquat[1] * n3;
		var n10 = tmpquat[3] * n1;
		var n11 = tmpquat[3] * n2;
		var n12 = tmpquat[3] * n3;
		num *= 3;
		for (var a = at; a < at + num; a += 3) {
			var x = (1.0 - (n5 + n6)) * points[a] + (n7 - n12) * points[a+1] + (n8 + n11) * points[a+2];
			var y = (n7 + n12) * points[a] + (1.0 - (n4 + n6)) * points[a+1] + (n9 - n10) * points[a+2];
			var z = (n8 - n11) * points[a] + (n9 + n10) * points[a+1] + (1.0 - (n4 + n5)) * points[a+2];
			points[a] = x;
			points[a+1] = y;
			points[a+2] = z;
		}
	}

	function copyturn(points, a, out, at, xang, yang)
	{
		//rot(p - mid, quat(0f, rad(yang), rad(xang))) + mid;
		quat(0.0, Math.toRadians(yang), Math.toRadians(xang), tmpquat);

		var n1 = tmpquat[0] * 2.0;
		var n2 = tmpquat[1] * 2.0;
		var n3 = tmpquat[2] * 2.0;
		var n4 = tmpquat[0] * n1;
		var n5 = tmpquat[1] * n2;
		var n6 = tmpquat[2] * n3;
		var n7 = tmpquat[0] * n2;
		var n8 = tmpquat[0] * n3;
		var n9 = tmpquat[1] * n3;
		var n10 = tmpquat[3] * n1;
		var n11 = tmpquat[3] * n2;
		var n12 = tmpquat[3] * n3;
		out[at] = (1.0 - (n5 + n6)) * points[a] + (n7 - n12) * points[a+1] + (n8 + n11) * points[a+2];
		out[at+1] = (n7 + n12) * points[a] + (1.0 - (n4 + n6)) * points[a+1] + (n9 - n10) * points[a+2];
		out[at+2] = (n8 - n11) * points[a] + (n9 + n10) * points[a+1] + (1.0 - (n4 + n5)) * points[a+2];
	}

	function quat(pitch, roll, yaw, out)
	{
		var cy = Math.cos(yaw * .5);
		var sy = Math.sin(yaw * .5);
		var cr = Math.cos(roll * .5);
		var sr = Math.sin(roll * .5);
		var cp = Math.cos(pitch * .5);
		var sp = Math.sin(pitch * .5);

		out[3] = cy * cr * cp + sy * sr * sp; // w
		out[0] = cy * sr * cp - sy * cr * sp; // x
		out[1] = cy * cr * sp + sy * sr * cp; // y
		out[2] = sy * cr * cp - cy * sr * sp; // z
	}
}
