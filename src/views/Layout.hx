package  views;
import js.node.vm.Script.ScriptOptions;
import cross.NanoCast;
import haxe.macro.Compiler;
import tink.template.Html;
using Lambda;
import poscope.wire.IHead;
import cross.Types;

class Layout implements poscope.wire.ILayout{

    public var viewContent:Html;
    public  var footer:Html;
    public  var header:Html;
    public var head:Html;
    public  var menu:Html;
    public  var id:String;
    public var aside:Html;
    
    public function new(){
        
        this.footer=Footer.render();
        this.header=Header.render();
        
    }

    @:template("layout.tt")
    public function render():Html;
}


class Error{
    @:template('error')
    public static function render(err:String):Html;
}


class Head implements IHead{
    public function new(){
    }
  
  @:template('renderHead')
  public function render(scripts:Array<String>,styles:Array<String>,actions:String):Html;
  
  }

class Header {

    @:template('header')
    public static function render():Html;
    
    }

class Footer {

@:template('footer')
public static function render():Html;

}


class Menu {

@:template('menu')
public static function render(nav:Array<tink.core.Named<String>>):Html;

}
class Home {

    @:template('home')
    public static function render(data:String):Html;
}

class One {
    @:template('one')
    public static function render(nano:NanoCast):Html;
}
class Editor {
    @:template('editor')
    public static function render( viewContent:String,id:String):Html;
}

class Glossaire {

    @:template('glossaire')
    public static function render(tab:Array<{def:String,link:String}>):Html;
}
class Aside{
    @:template("aside")
    public static function render(menu:Html,tab:Array<{def:String,link:String}>):Html;

}

class ArtsView{
    @:template('artsview')
    public static function render(all:Array<Art>):Html;
}

class ArtView{
    @:template('artview')
    public static function render(art:Art):Html;
}

//obsolete
class GallerieMap{
    @:template('galleriemap')
    //public static function render(map:Map<String,Array<Sketch>>):Html;
    public static function render(artsTagged:Map<Art,Array<Tag>>,tags:Array<Tag>):Html;
}

class Gallerie{
    @:template('gallerie')
    //public static function render(map:Map<String,Array<Sketch>>):Html;
    public static function render(arts:Array<Art>,tags:Array<Tag>,?curTag:String):Html;
}

class CollectionsView {
    @:template('collectionview')
    public static function render(tags:Array<Art&{tagId:Int,tag:String}>):Html;
}

class Timeline {
    @:template('timeline')
    public static function render(arts:Array<Art>):Html;
}






