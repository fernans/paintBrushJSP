package  {
	import flash.events.Event;
	import flash.display.MovieClip;
	import flash.geom.Matrix;
	import flash.display.Bitmap;
	import flash.utils.ByteArray;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	public class Gota {

		public var canvas:Bitmap;
		public var long:Number=0;
		public var longMax:Number=100;
		public var vel:Number=10;
		public var size:Number=1;
		public var brush:MovieClip=null;
		public var x:Number=0;
		public var y:Number=0;
		public var t:Timer;
		
		public function Gota(_canvas:Bitmap,X:Number,Y:Number,currentBrush:MovieClip,_size:Number=1,_vel:Number=1,largo:Number=100) {
			// constructor code
			if (_vel<=0) _vel=1;
			if (largo<=0) largo=1;
			canvas=_canvas;
			longMax=largo;
			size=_size;
			brush=(clone(currentBrush));
			x=X;
			y=Y;
			vel=_vel*1000;	//de seg. a miliseg.
			t=new Timer(vel/longMax);
			t.addEventListener(TimerEvent.TIMER, frame);
			t.start();
		}
		
		public function frame(e:Event) {
			var mat:Matrix = new Matrix();
			mat.scale(size,size);
			mat.translate(x,y);
			canvas.bitmapData.draw(brush,mat);
			y++;
			
			long++;
			if (long>=longMax) kill();

			t.delay=t.delay+1;
		}
		
		public function kill() {
			t.stop();
			t.removeEventListener(TimerEvent.TIMER, frame);
		}
		
		private function clone(obj:MovieClip):MovieClip {
			var t:MovieClip=new MovieClip();
			var b:Bitmap=new Bitmap((obj.getChildAt(0) as Bitmap).bitmapData.clone());
			b.x-=(b.width/2);
			b.y-=(b.height/2);
			t.addChild(b);
			return t;
		} 

	}
	
}
