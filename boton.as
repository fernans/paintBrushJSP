package  {
	
	import flash.display.MovieClip;
	import flash.display.Loader;
	import flash.events.Event;
	import flash.net.URLRequest;
	import flash.display.Bitmap;
	import flash.events.MouseEvent;
	
	public class boton extends MovieClip {
		
		public var loader:Loader;
		public var accion:Function;
		
		public function boton() {
			// constructor code
			loader=new Loader();
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE, redraw);
			this.addChild(loader);
			this.addEventListener(MouseEvent.MOUSE_UP, stopDrawing );
		}
		public function stopDrawing(e:Event) {
			var p:PaintBrush=(parent.parent as PaintBrush);
			if (p!=null) p.drawing=false;
		}
		public function setAction(evento:String, funcion:Function) {
			accion=funcion;
			addEventListener(evento,funcion);
		}
		public function callAction() {
			accion.call(this,null);
		}
		
		public function setIcon(url:String) {
			loader.load(new URLRequest(url));
		}
		
		public function redraw(e:Event) {
			(loader.content as Bitmap).smoothing=true;
			loader.x=-loader.width/2;
			loader.y=-loader.height/2;
		}
		
	}
	
}
