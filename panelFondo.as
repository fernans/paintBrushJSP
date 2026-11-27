package  {
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	
	public class panelFondo extends MovieClip {
		
		
		public function panelFondo() {
			// constructor code
			nextFondo.addEventListener(MouseEvent.MOUSE_DOWN, goToNext);
			prevFondo.addEventListener(MouseEvent.MOUSE_DOWN, goToPrev);
		}
		
		public function goToNext(e:MouseEvent) {
			//(PaintBrush(parent)).nextFondo();
		}
		
		public function goToPrev(e:MouseEvent) {
			//(PaintBrush(parent)).prevFondo();
		}
	}
	
}
