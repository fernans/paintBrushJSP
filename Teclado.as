package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	
	public class Teclado extends MovieClip {
		
		
		public function Teclado() {
			// constructor code
			stop();
			visible=false;
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			// activar eventos a las teclas
			for (var i:int=0;i<this.numChildren;i++) {
				var t:MovieClip=(this.getChildAt(i) as MovieClip);
				if (t!=null) {
					//trace("tecla: "+t.name);
					t.addEventListener(MouseEvent.MOUSE_DOWN, pulsar); // .MOUSE_OVER
				}
			}
			// recibir teclas, para escribir
			this.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
		}
		
		public function activar() {
			// parent es UI,  parent de parent es PaintBrush
			(parent.parent as PaintBrush).drawing=false;
			(parent.parent as PaintBrush).brushReady=false;
			(parent.parent as PaintBrush).onDialog=true;
			valor.text="";
			visible=true;
		}
		
		public function pulsar(e:Event) {
			var t:MovieClip=(e.target as MovieClip);
			if (t!=null) {
				var codigo:String=t.name.substr(1);
				var lanzar:Boolean=true;
				//trace(codigo);
				switch (codigo) {
					case "send":
					case "intro":
						lanzar=false;
						teclaEnviar();
						break;
					case "cancel":
						teclaCancelar();
						lanzar=false;
						break;
					case "back":
						if (valor.text.length>0) valor.text=valor.text.substr(0,valor.text.length-1);
						lanzar=false;
						break;
					case "amp":
						codigo="&";
						break;
					case "alert":
						codigo="!";
						break;
					case "coma":
						codigo=",";
						break;
					case "punto":
						codigo=".";
						break;
					case "arroba":
						codigo="@";
						break;
					case "barra":
						codigo="/";
						break;
					case "espacio":
						codigo=" ";
						break;
					case "porciento":
						codigo="%";
						break;
					case "sharp":
						codigo="#";
						break;
					case "menos":
						codigo="-";
						break;
					default:
					break;
				}
				if (lanzar) this.dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_DOWN,false,false,codigo.charCodeAt()));
			}
		}
		
		public function tecla(e:KeyboardEvent) {
			if (e.charCode==Keyboard.ENTER) {
				teclaEnviar();
			} else if (e.charCode==Keyboard.BACKSPACE) {
				if (valor.text.length>0) valor.text=valor.text.substr(0,valor.text.length-1);
			} else if (valor.text.length<32) { // maximo 32 caracteres (para no destrozar mucho)
				valor.appendText(String.fromCharCode(e.charCode));
			}
		}
		
		public function teclaCancelar(e:Event=null) {
			(parent.parent as PaintBrush).brushReady=true;
			(parent.parent as PaintBrush).onDialog=false;
			visible=false;
		}
		
		public function teclaEnviar(e:Event=null) {
			visible=false;
			(parent.parent as PaintBrush).canvasPreEmail();
		}
		
		public function getValor():String {
			return valor.text;
		}
		
	}
	
}
