package  {
	
	import flash.display.MovieClip;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.geom.ColorTransform;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.display.BitmapData;
	import flash.display.Bitmap;
	import flash.geom.Rectangle;
	
	public class botonColor extends boton {
		
		public var color:ColorTransform=new ColorTransform(1,0,0);
		public var tintar:Boolean=true;
		//public var loader:Loader;
		
		public function botonColor() {
			// constructor code
			loader = new Loader();
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE, redraw);
			this.addChild(loader);
			setAction(MouseEvent.MOUSE_OVER, pulsar);
		}
		
		public function setColor(r:Number, g:Number, b:Number, url:String, tint:Boolean=true) {
			color=new ColorTransform(r,g,b);
			tintar=tint;
			loader.load(new URLRequest(url));
		}
		
		public function pulsar(e:Event) {
			var p:PaintBrush = (parent.parent as PaintBrush);
			p.setColor(color);
			p.colorTick.x=this.x;
			p.colorTick.y=this.y;
		}
		
		public override function redraw(e:Event) {
			loader.x=-loader.width/2;
			loader.y=-loader.height/2;
			if (tintar) {
				var myBitmap:Bitmap=(loader.getChildAt(0) as Bitmap);
		    	var trect:Rectangle = new Rectangle(0,0,myBitmap.width,myBitmap.height);
		    	myBitmap.bitmapData.colorTransform(trect,color);
				myBitmap.smoothing=true;
			}
		}
		
	}
	
}
