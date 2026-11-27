package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	
	public class Dialog extends MovieClip {
		
		public static const MODO_GRABAR:Number = 1;
		public static const MODO_IMPRIMIR:Number = 2;
		
		private var modo:Number=0;
		
		public function Dialog() {
			// constructor code
			stop();
			visible=false;
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			bSi.addEventListener(MouseEvent.MOUSE_OVER, pulsarSI);
			bNo.addEventListener(MouseEvent.MOUSE_OVER, pulsarNO);
		}
		
		public function activar(modo:Number) {
			this.modo=modo;
			switch (this.modo) {
				case Dialog.MODO_GRABAR:
						titulo.text="Save the Image?"; // "¿Desea Guardar?";
					break;
				case Dialog.MODO_IMPRIMIR:
						titulo.text="Print the Image?"; // "¿Desea Imprimir?";
					break;
				default:
					break;
			}
			// parent es UI,  parent de parent es PaintBrush
			(parent.parent as PaintBrush).drawing=false;
			(parent.parent as PaintBrush).brushReady=false;
			
			visible=true;
		}
		
		public function pulsarNO(e:Event=null) {
			(parent.parent as PaintBrush).brushReady=true;
			visible=false;
		}
		
		public function pulsarSI(e:Event=null) {
			visible=false;
			switch (this.modo) {
				case Dialog.MODO_GRABAR:
						(parent.parent as PaintBrush).canvasPreSave(null);
					break;
				case Dialog.MODO_IMPRIMIR:
						(parent.parent as PaintBrush).canvasPrePrint(null);
					break;
				default:
					break;
			}
		}
	}
	
}
