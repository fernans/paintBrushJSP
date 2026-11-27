package  {
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	import flash.events.Event;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.display.Bitmap;
	
	public class botonPincel extends boton {
		
		public var pincelNumber:Number=0;
		//public var loader:Loader;
		public var esGoma:Boolean=false;
		public var spacing:Number=0.1;
		public var size:Number=1;
		
		public function botonPincel() {
			// constructor code
			loader = new Loader();
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE, redraw);
			this.addChild(loader); 
			setAction(MouseEvent.MOUSE_OVER, pulsar);
		}
		
		public function pulsar(e:Event) {
			var p:PaintBrush = (parent.parent as PaintBrush);
			p.pincelTick.x=this.x;
			p.pincelTick.y=this.y;
			p.loadBrush(pincelNumber,esGoma, spacing, size);
		}
		
		public function setBrush(n:Number, url:String) {
			pincelNumber=n;
			loader.load(new URLRequest(url));
		}
		
		public function setGoma(s:Boolean) {
			esGoma=s;
		}
		
		public override function redraw(e:Event) {
			(loader.content as Bitmap).smoothing=true;
			loader.x=-loader.width/2;
			loader.y=-loader.height/2;
		}
	}
	
}
