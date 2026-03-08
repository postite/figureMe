package command;

#if client
import coconut.Ui.hxx;
import js.Browser.document as doc;
import tink.web.proxy.Remote;
import comps.BookingApp;
import cross.ICrossRoot;
import coconut.ui.Renderer;
#end

class AppCommand<T> implements poscope.wire.ICommand<Noise> {

    #if client
    var r:Remote<ICrossRoot>;
    public function new(r:Remote<ICrossRoot>) {
            this.r=r;
    }
    public function execute<T>(?data:T):Promise<Noise> {
        trace(data);
        var landing:String = untyped data.landing;
        doc.addEventListener("DOMContentLoaded", 
        
        e->{
            init( cast  doc.querySelector(landing.Log("l")));

        }
    );  
        return Promise.NOISE;
    }

    function init(element:js.html.DivElement) {
    trace( "init",element);
    var model= new comps.BookingState({remote:r});
    Renderer.mount(element,hxx('<BookingApp  state={model} />'));
    
}

    #end
}

