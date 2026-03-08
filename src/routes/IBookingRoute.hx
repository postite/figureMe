package routes;
import model.Types;

interface IBookingRoute {
@:get("/book-test")
public function bookTest(query:{artistId:Int, studioId:Int, start:Float, end:Float}):Promise<String>;

@:post
function book(body:{artistId:Int, studioId:Int, start:Float, end:Float}):Promise<Noise>;

@:get("/slots/$artistId/$studioId")
public function getAvailableSlots(artistId:Int, studioId:Int, query:{date:Float}):Promise<Array<Slot>>;

}