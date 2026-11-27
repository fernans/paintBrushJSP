package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.display.LoaderInfo;
	import com.greensock.TweenLite;
	
	public class MenuInicialJSP extends MovieClip {
		
			var r:PaintBrush;;
			var numPaneles:Number=2;
			var anchoTotal:Number;
			var ancho:Number;
			var anchoMargen:Number;
			var numFilas:Number=2;
			var altoTotal:Number;
			var alto:Number;
			var altoMargen:Number;
		
		
		public function MenuInicialJSP() {
			// constructor code
			stop();
			visible=false;
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			// crear los paneles y ponerles su evento
			r=(root as PaintBrush);
			f0.addEventListener(MouseEvent.MOUSE_OVER, pulsar0);
			f1.addEventListener(MouseEvent.MOUSE_OVER, pulsar1);
			/*
			numPaneles=2;
			anchoTotal=stage.stageWidth;
			ancho = anchoTotal/(numPaneles+1);
			anchoMargen= ancho/(numPaneles+1);
			numFilas=2;
			altoTotal=stage.stageHeight;
			alto = altoTotal/(numFilas+1);
			altoMargen = alto /(numFilas+1);
			
			var index:uint=0;
			for (var f:uint=0;f<numFilas;f++) {
				for (var c:uint=0;c<numPaneles;c++) {
					if (index<r.fondos.length) {
						var panel:MovieClip=new MovieClip();
						this.addChild(panel);
						panel.x=(anchoMargen+(anchoMargen+ancho)*c);
						panel.y=(altoMargen+(altoMargen+alto)*f);
						var fondo:Loader=new Loader(); panel.addChild(fondo);
						fondo.contentLoaderInfo.addEventListener(Event.COMPLETE,ajuste);
						fondo.load(new URLRequest(r.fondos[index]));
						trace(index+" => "+r.fondos[index]+"  ("+panel.x+", "+panel.y+")");
						if (r.stencils[index]!=null) {
							var stencil:Loader=new Loader(); panel.addChild(stencil);
							stencil.contentLoaderInfo.addEventListener(Event.COMPLETE,ajuste);
							stencil.load(new URLRequest(r.stencils[index]));
						}
						panel.name=(index+1).toString();
						panel.addEventListener(MouseEvent.MOUSE_OVER, pulsar);
						index++;
					}
				}
			}
			//*/
		}
		
		/*
		public function ajuste(e:Event) {
			var l:LoaderInfo=(e.target as LoaderInfo);
			var t:Loader=(l.content.parent as Loader);
			t.width=this.ancho;
			t.height=this.alto;
			trace(t.x+", "+t.y+" ("+t.width+", "+t.height+")");
		}
		//*/
		
		public function activar() {
			// parent es UI,  parent de parent es PaintBrush
			r.drawing=false;
			r.brushReady=false;
			r.onDialog=true;
			visible=true;
		}
		
		public function pulsar0(e:Event) {
			r.cargarFondo(2);
			cerrar();
		}
		
		public function pulsar1(e:Event) {
			r.cargarFondo(3);
			cerrar();
		}
		
		/*
		public function pulsar(e:Event) {
			// panel pulsado
			var l:Loader=(e.target as Loader);
			var t:MovieClip=(l.parent as MovieClip);
			var n:Number=Number(t.name);
			trace(n);
			r.cargarFondo(n);
			cerrar();
		}
		//*/
		
		public function cerrar(e:Event=null) {
			r.brushReady=true;
			visible=false;
			TweenLite.delayedCall(1,postCerrar);
		}
		
		public function postCerrar() {
			r.onDialog=false;
		}
		
	}
	
}
