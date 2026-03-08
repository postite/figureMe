package app;

import haxe.Json;
import asys.FileSystem;
using StringTools;
import cross.ICrossRoot;
import tink.template.Html;
import tink.Url;
using app.Root;
import auth.IAuthRoute;
import auth.User;
using poscope.wire.Actor;
import tink.template.Html;
import views.Layout;
//import command.*;
using cross.Tools;
import command.*;
import auth.command.*;
import views.*;
using tink.CoreApi;
import cross.Config;
import tink.http.Response;
import asys.io.File;
using Std;
using haxe.io.Path;
using tink.io.Source;

import cross.ICrossRoot;
import routes.BookingRoute;
import routes.IBookingRoute;

class Root implements ICrossRoot {

	var nav = [];

	public function new() {
		trace("hello");
		//this.nanopi = new NanoCastApi(Lite.connect())
	
		Actor.defaultLayout=new views.Layout();
		Actor.defaultHead =  new Head();
		Actor.defaultLayout.footer = Footer.render();
		Actor.defaultLayout.header = Header.render();

    }

    @:sub
    public var autho:IAuthRoute =  new auth.AuthRoute();

	@:get("/")
	public function home():Promise<Html>{
		//trace( "hop");
		//return ("http://postite./com":Url);
		//return ("/eye":Url);
        return views.Layout.Home.render("op").withLayout()
        .addAction(AppCommand,{landing:".cocobox"})
        .render();
        
	}

	@:get('/setup')
	public function setup():Promise<MSG>{
		return apis.Setup.initTables(Lite.connect());
	}

    @:sub
    public var booking:IBookingRoute= new BookingRoute(new apis.BookingService(Lite.connect()));
	


	

	










	

	@:get('/notFound/$err')
	@:get('/notFound')
	@:produces("text/html")
	public function notFound(?err:String):tink.template.Html {
		return views.Layout.Error.render(err).withLayout().render();
	}
	
	@:post('/otto')
	public function otto(body:OTTO,context:tink.web.routing.Context.AuthedContext<User,UserSession>){
		return autho.otto(body,context);
    }
	
    @:get('/logout')
    public function logout(context:AuthContext){
		return autho.logout(context);
    }
	

	



	
}


abstract MeHtml(String) from String to String{
  
	public inline function  new(s:String){
	   trace( "Mehtml");
	   this = s;
	}
 
	@:to public inline function toHtml():tink.template.Html
	 return new Html(this);


	
 
 }
